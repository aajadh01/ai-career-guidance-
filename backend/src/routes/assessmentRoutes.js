const express = require('express');
const router = express.Router();
const { getQuestions, submitAssessment, getAssessmentResult } = require('../controllers/assessmentController');
const { protect } = require('../middleware/authMiddleware');

router.use(protect);
router.get('/questions', getQuestions);
router.post('/submit', submitAssessment);
router.get('/result', getAssessmentResult);

module.exports = router;
