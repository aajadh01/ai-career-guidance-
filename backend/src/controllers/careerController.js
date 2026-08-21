const mongoose = require('mongoose');
const Career = require('../models/Career');
const CareerMatch = require('../models/CareerMatch');
const SkillGap = require('../models/SkillGap');
const User = require('../models/User');
const Assessment = require('../models/Assessment');
const skillGapService = require('../services/skillGapService');
const careerMatchingService = require('../services/careerMatchingService');
const aiService = require('../services/aiService');
const careersSeed = require('../constants/careersSeed');
const inMemoryStore = require('../utils/inMemoryStore');

// @desc   Get all careers
// @route  GET /api/careers
// @access Public / Private
const getCareers = async (req, res, next) => {
  try {
    const { category, search } = req.query;
    const isDbConnected = mongoose.connection.readyState === 1;

    let careers = isDbConnected ? await Career.find() : inMemoryStore.careers;
    if (careers.length === 0) careers = inMemoryStore.careers;

    if (category && category !== 'All') {
      careers = careers.filter(c => c.category === category);
    }
    if (search) {
      careers = careers.filter(c => c.name.toLowerCase().includes(search.toLowerCase()) || (c.description || '').toLowerCase().includes(search.toLowerCase()));
    }

    res.json({
      success: true,
      count: careers.length,
      data: careers
    });
  } catch (error) {
    next(error);
  }
};

// @desc   Get user's personalized career matches sorted by match score
// @route  GET /api/careers/matches
// @access Private
const getCareerMatches = async (req, res, next) => {
  try {
    const user = req.user;
    const isDbConnected = mongoose.connection.readyState === 1;

    let assessment;
    if (isDbConnected) {
      assessment = await Assessment.findOne({ userId: user._id }).sort({ createdAt: -1 });
    } else {
      assessment = inMemoryStore.assessments.filter(a => a.userId === user._id).pop();
    }

    const careerDNA = assessment ? assessment.careerDNA : {
      analytical: 78, technical: 72, creativity: 65, communication: 70,
      leadership: 60, problemSolving: 80, adaptability: 75, research: 68
    };

    const careers = inMemoryStore.careers;
    const rankedMatches = careerMatchingService.rankCareers(user, careers, careerDNA);

    res.json({
      success: true,
      count: rankedMatches.length,
      data: rankedMatches
    });
  } catch (error) {
    next(error);
  }
};

// @desc   Get single career by ID
// @route  GET /api/careers/:id
// @access Private
const getCareerById = async (req, res, next) => {
  try {
    const career = inMemoryStore.careers.find(c => (c._id?.toString() || c.id) === req.params.id || c.name.toLowerCase() === req.params.id.toLowerCase()) || inMemoryStore.careers[0];

    res.json({
      success: true,
      data: career
    });
  } catch (error) {
    next(error);
  }
};

// @desc   Get skill gap analysis for a specific career
// @route  GET /api/careers/:id/skill-gap
// @access Private
const getCareerSkillGap = async (req, res, next) => {
  try {
    const user = req.user;
    const career = inMemoryStore.careers.find(c => (c._id?.toString() || c.id) === req.params.id || c.name.toLowerCase() === req.params.id.toLowerCase()) || inMemoryStore.careers[0];

    const gapResult = skillGapService.calculateSkillGaps(user.skills || [], career);

    res.json({
      success: true,
      data: {
        careerName: career.name,
        ...gapResult
      }
    });
  } catch (error) {
    next(error);
  }
};

// @desc   Get explainable AI evidence and justification for career match
// @route  GET /api/careers/:id/explanation
// @access Private
const getCareerExplanation = async (req, res, next) => {
  try {
    const user = req.user;
    const isDbConnected = mongoose.connection.readyState === 1;

    let assessment;
    if (isDbConnected) {
      assessment = await Assessment.findOne({ userId: user._id }).sort({ createdAt: -1 });
    } else {
      assessment = inMemoryStore.assessments.filter(a => a.userId === user._id).pop();
    }

    const career = inMemoryStore.careers.find(c => (c._id?.toString() || c.id) === req.params.id || c.name.toLowerCase() === req.params.id.toLowerCase()) || inMemoryStore.careers[0];
    const careerDNA = assessment ? assessment.careerDNA : {};
    const match = careerMatchingService.calculateCareerMatch(user, career, careerDNA);

    const aiText = await aiService.generateCareerExplanation(
      user,
      career,
      match.strengthFactors,
      match.gapFactors
    );

    res.json({
      success: true,
      data: {
        careerName: career.name,
        score: match.score,
        breakdown: match.breakdown,
        strengthFactors: match.strengthFactors,
        gapFactors: match.gapFactors,
        aiExplanation: aiText
      }
    });
  } catch (error) {
    next(error);
  }
};

module.exports = {
  getCareers,
  getCareerMatches,
  getCareerById,
  getCareerSkillGap,
  getCareerExplanation
};
