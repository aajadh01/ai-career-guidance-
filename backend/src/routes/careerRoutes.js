const express = require('express');
const router = express.Router();
const {
  getCareers,
  getCareerMatches,
  getCareerById,
  getCareerSkillGap,
  getCareerExplanation
} = require('../controllers/careerController');
const { protect } = require('../middleware/authMiddleware');

router.get('/', getCareers);
router.get('/matches', protect, getCareerMatches);
router.get('/:id', protect, getCareerById);
router.get('/:id/skill-gap', protect, getCareerSkillGap);
router.get('/:id/explanation', protect, getCareerExplanation);

module.exports = router;
