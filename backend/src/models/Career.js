const mongoose = require('mongoose');

const careerSchema = new mongoose.Schema(
  {
    name: {
      type: String,
      required: true,
      unique: true,
      trim: true,
    },
    category: {
      type: String,
      required: true,
      default: 'Technology',
    },
    icon: {
      type: String,
      default: 'code',
    },
    description: {
      type: String,
      required: true,
    },
    salaryRange: {
      min: { type: Number, default: 60000 },
      max: { type: Number, default: 140000 },
      currency: { type: String, default: 'USD' },
      display: { type: String, default: '$70k - $130k / yr' },
    },
    growthRate: {
      type: String,
      default: 'High Growth (+22% by 2030)',
    },
    demandLevel: {
      type: String,
      enum: ['Very High', 'High', 'Moderate'],
      default: 'High',
    },
    workEnvironment: {
      type: String,
      default: 'Hybrid / Remote / Collaborative Engineering Teams',
    },
    roles: {
      entryLevel: [{ type: String }],
      midLevel: [{ type: String }],
      seniorLevel: [{ type: String }],
    },
    educationRequirements: [{ type: String }],
    requiredSkills: [
      {
        name: { type: String, required: true },
        requiredLevel: { type: Number, required: true, min: 0, max: 100 },
        weight: { type: Number, default: 1.0 },
        category: { type: String, default: 'Technical' },
      },
    ],
    weights: {
      skills: { type: Number, default: 0.35 },
      aptitude: { type: Number, default: 0.25 },
      interests: { type: Number, default: 0.20 },
      workPreferences: { type: Number, default: 0.10 },
      challenge: { type: Number, default: 0.10 },
    },
    aptitudeProfile: {
      analytical: { type: Number, default: 70 },
      technical: { type: Number, default: 70 },
      creativity: { type: Number, default: 50 },
      communication: { type: Number, default: 60 },
      leadership: { type: Number, default: 50 },
      problemSolving: { type: Number, default: 75 },
      adaptability: { type: Number, default: 65 },
      research: { type: Number, default: 60 },
    },
    interestTags: [{ type: String }],
    workPreferenceProfile: {
      independent: { type: Number, default: 60 },
      team: { type: Number, default: 80 },
      structured: { type: Number, default: 70 },
      creative: { type: Number, default: 60 },
      leadership: { type: Number, default: 50 },
    },
    roadmapTemplate: [
      {
        phase: { type: Number, required: true },
        title: { type: String, required: true },
        duration: { type: String, required: true },
        description: { type: String },
        skills: [{ type: String }],
        tasks: [
          {
            title: { type: String, required: true },
            type: {
              type: String,
              enum: ['learning', 'practice', 'quiz', 'project', 'milestone'],
              default: 'learning',
            },
            description: { type: String },
            estimatedHours: { type: Number, default: 10 },
          },
        ],
      },
    ],
  },
  {
    timestamps: true,
  }
);

module.exports = mongoose.model('Career', careerSchema);
