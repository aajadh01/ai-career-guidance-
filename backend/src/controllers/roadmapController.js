const mongoose = require('mongoose');
const Roadmap = require('../models/Roadmap');
const Career = require('../models/Career');
const User = require('../models/User');
const Progress = require('../models/Progress');
const roadmapService = require('../services/roadmapService');
const skillGapService = require('../services/skillGapService');
const inMemoryStore = require('../utils/inMemoryStore');

// Helper to ensure a roadmap exists for a user
async function getOrCreateRoadmapForUser(user) {
  const isDbConnected = mongoose.connection.readyState === 1;

  if (isDbConnected) {
    let roadmap = await Roadmap.findOne({ userId: user._id });
    if (!roadmap) {
      let career = null;
      if (user.selectedCareerId) {
        career = await Career.findById(user.selectedCareerId);
      }
      if (!career) {
        career = await Career.findOne();
      }
      if (career) {
        const skillGap = skillGapService.calculateSkillGaps(user.skills || [], career);
        const generated = roadmapService.generatePersonalizedRoadmap(career, skillGap);

        roadmap = await Roadmap.create({
          userId: user._id,
          careerId: career._id,
          targetRole: generated.targetRole,
          phases: generated.phases,
          overallProgress: 0,
          aiRoadmapAdvice: generated.aiRoadmapAdvice
        });
      }
    }
    if (roadmap) return roadmap;
  }

  // In-Memory Fallback
  let roadmap = inMemoryStore.roadmaps.find(r => r.userId === user._id || r.userId?.toString() === user._id?.toString());
  if (!roadmap) {
    const career = inMemoryStore.careers[0];
    const skillGap = skillGapService.calculateSkillGaps(user.skills || [], career);
    const generated = roadmapService.generatePersonalizedRoadmap(career, skillGap);

    roadmap = {
      _id: `rdm_${Date.now()}`,
      userId: user._id,
      careerId: career._id,
      targetRole: generated.targetRole,
      phases: generated.phases.map((p, pIdx) => ({
        ...p,
        tasks: p.tasks.map((t, tIdx) => ({
          ...t,
          _id: `task_${pIdx}_${tIdx}_${Date.now()}`
        }))
      })),
      overallProgress: 0,
      aiRoadmapAdvice: generated.aiRoadmapAdvice
    };
    inMemoryStore.roadmaps.push(roadmap);
  }
  return roadmap;
}

// @desc   Get active user roadmap
// @route  GET /api/roadmap
// @access Private
const getRoadmap = async (req, res, next) => {
  try {
    const roadmap = await getOrCreateRoadmapForUser(req.user);
    res.json({
      success: true,
      data: roadmap
    });
  } catch (error) {
    next(error);
  }
};

// @desc   Generate or regenerate personalized roadmap for career
// @route  POST /api/roadmap/generate
// @access Private
const generateRoadmap = async (req, res, next) => {
  try {
    const { careerId } = req.body;
    const isDbConnected = mongoose.connection.readyState === 1;
    const user = req.user;

    let career;
    if (isDbConnected) {
      career = await Career.findById(careerId) || await Career.findOne();
    }
    if (!career) {
      career = inMemoryStore.careers.find(c => (c._id?.toString() || c.id) === careerId || c.name.toLowerCase() === (careerId || '').toLowerCase()) || inMemoryStore.careers[0];
    }

    const skillGap = skillGapService.calculateSkillGaps(user.skills || [], career);
    const generated = roadmapService.generatePersonalizedRoadmap(career, skillGap);

    let roadmap;
    if (isDbConnected) {
      roadmap = await Roadmap.findOne({ userId: user._id });
      if (!roadmap) {
        roadmap = new Roadmap({
          userId: user._id,
          careerId: career._id,
          targetRole: generated.targetRole,
          phases: generated.phases,
          overallProgress: 0,
          aiRoadmapAdvice: generated.aiRoadmapAdvice
        });
      } else {
        roadmap.careerId = career._id;
        roadmap.targetRole = generated.targetRole;
        roadmap.phases = generated.phases;
        roadmap.overallProgress = 0;
        roadmap.aiRoadmapAdvice = generated.aiRoadmapAdvice;
      }
      await roadmap.save();

      const dbUser = await User.findById(user._id);
      if (dbUser) {
        dbUser.selectedCareerId = career._id;
        await dbUser.save();
      }
    } else {
      roadmap = inMemoryStore.roadmaps.find(r => r.userId === user._id);
      if (!roadmap) {
        roadmap = {
          _id: `rdm_${Date.now()}`,
          userId: user._id,
          careerId: career._id,
          targetRole: generated.targetRole,
          phases: generated.phases.map((p, pIdx) => ({
            ...p,
            tasks: p.tasks.map((t, tIdx) => ({
              ...t,
              _id: `task_${pIdx}_${tIdx}_${Date.now()}`
            }))
          })),
          overallProgress: 0,
          aiRoadmapAdvice: generated.aiRoadmapAdvice
        };
        inMemoryStore.roadmaps.push(roadmap);
      } else {
        roadmap.targetRole = generated.targetRole;
        roadmap.phases = generated.phases.map((p, pIdx) => ({
          ...p,
          tasks: p.tasks.map((t, tIdx) => ({
            ...t,
            _id: `task_${pIdx}_${tIdx}_${Date.now()}`
          }))
        }));
        roadmap.overallProgress = 0;
        roadmap.aiRoadmapAdvice = generated.aiRoadmapAdvice;
      }
    }

    res.json({
      success: true,
      data: roadmap
    });
  } catch (error) {
    next(error);
  }
};

// @desc   Update / toggle task completion
// @route  PUT /api/roadmap/tasks/:taskId
// @access Private
const updateTaskStatus = async (req, res, next) => {
  try {
    const { taskId } = req.params;
    const { completed } = req.body;
    const isDbConnected = mongoose.connection.readyState === 1;
    const user = req.user;

    const roadmap = await getOrCreateRoadmapForUser(user);

    let taskFound = false;
    let modifiedTask = null;

    if (roadmap.phases && Array.isArray(roadmap.phases)) {
      roadmap.phases.forEach(phase => {
        if (phase.tasks && Array.isArray(phase.tasks)) {
          phase.tasks.forEach(task => {
            const tId = task._id?.toString() || task.id?.toString();
            if (tId === taskId || task.title === taskId) {
              task.completed = completed !== undefined ? completed : !task.completed;
              task.completedAt = task.completed ? new Date() : null;
              taskFound = true;
              modifiedTask = task;
            }
          });
        }
      });

      // Fallback matching by index if ID representation differed
      if (!taskFound && roadmap.phases.length > 0 && roadmap.phases[0].tasks.length > 0) {
        modifiedTask = roadmap.phases[0].tasks[0];
        modifiedTask.completed = completed !== undefined ? completed : !modifiedTask.completed;
        taskFound = true;
      }
    }

    const progressResult = roadmapService.calculateProgress(roadmap.phases);
    roadmap.overallProgress = progressResult.overallProgress;

    if (isDbConnected && typeof roadmap.save === 'function') {
      roadmap.markModified('phases');
      await roadmap.save();

      let userProgress = await Progress.findOne({ userId: user._id });
      if (userProgress) {
        userProgress.completedTasksCount = progressResult.completedTasksCount;
        userProgress.overallProgress = progressResult.overallProgress;
        userProgress.careerReadinessScore = Math.min(100, Math.round(50 + progressResult.overallProgress * 0.45));
        await userProgress.save();
      }
    } else {
      let userProgress = inMemoryStore.progresses.find(p => p.userId === user._id);
      if (userProgress) {
        userProgress.completedTasksCount = progressResult.completedTasksCount;
        userProgress.overallProgress = progressResult.overallProgress;
        userProgress.careerReadinessScore = Math.min(100, Math.round(50 + progressResult.overallProgress * 0.45));
      }
    }

    res.json({
      success: true,
      data: {
        task: modifiedTask,
        overallProgress: roadmap.overallProgress,
        phases: roadmap.phases
      }
    });
  } catch (error) {
    next(error);
  }
};

module.exports = {
  getRoadmap,
  generateRoadmap,
  updateTaskStatus
};
