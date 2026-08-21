const mongoose = require('mongoose');

const assessmentSchema = new mongoose.Schema(
  {
    userId: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'User',
      required: true,
    },
    version: {
      type: Number,
      default: 1,
    },
    answers: [
      {
        questionId: {
          type: mongoose.Schema.Types.ObjectId,
          ref: 'Question',
          required: true,
        },
        selectedOptionIndex: { type: Number, required: true },
        scoreValue: { type: Number, default: 0 },
        category: { type: String },
      },
    ],
    scores: {
      aptitude: { type: Number, default: 0 },
      interests: { type: Number, default: 0 },
      skills: { type: Number, default: 0 },
      workPreferences: { type: Number, default: 0 },
    },
    careerDNA: {
      analytical: { type: Number, default: 50 },
      technical: { type: Number, default: 50 },
      creativity: { type: Number, default: 50 },
      communication: { type: Number, default: 50 },
      leadership: { type: Number, default: 50 },
      problemSolving: { type: Number, default: 50 },
      adaptability: { type: Number, default: 50 },
      research: { type: Number, default: 50 },
    },
    strengths: [{ type: String }],
    weaknesses: [{ type: String }],
    aiSummary: {
      type: String,
      default: '',
    },
    completedAt: {
      type: Date,
      default: Date.now,
    },
  },
  {
    timestamps: true,
  }
);

module.exports = mongoose.model('Assessment', assessmentSchema);
