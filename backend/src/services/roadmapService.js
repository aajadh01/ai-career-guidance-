class RoadmapService {
  /**
   * Generates a personalized roadmap for a user and career
   */
  generatePersonalizedRoadmap(career, skillGapResult = {}) {
    const template = career.roadmapTemplate || [];
    const prioritySkills = skillGapResult.prioritySkills || [];

    const phases = template.map((phaseTpl, idx) => {
      const phaseTasks = (phaseTpl.tasks || []).map(task => ({
        title: task.title,
        type: task.type || 'learning',
        description: task.description || '',
        estimatedHours: task.estimatedHours || 10,
        completed: false,
        completedAt: null
      }));

      // If priority skills match this phase, inject focused practice tasks
      const matchingPrioritySkills = (phaseTpl.skills || []).filter(s =>
        prioritySkills.some(ps => ps.toLowerCase().includes(s.toLowerCase()) || s.toLowerCase().includes(ps.toLowerCase()))
      );

      if (matchingPrioritySkills.length > 0 && phaseTasks.length < 6) {
        phaseTasks.push({
          title: `Accelerated Mastery: Deep Dive Practice in ${matchingPrioritySkills.join(' & ')}`,
          type: 'practice',
          description: `Targeted challenge to bridge your highest-priority skill gaps in ${matchingPrioritySkills.join(', ')}.`,
          estimatedHours: 15,
          completed: false,
          completedAt: null
        });
      }

      return {
        phaseNumber: phaseTpl.phase || idx + 1,
        title: phaseTpl.title,
        duration: phaseTpl.duration || '0-3 Months',
        description: phaseTpl.description || '',
        skills: phaseTpl.skills || [],
        completed: false,
        tasks: phaseTasks
      };
    });

    return {
      targetRole: career.roles?.entryLevel?.[0] || career.name,
      phases,
      overallProgress: 0,
      aiRoadmapAdvice: `Focus first on Phase 1 foundations. Dedicating 8-10 hours weekly on practical project milestones will build measurable portfolio momentum.`
    };
  }

  /**
   * Recalculates progress percentage when tasks are updated
   */
  calculateProgress(phases = []) {
    let totalTasks = 0;
    let completedTasks = 0;

    phases.forEach(phase => {
      let phaseAllCompleted = true;
      (phase.tasks || []).forEach(task => {
        totalTasks++;
        if (task.completed) {
          completedTasks++;
        } else {
          phaseAllCompleted = false;
        }
      });
      phase.completed = (phase.tasks && phase.tasks.length > 0) ? phaseAllCompleted : false;
    });

    const overallProgress = totalTasks > 0 ? Math.round((completedTasks / totalTasks) * 100) : 0;
    return {
      phases,
      overallProgress,
      completedTasksCount: completedTasks,
      totalTasksCount: totalTasks
    };
  }
}

module.exports = new RoadmapService();
