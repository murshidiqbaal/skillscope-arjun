import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../features/resume_validator/models/resume_analysis_model.dart';
import '../models/skill_model.dart';

class SkillsApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: AppConstants.fastapiBaseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );

  Future<List<SkillModel>> fetchTrendingSkills() async {
    try {
      final response = await _dio.get('/skills/trending');

      if (response.statusCode == 200) {
        final List data = response.data;
        return data.map((json) => SkillModel.fromJson(json)).toList();
      } else {
        throw Exception('Server returned ${response.statusCode}');
      }
    } on DioException catch (e) {
      String message = 'Connection failed';
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        message = 'Request timed out. Please try again.';
      } else if (e.response?.data != null &&
          e.response?.data['detail'] != null) {
        message = e.response?.data['detail'];
      }
      throw Exception(message);
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  Future<List<AnalysisResource>> fetchSkillResources(String skillName) async {
    try {
      final response = await _dio.get('/skills/$skillName/resources');

      if (response.statusCode == 200) {
        final List resourcesJson = response.data['recommendedResources'] ?? [];
        return resourcesJson
            .map((json) => AnalysisResource.fromJson(json))
            .toList();
      } else {
        throw Exception('Server returned ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception(
          e.response?.data?['detail'] ?? 'Failed to fetch resources');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}

final skillsApiServiceProvider = Provider((ref) => SkillsApiService());
