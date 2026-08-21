const Assessment = require('../models/Assessment');
const User = require('../models/User');
const Career = require('../models/Career');
const CareerMatch = require('../models/CareerMatch');
const Question = require('../models/Question');
const careerMatchingService = require('../services/careerMatchingService');
const aiService = require('../services/aiService');
const questionsSeed = require('../constants/questionsSeed');

// @desc   Perform reassessment comparing previous vs updated Career DNA
// @route  POST /api/reassessment
// @access Private
const performReassessment = async (req, res, next) => {
  try {
    const { answers } = req.body;
    const user = await User.findById(req.user._id);

    // Fetch previous latest assessment
    const previousAssessment = await Assessment.findOne({ userId: user._id }).sort({ version: -1 });
    const nextVersion = (previousAssessment ? previousAssessment.version : 1) + 1;

    // Calculate updated Career DNA
    const allQuestions = await Question.find();
    const questionsMap = {};
    allQuestions.forEach(q => {
      questionsMap[q._id.toString()] = q;
    });

    const dnaAccumulator = {
      analytical: 0, technical: 0, creativity: 0, communication: 0,
      leadership: 0, problemSolving: 0, adaptability: 0, research: 0
    };
    const dnaWeightsCount = { ...dnaAccumulator };

    (answers || []).forEach(ans => {
      const q = questionsMap[ans.questionId] || (questionsSeed.find(qs => qs._id?.toString() === ans.questionId || qs.order === ans.order));
      if (q && q.options && q.options[ans.selectedOptionIndex]) {
        const option = q.options[ans.selectedOptionIndex];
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

    const updatedCareerDNA = {};
    const comparison = {};
    const prevDNA = previousAssessment ? previousAssessment.careerDNA : {
      analytical: 70, technical: 65, creativity: 60, communication: 65,
      leadership: 55, problemSolving: 75, adaptability: 68, research: 60
    };

    Object.keys(dnaAccumulator).forEach(dim => {
      const count = dnaWeightsCount[dim];
      const avg = count > 0 ? (dnaAccumulator[dim] / count) : 4.0;
      const score = Math.min(100, Math.max(20, Math.round(avg * 20)));
      updatedCareerDNA[dim] = score;

      const oldVal = prevDNA[dim] || 50;
      comparison[dim] = {
        previous: oldVal,
        current: score,
        delta: score - oldVal
      };
    });

    // AI comparison narrative
    const aiAnalysis = await aiService.generateText(
      `Previous Career DNA: ${JSON.stringify(prevDNA)}. Updated Career DNA: ${JSON.stringify(updatedCareerDNA)}. Dimension Deltas: ${JSON.stringify(comparison)}. Provide a motivating analysis of the student's growth trajectory and evolution.`,
      "You are a talent development scientist analyzing cognitive and skills growth over time."
    );

    // Save new assessment version
    const newAssessment = await Assessment.create({
      userId: user._id,
      version: nextVersion,
      answers,
      scores: previousAssessment ? previousAssessment.scores : {},
      careerDNA: updatedCareerDNA,
      strengths: Object.entries(updatedCareerDNA).sort((a, b) => b[1] - a[1]).slice(0, 3).map(([k, v]) => `High ${k} (${v}/100)`),
      weaknesses: Object.entries(updatedCareerDNA).sort((a, b) => a[1] - b[1]).slice(0, 2).map(([k, v]) => `${k} Area (${v}/100)`),
      aiSummary: aiAnalysis,
      completedAt: new Date()
    });

    // Update career matches for new version
    const allCareers = await Career.find();
    if (allCareers.length > 0) {
      const matchesToInsert = allCareers.map(career => {
        const matchResult = careerMatchingService.calculateCareerMatch(user, career, updatedCareerDNA, 80);
        return {
          userId: user._id,
          careerId: career._id,
          score: matchResult.score,
          breakdown: matchResult.breakdown,
          strengthFactors: matchResult.strengthFactors,
          gapFactors: matchResult.gapFactors,
          aiExplanation: '',
          version: nextVersion
        };
      });
      await CareerMatch.insertMany(matchesToInsert);
    }

    res.status(201).json({
      success: true,
      data: {
        assessment: newAssessment,
        comparison,
        aiGrowthAnalysis: aiAnalysis
      }
    });
  } catch (error) {
    next(error);
  }
};

// @desc   Get assessment versions history
// @route  GET /api/reassessment/history
// @access Private
const getReassessmentHistory = async (req, res, next) => {
  try {
    const history = await Assessment.find({ userId: req.user._id })
      .sort({ version: -1 })
      .select('-answers');

    res.json({
      success: true,
      count: history.length,
      data: history
    });
  } catch (error) {
    next(error);
  }
};

module.exports = {
  performReassessment,
  getReassessmentHistory
};
