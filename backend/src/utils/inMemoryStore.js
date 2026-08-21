const bcrypt = require('bcryptjs');
const careersSeed = require('../constants/careersSeed');
const questionsSeed = require('../constants/questionsSeed');
const resourcesSeed = require('../constants/resourcesSeed');
const challengesSeed = require('../constants/challengesSeed');

class InMemoryStore {
  constructor() {
    this.users = [];
    this.assessments = [];
    this.careers = careersSeed.map((c, i) => ({
      _id: `c_${i + 1}`,
      ...c,
    }));
    this.questions = questionsSeed.map((q, i) => ({
      _id: `q_${i + 1}`,
      ...q,
    }));
    this.resources = resourcesSeed.map((r, i) => ({
      _id: `res_${i + 1}`,
      ...r,
    }));
    this.challenges = challengesSeed.map((ch, i) => ({
      _id: `chal_${i + 1}`,
      careerId: `c_${i + 1}`,
      ...ch,
    }));
    this.roadmaps = [];
    this.progresses = [];
    this.careerMatches = [];
    this.challengeSubmissions = [];
    this.chatMessages = [];
  }

  async createUser({ name, email, password, education, interests, goals, skills }) {
    const existing = this.users.find(u => u.email.toLowerCase() === email.toLowerCase());
    if (existing) {
      throw new Error('User with this email already exists');
    }
    const salt = await bcrypt.genSalt(10);
    const passwordHash = await bcrypt.hash(password, salt);
    const user = {
      _id: `usr_${Date.now()}`,
      name,
      email: email.toLowerCase(),
      passwordHash,
      education: education || {},
      interests: interests || [],
      goals: goals || [],
      skills: skills || [],
      onboardingCompleted: false,
      assessmentCompleted: false,
      selectedCareerId: null,
      createdAt: new Date(),
      updatedAt: new Date(),
      async comparePassword(candidatePassword) {
        return await bcrypt.compare(candidatePassword, this.passwordHash);
      },
      save: async function () {
        return this;
      },
      toObject: function () {
        return { ...this };
      }
    };
    this.users.push(user);
    return user;
  }

  async findUserByEmail(email) {
    return this.users.find(u => u.email.toLowerCase() === email.toLowerCase()) || null;
  }

  async findUserById(id) {
    return this.users.find(u => u._id === id || u._id.toString() === id.toString()) || null;
  }
}

module.exports = new InMemoryStore();
