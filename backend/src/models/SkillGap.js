const mongoose = require('mongoose');

const skillGapSchema = new mongoose.Schema(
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
    skills: [
      {
        name: { type: String, required: true },
        currentLevel: { type: Number, required: true, default: 0 },
        requiredLevel: { type: Number, required: true },
        gap: { type: Number, required: true },
        priority: {
          type: String,
          enum: ['High', 'Medium', 'Low', 'Mastered'],
          default: 'Medium',
        },
        category: { type: String, default: 'Technical' },
      },
    ],
    overallGap: {
      type: Number,
      required: true,
      default: 0,
    },
    prioritySkills: [{ type: String }],
    aiSummary: {
      type: String,
      default: '',
    },
  },
  {
    timestamps: true,
  }
);

module.exports = mongoose.model('SkillGap', skillGapSchema);
