class SkillGapService {
  /**
   * Analyze skill gaps between a student's skills and a target career's requirements.
   * @param {Array} userSkills - [{ name, proficiency, category }]
   * @param {Object} career - Career document with requiredSkills [{ name, requiredLevel, weight, category }]
   */
  calculateSkillGaps(userSkills = [], career) {
    const skillsAnalysis = [];
    let totalGapSum = 0;
    let totalMaxRequired = 0;

    if (!career || !career.requiredSkills) {
      return {
        skills: [],
        overallGap: 0,
        prioritySkills: [],
        aiSummary: 'No required skills defined for this career.'
      };
    }

    career.requiredSkills.forEach(req => {
      const userSkill = userSkills.find(
        s => s.name.toLowerCase() === req.name.toLowerCase()
      );
      const currentLevel = userSkill ? userSkill.proficiency : 0;
      const requiredLevel = req.requiredLevel || 75;
      const gap = Math.max(0, requiredLevel - currentLevel);
      const weight = req.weight || 1.0;

      totalGapSum += gap * weight;
      totalMaxRequired += requiredLevel * weight;

      let priority = 'Low';
      if (gap === 0) {
        priority = 'Mastered';
      } else if (gap >= 30 || (gap >= 20 && weight >= 1.1)) {
        priority = 'High';
      } else if (gap >= 15) {
        priority = 'Medium';
      }

      skillsAnalysis.push({
        name: req.name,
        currentLevel,
        requiredLevel,
        gap,
        priority,
        category: req.category || 'Technical',
        weight
      });
    });

    // Sort skills: High priority first, then descending gap
    skillsAnalysis.sort((a, b) => {
      const priorityOrder = { High: 3, Medium: 2, Low: 1, Mastered: 0 };
      if (priorityOrder[b.priority] !== priorityOrder[a.priority]) {
        return priorityOrder[b.priority] - priorityOrder[a.priority];
      }
      return b.gap - a.gap;
    });

    const overallGap = totalMaxRequired > 0 ? Math.round((totalGapSum / totalMaxRequired) * 100) : 0;
    const prioritySkills = skillsAnalysis
      .filter(s => s.priority === 'High' || s.priority === 'Medium')
      .slice(0, 4)
      .map(s => s.name);

    return {
      skills: skillsAnalysis,
      overallGap,
      prioritySkills
    };
  }
}

module.exports = new SkillGapService();
