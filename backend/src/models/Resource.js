const mongoose = require('mongoose');

const resourceSchema = new mongoose.Schema(
  {
    title: {
      type: String,
      required: true,
      trim: true,
    },
    description: {
      type: String,
      default: '',
    },
    type: {
      type: String,
      required: true,
      enum: ['Courses', 'Videos', 'Books', 'Articles', 'Practice', 'Projects'],
      default: 'Courses',
    },
    careerCategory: {
      type: String,
      default: 'All',
    },
    careerIds: [
      {
        type: mongoose.Schema.Types.ObjectId,
        ref: 'Career',
      },
    ],
    skills: [{ type: String }],
    difficulty: {
      type: String,
      enum: ['Beginner', 'Intermediate', 'Advanced', 'All Levels'],
      default: 'Beginner',
    },
    provider: {
      type: String,
      default: 'Coursera / Open Source',
    },
    url: {
      type: String,
      default: '',
    },
    estimatedDuration: {
      type: String,
      default: '4 Weeks',
    },
    rating: {
      type: Number,
      default: 4.8,
    },
    isFree: {
      type: Boolean,
      default: true,
    },
  },
  {
    timestamps: true,
  }
);

module.exports = mongoose.model('Resource', resourceSchema);
