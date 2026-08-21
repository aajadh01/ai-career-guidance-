const express = require('express');
const router = express.Router();
const { getRoadmap, generateRoadmap, updateTaskStatus } = require('../controllers/roadmapController');
const { protect } = require('../middleware/authMiddleware');

router.use(protect);
router.get('/', getRoadmap);
router.post('/generate', generateRoadmap);
router.put('/tasks/:taskId', updateTaskStatus);

module.exports = router;
