const challengeEvaluationService = require('../services/challengeEvaluationService');
const challengesSeed = require('../constants/challengesSeed');
const inMemoryStore = require('../utils/inMemoryStore');

// @desc   Get all available practical challenges
// @route  GET /api/challenges
// @access Private
const getChallenges = async (req, res, next) => {
  try {
    const challenges = inMemoryStore.challenges;
    res.json({
      success: true,
      count: challenges.length,
      data: challenges
    });
  } catch (error) {
    next(error);
  }
};

// @desc   Get challenge by ID
// @route  GET /api/challenges/:id
// @access Private
const getChallengeById = async (req, res, next) => {
  try {
    const challenge = inMemoryStore.challenges.find(c => (c._id?.toString() || c.id) === req.params.id || c.title === req.params.id) || inMemoryStore.challenges[0];

    res.json({
      success: true,
      data: challenge
    });
  } catch (error) {
    next(error);
  }
};

// @desc   Submit practical challenge for AI evaluation
// @route  POST /api/challenges/:id/submit
// @access Private
const submitChallenge = async (req, res, next) => {
  try {
    const { submissionContent, structuredAnswers } = req.body;
    const user = req.user;

    const challenge = inMemoryStore.challenges.find(c => (c._id?.toString() || c.id) === req.params.id || c.title === req.params.id) || inMemoryStore.challenges[0];

    const evaluation = await challengeEvaluationService.evaluateSubmission(
      challenge,
      submissionContent,
      structuredAnswers
    );

    const submission = {
      _id: `sub_${Date.now()}`,
      userId: user._id,
      challengeId: challenge._id,
      submissionContent: submissionContent || '',
      structuredAnswers: structuredAnswers || [],
      score: evaluation.score,
      scoresBreakdown: evaluation.scoresBreakdown,
      careerConfidence: evaluation.careerConfidence,
      strengths: evaluation.strengths,
      areasToImprove: evaluation.areasToImprove,
      aiFeedback: evaluation.aiFeedback,
      createdAt: new Date()
    };
    inMemoryStore.challengeSubmissions.push(submission);

    let progress = inMemoryStore.progresses.find(p => p.userId === user._id);
    if (progress) {
      progress.completedChallengesCount = (progress.completedChallengesCount || 0) + 1;
      progress.careerReadinessScore = Math.min(100, Math.round(progress.careerReadinessScore + 3));
    }

    res.status(201).json({
      success: true,
      data: submission
    });
  } catch (error) {
    next(error);
  }
};

// @desc   Get user's past submissions for challenge
// @route  GET /api/challenges/:id/submissions
// @access Private
const getChallengeSubmissions = async (req, res, next) => {
  try {
    const submissions = inMemoryStore.challengeSubmissions.filter(s => s.userId === req.user._id && s.challengeId === req.params.id);

    res.json({
      success: true,
      count: submissions.length,
      data: submissions
    });
  } catch (error) {
    next(error);
  }
};

module.exports = {
  getChallenges,
  getChallengeById,
  submitChallenge,
  getChallengeSubmissions
};
