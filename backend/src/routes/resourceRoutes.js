const express = require('express');
const router = express.Router();
const { getResources, getResourceById } = require('../controllers/resourceController');
const { protect } = require('../middleware/authMiddleware');

router.get('/', protect, getResources);
router.get('/:id', protect, getResourceById);

module.exports = router;
