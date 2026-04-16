import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../models/resume_analysis_model.dart';
import '../services/resume_api_services.dart';

/// Provider for Resume API Service
final resumeApiServiceProvider = Provider<ResumeApiService>((ref) {
  return ResumeApiService();
});

/// Provider for job roles list input by user
final selectedJobRolesProvider = StateProvider<List<String>>((ref) => []);

/// Provider for job description/requirements input
final jobDescriptionProvider = StateProvider<String>((ref) => '');

/// Provider for resume file path
final resumeFilePathProvider = StateProvider<String?>((ref) => null);

/// Provider for resume file type
final resumeFileTypeProvider = StateProvider<String?>((ref) => null);

/// State notifier for resume analysis
class ResumeAnalysisNotifier
    extends StateNotifier<AsyncValue<ResumeAnalysis?>> {
  final ResumeApiService apiService;

  ResumeAnalysisNotifier({required this.apiService})
    : super(const AsyncValue.data(null));

  /// Analyze resume against job roles and description
  Future<void> analyzeResume({
    required List<String> jobRoles,
    required String jobDescription,
    required String resumeFilePath,
    required String fileType,
  }) async {
    state = const AsyncValue.loading();

    try {
      // Validate inputs
      if (jobRoles.isEmpty) {
        throw ResumeValidationException(
          message: 'Please add at least one job role',
          code: 'EMPTY_JOB_ROLE',
        );
      }

      if (resumeFilePath.isEmpty) {
        throw ResumeValidationException(
          message: 'Please select a resume file',
          code: 'NO_RESUME_FILE',
        );
      }

      // Call API
      final result = await apiService.analyzeResume(
        jobRoles: jobRoles,
        description: jobDescription,
        resumeFilePath: resumeFilePath,
        fileType: fileType,
      );

      state = AsyncValue.data(result);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
      rethrow;
    }
  }

  /// Reset analysis state
  void reset() {
    state = const AsyncValue.data(null);
  }
}

/// State notifier provider for resume analysis
final resumeAnalysisProvider =
    StateNotifierProvider<ResumeAnalysisNotifier, AsyncValue<ResumeAnalysis?>>((
      ref,
    ) {
      final apiService = ref.watch(resumeApiServiceProvider);
      return ResumeAnalysisNotifier(apiService: apiService);
    });

/// Provider for job roles list
final jobRolesProvider = FutureProvider<List<JobRoleSkills>>((ref) async {
  final apiService = ref.watch(resumeApiServiceProvider);
  return apiService.getJobRoles();
});

/// Provider for learning resources based on missing skills
final learningResourcesProvider =
    FutureProvider.family<List<AnalysisResource>, List<String>>((
      ref,
      skills,
    ) async {
      final apiService = ref.watch(resumeApiServiceProvider);
      return apiService.getResourcesForSkills(skills);
    });

/// Provider for validation state
class ValidationState {
  final bool isJobRoleValid;
  final bool isResumeSelected;
  final String? jobRoleError;
  final String? resumeError;

  ValidationState({
    this.isJobRoleValid = true,
    this.isResumeSelected = false,
    this.jobRoleError,
    this.resumeError,
  });

  bool get isValid => isJobRoleValid && isResumeSelected;
}

/// Provider for form validation
final validationProvider = Provider<ValidationState>((ref) {
  final jobRoles = ref.watch(selectedJobRolesProvider);
  final resumeFile = ref.watch(resumeFilePathProvider);

  final isJobRoleValid = jobRoles.isNotEmpty;
  final isResumeSelected = resumeFile != null && resumeFile.isNotEmpty;

  return ValidationState(
    isJobRoleValid: isJobRoleValid,
    isResumeSelected: isResumeSelected,
    jobRoleError: !isJobRoleValid ? 'Please add at least one job role' : null,
    resumeError: !isResumeSelected ? 'Please select a resume file' : null,
  );
});

/// Provider for analyze button enabled state
final isAnalyzeButtonEnabledProvider = Provider<bool>((ref) {
  final validation = ref.watch(validationProvider);
  final analysis = ref.watch(resumeAnalysisProvider);

  // Disable if loading or validation fails
  return !analysis.isLoading && validation.isValid;
});
