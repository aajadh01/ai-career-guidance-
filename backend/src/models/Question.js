const mongoose = require('mongoose');

const questionSchema = new mongoose.Schema(
  {
    text: {
      type: String,
      required: true,
    },
    category: {
      type: String,
      required: true,
      enum: ['aptitude', 'interests', 'skills', 'workPreferences'],
    },
    subCategory: {
      type: String,
      required: true,
    },
    type: {
      type: String,
      enum: ['single_choice', 'scale_1_5', 'scenario'],
      default: 'single_choice',
    },
    difficulty: {
      type: String,
      enum: ['easy', 'medium', 'hard'],
      default: 'medium',
    },
    order: {
      type: Number,
      default: 0,
    },
    options: [
      {
        text: { type: String, required: true },
        scoreValue: { type: Number, default: 0 },
        dimensionWeights: {
          analytical: { type: Number, default: 0 },
          technical: { type: Number, default: 0 },
          creativity: { type: Number, default: 0 },
          communication: { type: Number, default: 0 },
          leadership: { type: Number, default: 0 },
          problemSolving: { type: Number, default: 0 },
          adaptability: { type: Number, default: 0 },
          research: { type: Number, default: 0 },
        },
        interestTag: { type: String, default: '' },
      },
    ],
  },
  {
    timestamps: true,
  }
);

module.exports = mongoose.model('Question', questionSchema);
