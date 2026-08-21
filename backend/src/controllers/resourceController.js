const Resource = require('../models/Resource');
const resourcesSeed = require('../constants/resourcesSeed');

// @desc   Get all learning resources with filtering
// @route  GET /api/resources
// @access Private / Public
const getResources = async (req, res, next) => {
  try {
    const { type, difficulty, category, search } = req.query;
    const filter = {};

    if (type && type !== 'All') {
      filter.type = type;
    }
    if (difficulty && difficulty !== 'All') {
      filter.difficulty = difficulty;
    }
    if (category && category !== 'All') {
      filter.careerCategory = category;
    }
    if (search) {
      filter.$or = [
        { title: { $regex: search, $options: 'i' } },
        { description: { $regex: search, $options: 'i' } },
        { skills: { $in: [new RegExp(search, 'i')] } }
      ];
    }

    let resources = await Resource.find(filter);
    if (resources.length === 0 && !search) {
      resources = resourcesSeed.filter(r => {
        if (type && type !== 'All' && r.type !== type) return false;
        if (difficulty && difficulty !== 'All' && r.difficulty !== difficulty) return false;
        if (category && category !== 'All' && r.careerCategory !== category) return false;
        return true;
      });
    }

    res.json({
      success: true,
      count: resources.length,
      data: resources
    });
  } catch (error) {
    next(error);
  }
};

// @desc   Get single resource
// @route  GET /api/resources/:id
// @access Private
const getResourceById = async (req, res, next) => {
  try {
    let resource = await Resource.findById(req.params.id);
    if (!resource) {
      resource = resourcesSeed.find(r => r._id?.toString() === req.params.id || r.title === req.params.id);
    }

    if (!resource) {
      return res.status(404).json({ success: false, error: 'Resource not found' });
    }

    res.json({
      success: true,
      data: resource
    });
  } catch (error) {
    next(error);
  }
};

module.exports = {
  getResources,
  getResourceById
};
