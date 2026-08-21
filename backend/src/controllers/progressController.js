const inMemoryStore = require('../utils/inMemoryStore');

// @desc   Get user's progress tracking metrics & skill growth
// @route  GET /api/progress
// @access Private
const getProgress = async (req, res, next) => {
  try {
    const user = req.user;
    let progress = inMemoryStore.progresses.find(p => p.userId === user._id);

    if (!progress) {
      progress = {
        userId: user._id,
        overallProgress: 0,
        skillsProgress: (user.skills || []).map(s => ({
          skillName: s.name,
          level: s.proficiency || 50,
          targetLevel: 80
        })),
        completedTasksCount: 0,
        completedProjectsCount: 0,
        completedChallengesCount: 0,
        careerReadinessScore: 55,
        learningStreakDays: 3
      };
      inMemoryStore.progresses.push(progress);
    }

    const latestAssessment = inMemoryStore.assessments.filter(a => a.userId === user._id).pop();

    res.json({
      success: true,
      data: {
        ...progress,
        careerDNA: latestAssessment ? latestAssessment.careerDNA : null,
        assessmentCompleted: user.assessmentCompleted
      }
    });
  } catch (error) {
    next(error);
  }
};

// @desc   Update user skills progress directly
// @route  PUT /api/progress
// @access Private
const updateProgress = async (req, res, next) => {
  try {
    const { skillsProgress, learningStreakDays } = req.body;
    let progress = inMemoryStore.progresses.find(p => p.userId === req.user._id);

    if (!progress) {
      progress = { userId: req.user._id };
      inMemoryStore.progresses.push(progress);
    }

    if (skillsProgress) progress.skillsProgress = skillsProgress;
    if (learningStreakDays !== undefined) progress.learningStreakDays = learningStreakDays;
    progress.lastActivityAt = new Date();

    res.json({
      success: true,
      data: progress
    });
  } catch (error) {
    next(error);
  }
};

module.exports = {
  getProgress,
  updateProgress
};
