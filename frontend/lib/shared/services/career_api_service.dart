import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_client.dart';
import '../models/user_model.dart';
import '../models/career_model.dart';
import '../models/question_model.dart';
import '../models/assessment_result_model.dart';
import '../models/roadmap_model.dart';
import '../models/challenge_model.dart';
import '../models/resource_model.dart';
import '../models/chat_message_model.dart';

class CareerApiService {
  final ApiClient _client;

  CareerApiService({ApiClient? client}) : _client = client ?? ApiClient();

  // AUTH
  Future<Map<String, dynamic>> login(String email, String password) async {
    final res = await _client.post(ApiEndpoints.login, data: {'email': email, 'password': password});
    return res.data['data'];
  }

  Future<Map<String, dynamic>> register(String name, String email, String password) async {
    final res = await _client.post(ApiEndpoints.register, data: {'name': name, 'email': email, 'password': password});
    return res.data['data'];
  }

  Future<UserModel> getProfile() async {
    final res = await _client.get(ApiEndpoints.userProfile);
    return UserModel.fromJson(res.data['data']);
  }

  Future<UserModel> updateProfile(Map<String, dynamic> data) async {
    final res = await _client.put(ApiEndpoints.userProfile, data: data);
    return UserModel.fromJson(res.data['data']);
  }

  // ASSESSMENT
  Future<List<QuestionModel>> getQuestions() async {
    final res = await _client.get(ApiEndpoints.assessmentQuestions);
    final list = res.data['data'] as List<dynamic>;
    return list.map((e) => QuestionModel.fromJson(Map<String, dynamic>.from(e))).toList();
  }

  Future<AssessmentResultModel> submitAssessment(List<Map<String, dynamic>> answers) async {
    final res = await _client.post(ApiEndpoints.assessmentSubmit, data: {'answers': answers});
    return AssessmentResultModel.fromJson(res.data['data']);
  }

  Future<AssessmentResultModel?> getAssessmentResult() async {
    try {
      final res = await _client.get(ApiEndpoints.assessmentResult);
      return AssessmentResultModel.fromJson(res.data['data']);
    } catch (_) {
      return null;
    }
  }

  // CAREERS
  Future<List<CareerModel>> getCareers({String? category, String? search}) async {
    final res = await _client.get(ApiEndpoints.careers, queryParameters: {
      if (category != null && category != 'All') 'category': category,
      if (search != null && search.isNotEmpty) 'search': search,
    });
    final list = res.data['data'] as List<dynamic>;
    return list.map((e) => CareerModel.fromJson(Map<String, dynamic>.from(e))).toList();
  }

  Future<List<CareerModel>> getCareerMatches() async {
    final res = await _client.get(ApiEndpoints.careerMatches);
    final list = res.data['data'] as List<dynamic>;
    return list.map((e) => CareerModel.fromJson(Map<String, dynamic>.from(e))).toList();
  }

  Future<CareerModel> getCareerDetail(String id) async {
    final res = await _client.get(ApiEndpoints.careerDetail(id));
    return CareerModel.fromJson(res.data['data']);
  }

  Future<Map<String, dynamic>> getSkillGap(String careerId) async {
    final res = await _client.get(ApiEndpoints.careerSkillGap(careerId));
    return res.data['data'];
  }

  Future<Map<String, dynamic>> getCareerExplanation(String careerId) async {
    final res = await _client.get(ApiEndpoints.careerExplanation(careerId));
    return res.data['data'];
  }

  // ROADMAP
  Future<RoadmapModel> getRoadmap() async {
    final res = await _client.get(ApiEndpoints.roadmap);
    return RoadmapModel.fromJson(res.data['data']);
  }

  Future<RoadmapModel> generateRoadmap(String careerId) async {
    final res = await _client.post(ApiEndpoints.roadmapGenerate, data: {'careerId': careerId});
    return RoadmapModel.fromJson(res.data['data']);
  }

  Future<Map<String, dynamic>> updateTaskStatus(String taskId, bool completed) async {
    final res = await _client.put(ApiEndpoints.roadmapTask(taskId), data: {'completed': completed});
    return res.data['data'];
  }

  Future<RoadmapModel> toggleRoadmapTask(String taskId) async {
    await _client.put(ApiEndpoints.roadmapTask(taskId), data: {'completed': true});
    return await getRoadmap();
  }

  // RESOURCES
  Future<List<ResourceModel>> getResources({String? type, String? difficulty, String? category, String? search}) async {
    final res = await _client.get(ApiEndpoints.resources, queryParameters: {
      if (type != null && type != 'All') 'type': type,
      if (difficulty != null && difficulty != 'All') 'difficulty': difficulty,
      if (category != null && category != 'All') 'category': category,
      if (search != null && search.isNotEmpty) 'search': search,
    });
    final list = res.data['data'] as List<dynamic>;
    return list.map((e) => ResourceModel.fromJson(Map<String, dynamic>.from(e))).toList();
  }

  // CHALLENGES
  Future<List<ChallengeModel>> getChallenges() async {
    final res = await _client.get(ApiEndpoints.challenges);
    final list = res.data['data'] as List<dynamic>;
    return list.map((e) => ChallengeModel.fromJson(Map<String, dynamic>.from(e))).toList();
  }

  Future<ChallengeModel> getChallengeDetail(String id) async {
    final res = await _client.get(ApiEndpoints.challengeDetail(id));
    return ChallengeModel.fromJson(res.data['data']);
  }

  Future<ChallengeSubmissionResult> submitChallenge(
    String challengeId,
    String submissionContent, [
    List<Map<String, String>> structuredAnswers = const [],
  ]) async {
    final res = await _client.post(
      ApiEndpoints.challengeSubmit(challengeId),
      data: {
        'submissionContent': submissionContent,
        'structuredAnswers': structuredAnswers,
      },
    );
    return ChallengeSubmissionResult.fromJson(res.data['data']);
  }

  // AI MENTOR
  Future<Map<String, dynamic>> chatWithMentor(String message) async {
    final res = await _client.post(ApiEndpoints.mentorChat, data: {'message': message});
    return res.data['data'];
  }

  Future<ChatMessageModel> sendMentorMessage(String message) async {
    final res = await chatWithMentor(message);
    return ChatMessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      role: 'assistant',
      content: res['reply'] ?? res['message'] ?? 'I am here to help you!',
      createdAt: DateTime.now(),
    );
  }

  Future<List<ChatMessageModel>> getMentorHistory() async {
    final res = await _client.get(ApiEndpoints.mentorHistory);
    final list = res.data['data'] as List<dynamic>;
    return list.map((e) => ChatMessageModel.fromJson(Map<String, dynamic>.from(e))).toList();
  }

  // WHAT-IF SIMULATOR
  Future<List<Map<String, dynamic>>> simulateWhatIf(List<Map<String, dynamic>> modifiedSkills) async {
    final res = await _client.post(ApiEndpoints.whatIfSimulator, data: {'modifiedSkills': modifiedSkills});
    final list = res.data['data']['results'] as List<dynamic>;
    return list.map((e) => Map<String, dynamic>.from(e)).toList();
  }

  // PROGRESS
  Future<Map<String, dynamic>> getProgress() async {
    final res = await _client.get(ApiEndpoints.progress);
    return res.data['data'];
  }

  // REASSESSMENT
  Future<Map<String, dynamic>> performReassessment(List<Map<String, dynamic>> answers) async {
    final res = await _client.post(ApiEndpoints.reassessment, data: {'answers': answers});
    return res.data['data'];
  }

  Future<List<AssessmentResultModel>> getReassessmentHistory() async {
    final res = await _client.get(ApiEndpoints.reassessmentHistory);
    final list = res.data['data'] as List<dynamic>;
    return list.map((e) => AssessmentResultModel.fromJson(Map<String, dynamic>.from(e))).toList();
  }
}
