class ApiEndpoints {
  // Production Render Backend API URL
  static const String defaultBaseUrl = 'https://ai-career-guidance-lhoo.onrender.com/api';
  static const String localhostBaseUrl = 'https://ai-career-guidance-lhoo.onrender.com/api';

  // Auth
  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String me = '/auth/me';
  static const String logout = '/auth/logout';

  // User
  static const String userProfile = '/users/profile';

  // Assessment
  static const String assessmentQuestions = '/assessment/questions';
  static const String assessmentSubmit = '/assessment/submit';
  static const String assessmentResult = '/assessment/result';

  // Careers
  static const String careers = '/careers';
  static const String careerMatches = '/careers/matches';
  static String careerDetail(String id) => '/careers/$id';
  static String careerSkillGap(String id) => '/careers/$id/skill-gap';
  static String careerExplanation(String id) => '/careers/$id/explanation';

  // Roadmap
  static const String roadmap = '/roadmap';
  static const String roadmapGenerate = '/roadmap/generate';
  static String roadmapTask(String taskId) => '/roadmap/tasks/$taskId';

  // Resources
  static const String resources = '/resources';
  static String resourceDetail(String id) => '/resources/$id';

  // Challenges
  static const String challenges = '/challenges';
  static String challengeDetail(String id) => '/challenges/$id';
  static String challengeSubmit(String id) => '/challenges/$id/submit';

  // Mentor
  static const String mentorChat = '/mentor/chat';
  static const String mentorHistory = '/mentor/history';

  // Simulator
  static const String whatIfSimulator = '/simulator/what-if';

  // Progress
  static const String progress = '/progress';

  // Reassessment
  static const String reassessment = '/reassessment';
  static const String reassessmentHistory = '/reassessment/history';
}
