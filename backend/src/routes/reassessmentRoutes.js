const express = require('express');
const router = express.Router();
const { performReassessment, getReassessmentHistory } = require('../controllers/reassessmentController');
const { protect } = require('../middleware/authMiddleware');

router.use(protect);
router.post('/', performReassessment);
router.get('/history', getReassessmentHistory);

module.exports = router;
