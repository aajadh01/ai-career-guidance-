const mongoose = require('mongoose');
const env = require('./env');

const connectDB = async () => {
  try {
    const conn = await mongoose.connect(env.MONGODB_URI, {
      serverSelectionTimeoutMS: 5000,
    });
    console.log(`[Database] MongoDB Connected: ${conn.connection.host}`);
    return conn;
  } catch (error) {
    console.warn(`[Database Warning] Could not connect to MongoDB at ${env.MONGODB_URI}. Error: ${error.message}`);
    console.warn(`[Database Notice] Please provide a valid MongoDB Atlas URI in backend/.env if not using local MongoDB.`);
    return null;
  }
};

module.exports = connectDB;
