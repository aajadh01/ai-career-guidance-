const mongoose = require('mongoose');
const Assessment = require('../models/Assessment');
const Question = require('../models/Question');
const User = require('../models/User');
const Career = require('../models/Career');
const CareerMatch = require('../models/CareerMatch');
const careerMatchingService = require('../services/careerMatchingService');
const aiService = require('../services/aiService');
const questionsSeed = require('../constants/questionsSeed');
const careersSeed = require('../constants/careersSeed');
const inMemoryStore = require('../utils/inMemoryStore');

// @desc   Get all assessment questions
// @route  GET /api/assessment/questions
// @access Private
const getQuestions = async (req, res, next) => {
  try {
    const isDbConnected = mongoose.connection.readyState === 1;
    let questions;

    if (isDbConnected) {
      questions = await Question.find().sort({ order: 1 });
      if (questions.length === 0) questions = questionsSeed;
    } else {
      questions = inMemoryStore.questions;
    }

    res.json({
      success: true,
      count: questions.length,
      data: questions
    });
  } catch (error) {
    next(error);
  }
};

// @desc   Submit assessment and compute Career DNA
// @route  POST /api/assessment/submit
// @access Private
const submitAssessment = async (req, res, next) => {
  try {
    const { answers } = req.body;
    const isDbConnected = mongoose.connection.readyState === 1;
    const user = req.user;

    const questionsMap = {};
    questionsSeed.forEach((q, idx) => {
      questionsMap[q._id?.toString() || `q_${idx + 1}`] = q;
      questionsMap[`${q.order}`] = q;
    });

    const dnaAccumulator = {
      analytical: 0, technical: 0, creativity: 0, communication: 0,
      leadership: 0, problemSolving: 0, adaptability: 0, research: 0
    };
    const dnaWeightsCount = { ...dnaAccumulator };

    const categoryScores = { aptitude: 0, interests: 0, skills: 0, workPreferences: 0 };
    const categoryCounts = { aptitude: 0, interests: 0, skills: 0, workPreferences: 0 };

    (answers || []).forEach(ans => {
      const q = questionsMap[ans.questionId] || questionsSeed.find(qs => qs._id?.toString() === ans.questionId || qs.order === ans.order) || questionsSeed[0];
      if (q && q.options && q.options[ans.selectedOptionIndex]) {
        const option = q.options[ans.selectedOptionIndex];
        const scoreVal = option.scoreValue || 3;

        if (q.category && categoryScores[q.category] !== undefined) {
          categoryScores[q.category] += scoreVal;
          categoryCounts[q.category]++;
        }

        if (option.dimensionWeights) {
          Object.keys(option.dimensionWeights).forEach(dim => {
            const w = option.dimensionWeights[dim];
            if (w > 0) {
              dnaAccumulator[dim] += w;
              dnaWeightsCount[dim]++;
            }
          });
        }
      }
    });

    const careerDNA = {};
    Object.keys(dnaAccumulator).forEach(dim => {
      const count = dnaWeightsCount[dim];
      const avg = count > 0 ? (dnaAccumulator[dim] / count) : 3.8;
      careerDNA[dim] = Math.min(100, Math.max(20, Math.round(avg * 20)));
    });

    const normalizedCategoryScores = {};
    Object.keys(categoryScores).forEach(cat => {
      const count = categoryCounts[cat];
      const avg = count > 0 ? (categoryScores[cat] / count) : 3.8;
      normalizedCategoryScores[cat] = Math.min(100, Math.max(20, Math.round(avg * 20)));
    });

    const sortedDimensions = Object.entries(careerDNA).sort((a, b) => b[1] - a[1]);
    const strengths = sortedDimensions.slice(0, 3).map(([dim, score]) =>
      `High ${dim.charAt(0).toUpperCase() + dim.slice(1)} (${score}/100)`
    );
    const weaknesses = sortedDimensions.slice(-2).map(([dim, score]) =>
      `${dim.charAt(0).toUpperCase() + dim.slice(1)} Development Area (${score}/100)`
    );

    const aiSummary = await aiService.generateText(
      `Career DNA scores: ${JSON.stringify(careerDNA)}. Top strengths: ${strengths.join(', ')}. Improvement areas: ${weaknesses.join(', ')}. Generate a concise 2-sentence summary of the student's natural cognitive profile.`,
      "You are an expert psychometric career analyst."
    );

    let assessment;

    if (isDbConnected) {
      assessment = await Assessment.create({
        userId: user._id,
        version: 1,
        answers,
        scores: normalizedCategoryScores,
        careerDNA,
        strengths,
        weaknesses,
        aiSummary,
        completedAt: new Date()
      });
      const dbUser = await User.findById(user._id);
      if (dbUser) {
        dbUser.assessmentCompleted = true;
        await dbUser.save();
      }
    } else {
      user.assessmentCompleted = true;
      assessment = {
        _id: `asm_${Date.now()}`,
        userId: user._id,
        version: 1,
        answers,
        scores: normalizedCategoryScores,
        careerDNA,
        strengths,
        weaknesses,
        aiSummary,
        completedAt: new Date()
      };
      inMemoryStore.assessments.push(assessment);
    }

    res.status(201).json({
      success: true,
      data: assessment
    });
  } catch (error) {
    next(error);
  }
};

// @desc   Get latest assessment result
// @route  GET /api/assessment/result
// @access Private
const getAssessmentResult = async (req, res, next) => {
  try {
    const isDbConnected = mongoose.connection.readyState === 1;
    let assessment;

    if (isDbConnected) {
      assessment = await Assessment.findOne({ userId: req.user._id }).sort({ createdAt: -1 });
    } else {
      assessment = inMemoryStore.assessments.filter(a => a.userId === req.user._id).pop() || inMemoryStore.assessments[0];
    }

    if (!assessment) {
      return res.status(404).json({
        success: false,
        error: 'No assessment completed yet'
      });
    }

    res.json({
      success: true,
      data: assessment
    });
  } catch (error) {
    next(error);
  }
};

module.exports = {
  getQuestions,
  submitAssessment,
  getAssessmentResult
};
