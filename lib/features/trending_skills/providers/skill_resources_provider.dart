import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../features/resume_validator/models/resume_analysis_model.dart';
import '../services/skills_api_service.dart';

/// Provider that fetches learning resources for a specific skill from the backend.
/// The backend handles the logic of checking Supabase first, then falling back to Groq AI.
final skillResourcesProvider = FutureProvider.family<List<AnalysisResource>, String>((ref, skillName) async {
  final apiService = ref.watch(skillsApiServiceProvider);
  return apiService.fetchSkillResources(skillName);
});
