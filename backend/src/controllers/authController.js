const jwt = require('jsonwebtoken');
const mongoose = require('mongoose');
const env = require('../config/env');
const User = require('../models/User');
const Progress = require('../models/Progress');
const inMemoryStore = require('../utils/inMemoryStore');

const generateToken = (id) => {
  return jwt.sign({ id }, env.JWT_SECRET, {
    expiresIn: env.JWT_EXPIRES_IN,
  });
};

// @desc   Register a new user
// @route  POST /api/auth/register
// @access Public
const registerUser = async (req, res, next) => {
  try {
    const { name, email, password, education, interests, goals, skills } = req.body;
    const isDbConnected = mongoose.connection.readyState === 1;

    let user;

    if (isDbConnected) {
      const userExists = await User.findOne({ email: email.toLowerCase() });
      if (userExists) {
        return res.status(400).json({
          success: false,
          error: 'User with this email already exists'
        });
      }

      user = await User.create({
        name,
        email: email.toLowerCase(),
        passwordHash: password,
        education: education || {},
        interests: interests || [],
        goals: goals || [],
        skills: skills || [],
        onboardingCompleted: false,
        assessmentCompleted: false,
      });

      await Progress.create({
        userId: user._id,
        overallProgress: 0,
        skillsProgress: (skills || []).map(s => ({
          skillName: s.name,
          level: s.proficiency || 50,
          targetLevel: 80
        }))
      });
    } else {
      // In-Memory Fallback
      user = await inMemoryStore.createUser({
        name,
        email,
        password,
        education,
        interests,
        goals,
        skills
      });
      inMemoryStore.progresses.push({
        userId: user._id,
        overallProgress: 0,
        skillsProgress: (skills || []).map(s => ({
          skillName: s.name,
          level: s.proficiency || 50,
          targetLevel: 80
        })),
        careerReadinessScore: 50
      });
    }

    const token = generateToken(user._id);

    res.status(201).json({
      success: true,
      data: {
        _id: user._id,
        name: user.name,
        email: user.email,
        onboardingCompleted: user.onboardingCompleted,
        assessmentCompleted: user.assessmentCompleted,
        token
      }
    });
  } catch (error) {
    next(error);
  }
};

// @desc   Authenticate user & get token
// @route  POST /api/auth/login
// @access Public
const loginUser = async (req, res, next) => {
  try {
    const { email, password } = req.body;
    const isDbConnected = mongoose.connection.readyState === 1;

    let user;

    if (isDbConnected) {
      user = await User.findOne({ email: email.toLowerCase() });
    } else {
      user = await inMemoryStore.findUserByEmail(email);
    }

    if (!user) {
      return res.status(401).json({
        success: false,
        error: 'Invalid email or password'
      });
    }

    const isMatch = await user.comparePassword(password);
    if (!isMatch) {
      return res.status(401).json({
        success: false,
        error: 'Invalid email or password'
      });
    }

    const token = generateToken(user._id);

    res.json({
      success: true,
      data: {
        _id: user._id,
        name: user.name,
        email: user.email,
        onboardingCompleted: user.onboardingCompleted,
        assessmentCompleted: user.assessmentCompleted,
        selectedCareerId: user.selectedCareerId,
        token
      }
    });
  } catch (error) {
    next(error);
  }
};

// @desc   Get current logged in user
// @route  GET /api/auth/me
// @access Private
const getMe = async (req, res, next) => {
  try {
    const isDbConnected = mongoose.connection.readyState === 1;
    let user;

    if (isDbConnected) {
      user = await User.findById(req.user._id).select('-passwordHash');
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

// @desc   Log user out
// @route  POST /api/auth/logout
// @access Private
const logoutUser = async (req, res) => {
  res.json({
    success: true,
    message: 'User logged out successfully'
  });
};

module.exports = {
  registerUser,
  loginUser,
  getMe,
  logoutUser,
  generateToken
};
