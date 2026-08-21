const mongoose = require('mongoose');
const User = require('../models/User');
const Progress = require('../models/Progress');
const inMemoryStore = require('../utils/inMemoryStore');

// @desc   Get user profile
// @route  GET /api/users/profile
// @access Private
const getUserProfile = async (req, res, next) => {
  try {
    const isDbConnected = mongoose.connection.readyState === 1;
    let user;

    if (isDbConnected) {
      user = await User.findById(req.user._id).select('-passwordHash').populate('selectedCareerId');
    } else {
      user = req.user;
    }

    res.json({
      success: true,
      data: user
    });
  } catch (error) {
    next(error);
  }
};

// @desc   Update user profile / Onboarding
// @route  PUT /api/users/profile
// @access Private
const updateUserProfile = async (req, res, next) => {
  try {
    const { name, education, interests, goals, skills, learningPreferences, onboardingCompleted, selectedCareerId } = req.body;
    const isDbConnected = mongoose.connection.readyState === 1;

    let user;

    if (isDbConnected) {
      user = await User.findById(req.user._id);
      if (!user) return res.status(404).json({ success: false, error: 'User not found' });

      if (name) user.name = name;
      if (education) user.education = { ...user.education, ...education };
      if (interests) user.interests = interests;
      if (goals) user.goals = goals;
      if (skills) user.skills = skills;
      if (learningPreferences) user.learningPreferences = learningPreferences;
      if (onboardingCompleted !== undefined) user.onboardingCompleted = onboardingCompleted;
      if (selectedCareerId) user.selectedCareerId = selectedCareerId;

      await user.save();
    } else {
      user = req.user;
      if (name) user.name = name;
      if (education) user.education = { ...user.education, ...education };
      if (interests) user.interests = interests;
      if (goals) user.goals = goals;
      if (skills) user.skills = skills;
      if (learningPreferences) user.learningPreferences = learningPreferences;
      if (onboardingCompleted !== undefined) user.onboardingCompleted = onboardingCompleted;
      if (selectedCareerId) user.selectedCareerId = selectedCareerId;
    }

    res.json({
      success: true,
      data: user
    });
  } catch (error) {
    next(error);
  }
};

module.exports = {
  getUserProfile,
  updateUserProfile
};
