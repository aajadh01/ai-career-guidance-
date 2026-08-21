const mongoose = require('mongoose');

const progressSchema = new mongoose.Schema(
  {
    userId: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'User',
      required: true,
      unique: true,
    },
    overallProgress: {
      type: Number,
      default: 0,
      min: 0,
      max: 100,
    },
    skillsProgress: [
      {
        skillName: { type: String, required: true },
        level: { type: Number, default: 0, min: 0, max: 100 },
        targetLevel: { type: Number, default: 80 },
        updatedAt: { type: Date, default: Date.now },
      },
    ],
    completedTasksCount: {
      type: Number,
      default: 0,
    },
    completedProjectsCount: {
      type: Number,
      default: 0,
    },
    completedChallengesCount: {
      type: Number,
      default: 0,
    },
    completedResources: [
      {
        resourceId: { type: mongoose.Schema.Types.ObjectId, ref: 'Resource' },
        completedAt: { type: Date, default: Date.now },
      },
    ],
    learningStreakDays: {
      type: Number,
      default: 1,
    },
    careerReadinessScore: {
      type: Number,
      default: 50,
      min: 0,
      max: 100,
    },
    lastActivityAt: {
      type: Date,
      default: Date.now,
    },
  },
  {
    timestamps: true,
  }
);

module.exports = mongoose.model('Progress', progressSchema);
