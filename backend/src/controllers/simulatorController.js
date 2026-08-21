const User = require('../models/User');
const Career = require('../models/Career');
const Assessment = require('../models/Assessment');
const careerMatchingService = require('../services/careerMatchingService');
const careersSeed = require('../constants/careersSeed');

// @desc   Simulate What-If skill adjustments and recalculate career matches
// @route  POST /api/simulator/what-if
// @access Private
const simulateWhatIf = async (req, res, next) => {
  try {
    const { modifiedSkills } = req.body; // [{ name: 'Python', newLevel: 90 }]
    const user = await User.findById(req.user._id);
    const assessment = await Assessment.findOne({ userId: user._id }).sort({ createdAt: -1 });
    let careers = await Career.find();

    if (careers.length === 0) {
      careers = careersSeed;
    }

    const careerDNA = assessment ? assessment.careerDNA : {
      analytical: 75, technical: 70, creativity: 60, communication: 70,
      leadership: 60, problemSolving: 80, adaptability: 70, research: 65
    };

    // Calculate baseline matches
    const baselineRankings = careerMatchingService.rankCareers(user, careers, careerDNA);

    // Create simulated user clone with updated skill proficiencies
    const simulatedSkills = (user.skills || []).map(s => ({ ...s.toObject ? s.toObject() : s }));
    (modifiedSkills || []).forEach(mod => {
      const idx = simulatedSkills.findIndex(s => s.name.toLowerCase() === mod.name.toLowerCase());
      if (idx >= 0) {
        simulatedSkills[idx].proficiency = mod.newLevel;
      } else {
        simulatedSkills.push({
          name: mod.name,
          proficiency: mod.newLevel,
          category: 'Technical'
        });
      }
    });

    const simulatedUser = {
      ...user.toObject(),
      skills: simulatedSkills
    };

    // Recalculate simulated matches deterministically
    const simulatedRankings = careerMatchingService.rankCareers(simulatedUser, careers, careerDNA);

    // Merge comparisons
    const comparisonResults = simulatedRankings.map(sim => {
      const base = baselineRankings.find(b => (b.career._id?.toString() || b.career.name) === (sim.career._id?.toString() || sim.career.name));
      const beforeScore = base ? base.score : 60;
      const afterScore = sim.score;
      const delta = afterScore - beforeScore;

      return {
        careerId: sim.career._id,
        careerName: sim.career.name,
        category: sim.career.category,
        icon: sim.career.icon,
        salaryRange: sim.career.salaryRange?.display || '$80k - $150k / yr',
        growthRate: sim.career.growthRate,
        beforeScore,
        afterScore,
        delta,
        strengthFactors: sim.strengthFactors,
        gapFactors: sim.gapFactors
      };
    });

    res.json({
      success: true,
      data: {
        modifiedSkills,
        results: comparisonResults
      }
    });
  } catch (error) {
    next(error);
  }
};

module.exports = {
  simulateWhatIf
};
