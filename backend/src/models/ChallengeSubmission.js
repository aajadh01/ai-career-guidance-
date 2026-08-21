const mongoose = require('mongoose');

const challengeSubmissionSchema = new mongoose.Schema(
  {
    userId: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'User',
      required: true,
    },
    challengeId: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'Challenge',
      required: true,
    },
    submissionContent: {
      type: String,
      required: true,
    },
    structuredAnswers: [
      {
        question: { type: String },
        answer: { type: String },
      },
    ],
    score: {
      type: Number,
      default: 0,
      min: 0,
      max: 100,
    },
    scoresBreakdown: {
      problemSolving: { type: Number, default: 0 },
      technicalSkill: { type: Number, default: 0 },
      reasoning: { type: Number, default: 0 },
      communication: { type: Number, default: 0 },
    },
    careerConfidence: {
      type: Number,
      default: 0,
      min: 0,
      max: 100,
    },
    strengths: [{ type: String }],
    areasToImprove: [{ type: String }],
    aiFeedback: {
      type: String,
      default: '',
    },
  },
  {
    timestamps: true,
  }
);

module.exports = mongoose.model('ChallengeSubmission', challengeSubmissionSchema);
