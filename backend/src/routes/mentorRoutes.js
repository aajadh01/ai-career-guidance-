const express = require('express');
const router = express.Router();
const { chatWithMentor, getChatHistory } = require('../controllers/mentorController');
const { protect } = require('../middleware/authMiddleware');

router.use(protect);
router.post('/chat', chatWithMentor);
router.get('/history', getChatHistory);

module.exports = router;
