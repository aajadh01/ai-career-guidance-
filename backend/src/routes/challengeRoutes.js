const express = require('express');
const router = express.Router();
const {
  getChallenges,
  getChallengeById,
  submitChallenge,
  getChallengeSubmissions
} = require('../controllers/challengeController');
const { protect } = require('../middleware/authMiddleware');

router.use(protect);
router.get('/', getChallenges);
router.get('/:id', getChallengeById);
router.post('/:id/submit', submitChallenge);
router.get('/:id/submissions', getChallengeSubmissions);

module.exports = router;
