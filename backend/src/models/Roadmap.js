const mongoose = require('mongoose');

const roadmapSchema = new mongoose.Schema(
  {
    userId: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'User',
      required: true,
    },
    careerId: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'Career',
      required: true,
    },
    targetRole: {
      type: String,
      default: '',
    },
    phases: [
      {
        phaseNumber: { type: Number, required: true },
        title: { type: String, required: true },
        duration: { type: String, required: true },
        description: { type: String },
        skills: [{ type: String }],
        completed: { type: Boolean, default: false },
        tasks: [
          {
            _id: { type: mongoose.Schema.Types.ObjectId, auto: true },
            title: { type: String, required: true },
            type: {
              type: String,
              enum: ['learning', 'practice', 'quiz', 'project', 'milestone'],
              default: 'learning',
            },
            description: { type: String },
            estimatedHours: { type: Number, default: 10 },
            completed: { type: Boolean, default: false },
            completedAt: { type: Date },
          },
        ],
      },
    ],
    overallProgress: {
      type: Number,
      default: 0,
      min: 0,
      max: 100,
    },
    aiRoadmapAdvice: {
      type: String,
      default: '',
    },
  },
  {
    timestamps: true,
  }
);

module.exports = mongoose.model('Roadmap', roadmapSchema);
