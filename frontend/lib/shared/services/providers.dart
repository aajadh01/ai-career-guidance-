import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/storage/token_storage.dart';
import '../models/user_model.dart';
import '../models/career_model.dart';
import '../models/assessment_result_model.dart';
import '../models/roadmap_model.dart';
import '../models/challenge_model.dart';
import '../models/resource_model.dart';
import 'career_api_service.dart';

String extractErrorMessage(dynamic e) {
  if (e is DioException) {
    final data = e.response?.data;
    if (data is Map) {
      if (data['error'] != null && data['error'].toString().isNotEmpty) {
        final err = data['error'].toString();
        if (err.toLowerCase().contains('already exists')) {
          return 'An account with this email already exists. Please sign in instead.';
        }
        return err;
      }
      if (data['message'] != null && data['message'].toString().isNotEmpty) {
        return data['message'].toString();
      }
    }
    if (e.response?.statusCode == 400) {
      return 'An account with this email already exists or invalid information was provided.';
    }
    if (e.response?.statusCode == 401) {
      return 'Incorrect email or password. Please try again.';
    }
    if (e.response?.statusCode == 404) {
      return 'Resource not found. Please try again.';
    }
    if (e.type == DioExceptionType.connectionTimeout || e.type == DioExceptionType.connectionError) {
      return 'Cannot connect to server. Please check your internet connection.';
    }
  }
  final str = e.toString();
  if (str.toLowerCase().contains('already exists')) {
    return 'An account with this email already exists. Please sign in instead.';
  }
  return str.replaceAll(RegExp(r'Exception:\s*'), '');
}

// Storage & Service Providers
final tokenStorageProvider = Provider<TokenStorage>((ref) => TokenStorage());
final apiServiceProvider = Provider<CareerApiService>((ref) => CareerApiService());

// Auth State Notifier
class AuthState {
  final bool isAuthenticated;
  final bool isLoading;
  final UserModel? user;
  final String? error;

  AuthState({
    this.isAuthenticated = false,
    this.isLoading = false,
    this.user,
    this.error,
  });

  AuthState copyWith({
    bool? isAuthenticated,
    bool? isLoading,
    UserModel? user,
    String? error,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isLoading: isLoading ?? this.isLoading,
      user: user ?? this.user,
      error: error,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  final CareerApiService _api;
  final TokenStorage _storage;

  AuthNotifier(this._api, this._storage) : super(AuthState()) {
    checkAuthStatus();
  }

  Future<void> checkAuthStatus() async {
    state = state.copyWith(isLoading: true);
    final token = await _storage.getToken();
    if (token != null && token.isNotEmpty) {
      try {
        final user = await _api.getProfile();
        state = state.copyWith(isAuthenticated: true, isLoading: false, user: user);
      } catch (_) {
        state = state.copyWith(isAuthenticated: false, isLoading: false);
      }
    } else {
      state = state.copyWith(isAuthenticated: false, isLoading: false);
    }
  }

  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final res = await _api.login(email, password);
      final token = res['token'];
      await _storage.saveToken(token);
      final user = await _api.getProfile();
      state = state.copyWith(isAuthenticated: true, isLoading: false, user: user);
      return true;
    } catch (e) {
      final cleanMsg = extractErrorMessage(e);
      state = state.copyWith(isLoading: false, error: cleanMsg);
      return false;
    }
  }

  Future<bool> register(String name, String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final res = await _api.register(name, email, password);
      final token = res['token'];
      await _storage.saveToken(token);
      final user = await _api.getProfile();
      state = state.copyWith(isAuthenticated: true, isLoading: false, user: user);
      return true;
    } catch (e) {
      final cleanMsg = extractErrorMessage(e);
      state = state.copyWith(isLoading: false, error: cleanMsg);
      return false;
    }
  }

  Future<void> updateUserProfile(Map<String, dynamic> data) async {
    try {
      final updated = await _api.updateProfile(data);
      state = state.copyWith(user: updated);
    } catch (_) {}
  }

  Future<void> logout() async {
    await _storage.clearAll();
    state = AuthState(isAuthenticated: false, isLoading: false);
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final api = ref.watch(apiServiceProvider);
  final storage = ref.watch(tokenStorageProvider);
  return AuthNotifier(api, storage);
});

// App State Providers
final careersProvider = FutureProvider<List<CareerModel>>((ref) async {
  final api = ref.watch(apiServiceProvider);
  return await api.getCareers();
});

final careerMatchesProvider = FutureProvider<List<CareerModel>>((ref) async {
  final api = ref.watch(apiServiceProvider);
  return await api.getCareerMatches();
});

final careerDetailProvider = FutureProvider.family<CareerModel, String>((ref, id) async {
  final api = ref.watch(apiServiceProvider);
  return await api.getCareerDetail(id);
});

final activeRoadmapProvider = FutureProvider<RoadmapModel>((ref) async {
  final api = ref.watch(apiServiceProvider);
  return await api.getRoadmap();
});

final assessmentResultProvider = FutureProvider<AssessmentResultModel?>((ref) async {
  final api = ref.watch(apiServiceProvider);
  return await api.getAssessmentResult();
});

final progressStatsProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  final api = ref.watch(apiServiceProvider);
  return await api.getProgress();
});

final challengesProvider = FutureProvider<List<ChallengeModel>>((ref) async {
  final api = ref.watch(apiServiceProvider);
  return await api.getChallenges();
});

final resourcesProvider = FutureProvider<List<ResourceModel>>((ref) async {
  final api = ref.watch(apiServiceProvider);
  final filter = ref.watch(resourceTypeFilterProvider);
  return await api.getResources(type: filter == 'All' ? null : filter);
});

final resourceTypeFilterProvider = StateProvider<String>((ref) => 'All');
final careerCategoryFilterProvider = StateProvider<String>((ref) => 'All');
final careerSearchQueryProvider = StateProvider<String>((ref) => '');
