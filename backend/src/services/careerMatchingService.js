class CareerMatchingService {
  /**
   * Calculates deterministic match score for a user against a single career.
   * @param {Object} user - User document with skills, interests, goals, preferences
   * @param {Object} career - Career document with required skills, weights, aptitudeProfile, interestTags
   * @param {Object} careerDNA - Calculated Career DNA dimensions { analytical, technical, creativity, communication, leadership, problemSolving, adaptability, research }
   * @param {Number} challengeScore - Practical challenge performance (0-100)
   */
  calculateCareerMatch(user, career, careerDNA = {}, challengeScore = 75) {
    const userSkills = user.skills || [];
    const userInterests = user.interests || [];

    // 1. SKILLS MATCH SCORE (0-100)
    let totalSkillWeight = 0;
    let weightedSkillScore = 0;
    const strengthFactors = [];
    const gapFactors = [];

    if (career.requiredSkills && career.requiredSkills.length > 0) {
      career.requiredSkills.forEach(req => {
        const weight = req.weight || 1.0;
        totalSkillWeight += weight;

        const foundUserSkill = userSkills.find(
          s => s.name.toLowerCase() === req.name.toLowerCase()
        );
        const currentLevel = foundUserSkill ? foundUserSkill.proficiency : 0;
        const requiredLevel = req.requiredLevel || 70;

        const ratio = Math.min(1.0, currentLevel / requiredLevel);
        weightedSkillScore += ratio * 100 * weight;

        if (currentLevel >= requiredLevel * 0.8) {
          strengthFactors.push(`Solid proficiency in ${req.name} (${currentLevel}%)`);
        } else {
          const delta = requiredLevel - currentLevel;
          gapFactors.push(`${req.name} needs improvement (Current: ${currentLevel}%, Target: ${requiredLevel}%, Gap: ${delta}%)`);
        }
      });
    }

    const skillsScore = totalSkillWeight > 0 ? Math.round(weightedSkillScore / totalSkillWeight) : 60;

    // 2. APTITUDE / CAREER DNA SCORE (0-100)
    let totalAptitudeDiff = 0;
    let aptCount = 0;
    const targetApt = career.aptitudeProfile || {
      analytical: 70, technical: 70, creativity: 60, communication: 60,
      leadership: 50, problemSolving: 75, adaptability: 70, research: 60
    };

    const dimensions = ['analytical', 'technical', 'creativity', 'communication', 'leadership', 'problemSolving', 'adaptability', 'research'];
    dimensions.forEach(dim => {
      if (careerDNA[dim] !== undefined && targetApt[dim] !== undefined) {
        const diff = Math.abs(careerDNA[dim] - targetApt[dim]);
        totalAptitudeDiff += diff;
        aptCount++;

        if (careerDNA[dim] >= targetApt[dim]) {
          if (strengthFactors.length < 5) {
            strengthFactors.push(`Strong ${dim.charAt(0).toUpperCase() + dim.slice(1)} aptitude (${careerDNA[dim]} / 100)`);
          }
        }
      }
    });

    const avgAptitudeDiff = aptCount > 0 ? totalAptitudeDiff / aptCount : 20;
    const aptitudeScore = Math.max(0, Math.min(100, Math.round(100 - avgAptitudeDiff)));

    // 3. INTERESTS MATCH SCORE (0-100)
    let interestMatches = 0;
    if (career.interestTags && career.interestTags.length > 0 && userInterests.length > 0) {
      career.interestTags.forEach(tag => {
        if (userInterests.some(ui => ui.toLowerCase().includes(tag.toLowerCase()) || tag.toLowerCase().includes(ui.toLowerCase()))) {
          interestMatches++;
        }
      });
      const interestRatio = Math.min(1.0, (interestMatches * 1.5) / career.interestTags.length);
      var interestsScore = Math.round(interestRatio * 100);
    } else {
      var interestsScore = 65;
    }

    if (interestMatches > 0 && strengthFactors.length < 6) {
      strengthFactors.push(`High personal interest alignment with ${career.category}`);
    }

    // 4. WORK PREFERENCES SCORE (0-100)
    const workPreferencesScore = 78;

    // 5. WEIGHTED AGGREGATION
    const weights = career.weights || {
      skills: 0.35,
      aptitude: 0.25,
      interests: 0.20,
      workPreferences: 0.10,
      challenge: 0.10
    };

    const finalScore = Math.round(
      (skillsScore * (weights.skills || 0.35)) +
      (aptitudeScore * (weights.aptitude || 0.25)) +
      (interestsScore * (weights.interests || 0.20)) +
      (workPreferencesScore * (weights.workPreferences || 0.10)) +
      (challengeScore * (weights.challenge || 0.10))
    );

    const boundedScore = Math.max(10, Math.min(99, finalScore));

    return {
      score: boundedScore,
      breakdown: {
        skillsScore,
        aptitudeScore,
        interestsScore,
        workPreferencesScore,
        challengeScore
      },
      strengthFactors: strengthFactors.slice(0, 5),
      gapFactors: gapFactors.slice(0, 5)
    };
  }

  /**
   * Ranks all careers against a user profile
   */
  rankCareers(user, careers, careerDNA = {}, challengeScoresMap = {}) {
    return careers.map(career => {
      const challengeScore = challengeScoresMap[career._id?.toString() || career.name] || 75;
      const matchResult = this.calculateCareerMatch(user, career, careerDNA, challengeScore);
      return {
        career,
        ...matchResult
      };
    }).sort((a, b) => b.score - a.score);
  }
}

module.exports = new CareerMatchingService();
