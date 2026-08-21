const careerMatchingService = require('../src/services/careerMatchingService');
const skillGapService = require('../src/services/skillGapService');
const roadmapService = require('../src/services/roadmapService');
const careersSeed = require('../src/constants/careersSeed');

console.log('--- RUNNING BACKEND INTEGRATION & ALGORITHM TESTS ---');

function runTests() {
  let passed = 0;
  let failed = 0;

  function assert(condition, name) {
    if (condition) {
      console.log(`  [PASS] ${name}`);
      passed++;
    } else {
      console.error(`  [FAIL] ${name}`);
      failed++;
    }
  }

  // TEST 1: Deterministic Career Match Calculation
  const mockUser = {
    name: 'Alex Developer',
    interests: ['Data', 'Artificial Intelligence', 'Technology'],
    skills: [
      { name: 'Python', proficiency: 80, category: 'Technical' },
      { name: 'Statistics & Probability', proficiency: 75, category: 'Analytical' },
      { name: 'Machine Learning', proficiency: 60, category: 'Technical' },
      { name: 'SQL', proficiency: 70, category: 'Technical' }
    ]
  };

  const dataScientistCareer = careersSeed.find(c => c.name === 'Data Scientist');
  const mockCareerDNA = {
    analytical: 85, technical: 80, creativity: 60, communication: 70,
    leadership: 55, problemSolving: 85, adaptability: 75, research: 80
  };

  const match = careerMatchingService.calculateCareerMatch(mockUser, dataScientistCareer, mockCareerDNA, 85);
  assert(match.score >= 70 && match.score <= 95, `Career Match score is in realistic range: ${match.score}%`);
  assert(match.strengthFactors.length > 0, `Evidence-based strength factors identified (${match.strengthFactors.length})`);
  assert(match.gapFactors.length > 0, `Evidence-based gap factors identified (${match.gapFactors.length})`);

  // TEST 2: Skill Gap Analysis
  const gapResult = skillGapService.calculateSkillGaps(mockUser.skills, dataScientistCareer);
  assert(gapResult.skills.length === dataScientistCareer.requiredSkills.length, 'Analyzed all required career skills');
  assert(gapResult.prioritySkills.length > 0, `Priority skills identified: ${gapResult.prioritySkills.join(', ')}`);
  assert(gapResult.overallGap >= 0 && gapResult.overallGap <= 100, `Overall skill gap computed: ${gapResult.overallGap}%`);

  // TEST 3: Personalized Roadmap Generation
  const roadmap = roadmapService.generatePersonalizedRoadmap(dataScientistCareer, gapResult);
  assert(roadmap.phases.length > 0, `Roadmap generated with ${roadmap.phases.length} phases`);
  assert(roadmap.phases[0].tasks.length > 0, `Phase 1 contains ${roadmap.phases[0].tasks.length} actionable tasks`);

  // TEST 4: Roadmap Progress Calculation
  roadmap.phases[0].tasks[0].completed = true;
  roadmap.phases[0].tasks[1].completed = true;
  const progressRes = roadmapService.calculateProgress(roadmap.phases);
  assert(progressRes.completedTasksCount === 2, `Completed tasks count accurate (${progressRes.completedTasksCount})`);
  assert(progressRes.overallProgress > 0, `Overall progress calculated: ${progressRes.overallProgress}%`);

  // TEST 5: All 15 Careers Consistency Check
  assert(careersSeed.length >= 15, `Careers catalog contains at least 15 careers (found ${careersSeed.length})`);
  const ranked = careerMatchingService.rankCareers(mockUser, careersSeed, mockCareerDNA);
  assert(ranked.length === careersSeed.length, 'All careers ranked correctly');
  assert(ranked[0].score >= ranked[ranked.length - 1].score, 'Careers correctly sorted by match score descending');

  console.log(`\nTEST SUMMARY: ${passed} Passed, ${failed} Failed\n`);
  if (failed > 0) {
    process.exit(1);
  }
}

runTests();
