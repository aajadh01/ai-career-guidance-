const mongoose = require('mongoose');

const challengeSchema = new mongoose.Schema(
  {
    careerId: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'Career',
      required: true,
    },
    careerName: {
      type: String,
      required: true,
    },
    title: {
      type: String,
      required: true,
    },
    description: {
      type: String,
      required: true,
    },
    scenario: {
      type: String,
      required: true,
    },
    type: {
      type: String,
      enum: ['text', 'code', 'analysis', 'structured'],
      default: 'structured',
    },
    difficulty: {
      type: String,
      enum: ['Beginner', 'Intermediate', 'Advanced'],
      default: 'Intermediate',
    },
    estimatedMinutes: {
      type: Number,
      default: 20,
    },
    starterCode: {
      type: String,
      default: '',
    },
    promptQuestions: [{ type: String }],
    evaluationCriteria: {
      problemSolvingWeight: { type: Number, default: 0.3 },
      technicalWeight: { type: Number, default: 0.3 },
      reasoningWeight: { type: Number, default: 0.2 },
      communicationWeight: { type: Number, default: 0.2 },
    },
  },
  {
    timestamps: true,
  }
);

module.exports = mongoose.model('Challenge', challengeSchema);
