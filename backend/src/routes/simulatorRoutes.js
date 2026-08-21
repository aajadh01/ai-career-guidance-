const express = require('express');
const router = express.Router();
const { simulateWhatIf } = require('../controllers/simulatorController');
const { protect } = require('../middleware/authMiddleware');

router.use(protect);
router.post('/what-if', simulateWhatIf);
router.post('/recalculate', simulateWhatIf);

module.exports = router;
