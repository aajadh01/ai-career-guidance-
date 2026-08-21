const mongoose = require('mongoose');
const env = require('../config/env');
const Career = require('../models/Career');
const Question = require('../models/Question');
const Resource = require('../models/Resource');
const Challenge = require('../models/Challenge');

const careersSeed = require('../constants/careersSeed');
const questionsSeed = require('../constants/questionsSeed');
const resourcesSeed = require('../constants/resourcesSeed');
const challengesSeed = require('../constants/challengesSeed');

const seedData = async () => {
  try {
    await mongoose.connect(env.MONGODB_URI, { serverSelectionTimeoutMS: 5000 });
    console.log('[Seeder] Connected to MongoDB for seeding...');

    // 1. Seed Careers
    await Career.deleteMany({});
    const createdCareers = await Career.insertMany(careersSeed);
    console.log(`[Seeder] Seeded ${createdCareers.length} Careers.`);

    const careerMap = {};
    createdCareers.forEach(c => {
      careerMap[c.name] = c._id;
    });

    // 2. Seed Questions
    await Question.deleteMany({});
    const createdQuestions = await Question.insertMany(questionsSeed);
    console.log(`[Seeder] Seeded ${createdQuestions.length} Questions.`);

    // 3. Seed Resources with linked Career IDs
    await Resource.deleteMany({});
    const preparedResources = resourcesSeed.map(res => {
      const matchingCareer = createdCareers.find(c => c.category === res.careerCategory);
      return {
        ...res,
        careerIds: matchingCareer ? [matchingCareer._id] : []
      };
    });
    const createdResources = await Resource.insertMany(preparedResources);
    console.log(`[Seeder] Seeded ${createdResources.length} Resources.`);

    // 4. Seed Challenges with linked Career IDs
    await Challenge.deleteMany({});
    const preparedChallenges = challengesSeed.map(ch => {
      const careerId = careerMap[ch.careerName] || createdCareers[0]._id;
      return {
        ...ch,
        careerId
      };
    });
    const createdChallenges = await Challenge.insertMany(preparedChallenges);
    console.log(`[Seeder] Seeded ${createdChallenges.length} Practical Challenges.`);

    console.log('[Seeder] Database Seeding Completed Successfully!');
    process.exit(0);
  } catch (error) {
    console.error(`[Seeder Error] Failed to seed database: ${error.message}`);
    process.exit(1);
  }
};

if (require.main === module) {
  seedData();
}

module.exports = seedData;
