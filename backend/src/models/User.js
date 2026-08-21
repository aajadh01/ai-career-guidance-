const mongoose = require('mongoose');
const bcrypt = require('bcryptjs');

const userSchema = new mongoose.Schema(
  {
    name: {
      type: String,
      required: [true, 'Name is required'],
      trim: true,
    },
    email: {
      type: String,
      required: [true, 'Email is required'],
      unique: true,
      lowercase: true,
      trim: true,
      match: [/^\S+@\S+\.\S+$/, 'Please provide a valid email'],
    },
    passwordHash: {
      type: String,
      required: [true, 'Password is required'],
    },
    avatar: {
      type: String,
      default: '',
    },
    education: {
      level: { type: String, default: '' },
      college: { type: String, default: '' },
      degree: { type: String, default: '' },
      branch: { type: String, default: '' },
      year: { type: String, default: '' },
      ageRange: { type: String, default: '' },
    },
    goals: [{ type: String }],
    interests: [{ type: String }],
    learningPreferences: [{ type: String }],
    skills: [
      {
        name: { type: String, required: true },
        proficiency: { type: Number, default: 50, min: 0, max: 100 },
        category: { type: String, default: 'General' },
      },
    ],
    selectedCareerId: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'Career',
      default: null,
    },
    onboardingCompleted: {
      type: Boolean,
      default: false,
    },
    assessmentCompleted: {
      type: Boolean,
      default: false,
    },
  },
  {
    timestamps: true,
  }
);

userSchema.methods.comparePassword = async function (enteredPassword) {
  return await bcrypt.compare(enteredPassword, this.passwordHash);
};

userSchema.pre('save', async function (next) {
  if (!this.isModified('passwordHash')) {
    return next();
  }
  const salt = await bcrypt.genSalt(10);
  this.passwordHash = await bcrypt.hash(this.passwordHash, salt);
  next();
});

module.exports = mongoose.model('User', userSchema);
