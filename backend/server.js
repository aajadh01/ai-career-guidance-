const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const morgan = require('morgan');
const rateLimit = require('express-rate-limit');

const env = require('./src/config/env');
const connectDB = require('./src/config/database');
const { errorHandler, notFound } = require('./src/middleware/errorMiddleware');

// Route imports
const authRoutes = require('./src/routes/authRoutes');
const userRoutes = require('./src/routes/userRoutes');
const assessmentRoutes = require('./src/routes/assessmentRoutes');
const careerRoutes = require('./src/routes/careerRoutes');
const roadmapRoutes = require('./src/routes/roadmapRoutes');
const progressRoutes = require('./src/routes/progressRoutes');
const challengeRoutes = require('./src/routes/challengeRoutes');
const mentorRoutes = require('./src/routes/mentorRoutes');
const simulatorRoutes = require('./src/routes/simulatorRoutes');
const reassessmentRoutes = require('./src/routes/reassessmentRoutes');
const resourceRoutes = require('./src/routes/resourceRoutes');

// Initialize app
const app = express();

// Connect to MongoDB
connectDB();

// Security Middlewares
app.use(helmet());
app.use(cors({
  origin: '*',
  methods: ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'],
  allowedHeaders: ['Content-Type', 'Authorization']
}));

// Rate limiting (100 requests per 15 minutes per IP)
const limiter = rateLimit({
  windowMs: 15 * 60 * 1000,
  max: 300,
  standardHeaders: true,
  legacyHeaders: false,
  message: {
    success: false,
    error: 'Too many requests from this IP, please try again after 15 minutes'
  }
});
app.use('/api', limiter);

// Request parsing & logging
app.use(express.json({ limit: '10mb' }));
app.use(express.urlencoded({ extended: true }));
if (env.NODE_ENV === 'development') {
  app.use(morgan('dev'));
}

// Health Check API
app.get('/api/health', (req, res) => {
  res.json({
    status: 'online',
    message: 'AI Career Guidance API is running smoothly',
    timestamp: new Date(),
    environment: env.NODE_ENV
  });
});

// API Routes
app.use('/api/auth', authRoutes);
app.use('/api/users', userRoutes);
app.use('/api/assessment', assessmentRoutes);
app.use('/api/careers', careerRoutes);
app.use('/api/roadmap', roadmapRoutes);
app.use('/api/progress', progressRoutes);
app.use('/api/challenges', challengeRoutes);
app.use('/api/mentor', mentorRoutes);
app.use('/api/simulator', simulatorRoutes);
app.use('/api/reassessment', reassessmentRoutes);
app.use('/api/resources', resourceRoutes);

// Error Handling Middlewares
app.use(notFound);
app.use(errorHandler);

// Start server
const PORT = env.PORT || 5000;
const server = app.listen(PORT, () => {
  console.log(`====================================================`);
  console.log(`  AI Career Guidance API Server running on port ${PORT}`);
  console.log(`  Environment: ${env.NODE_ENV}`);
  console.log(`  Health check: http://localhost:${PORT}/api/health`);
  console.log(`====================================================`);
});

// Handle unhandled promise rejections
process.on('unhandledRejection', (err) => {
  console.error(`[Unhandled Rejection Error]: ${err.message}`);
});

module.exports = app;
