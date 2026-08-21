const mongoose = require('mongoose');

const careerMatchSchema = new mongoose.Schema(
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
    score: {
      type: Number,
      required: true,
      min: 0,
      max: 100,
    },
    breakdown: {
      skillsScore: { type: Number, default: 0 },
      aptitudeScore: { type: Number, default: 0 },
      interestsScore: { type: Number, default: 0 },
      workPreferencesScore: { type: Number, default: 0 },
      challengeScore: { type: Number, default: 0 },
    },
    strengthFactors: [{ type: String }],
    gapFactors: [{ type: String }],
    aiExplanation: {
      type: String,
      default: '',
    },
    version: {
      type: Number,
      default: 1,
    },
  },
  {
    timestamps: true,
  }
);

careerMatchSchema.index({ userId: 1, careerId: 1, version: 1 });

module.exports = mongoose.model('CareerMatch', careerMatchSchema);
