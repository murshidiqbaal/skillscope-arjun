import 'package:freezed_annotation/freezed_annotation.dart';

part 'resume_analysis_model.freezed.dart';
part 'resume_analysis_model.g.dart';

@freezed
abstract class ResumeAnalysis with _$ResumeAnalysis {
  const factory ResumeAnalysis({
    required String jobRole,
    @JsonKey(fromJson: _toDouble) required double matchScore,
    @JsonKey(fromJson: _toDouble) @Default(0.0) double atsScore,
    @JsonKey(fromJson: _toDouble) @Default(0.0) double keywordCoverage,
    @Default([]) List<String> detectedSkills,
    @Default([]) List<String> missingSkills,
    @Default([]) List<AtsSectionScore> sectionScores,
    @Default([]) List<AtsCheck> atsChecks,
    @Default([]) List<String> strengths,
    @Default([]) List<String> improvementPriorities,
    @Default([]) List<String> rewriteSuggestions,
    @Default('') String summary,
    @Default([]) List<AnalysisResource> recommendedResources,
  }) = _ResumeAnalysis;

  factory ResumeAnalysis.fromJson(Map<String, dynamic> json) =>
      _$ResumeAnalysisFromJson(json);
}

@freezed
abstract class AtsSectionScore with _$AtsSectionScore {
  const factory AtsSectionScore({
    required String section,
    @JsonKey(fromJson: _toDouble) required double score,
    String? details,
  }) = _AtsSectionScore;

  factory AtsSectionScore.fromJson(Map<String, dynamic> json) =>
      _$AtsSectionScoreFromJson(json);
}

@freezed
abstract class AtsCheck with _$AtsCheck {
  const factory AtsCheck({
    required String category,
    required String status,
    required String detail,
    String? impact,
    String? fix,
  }) = _AtsCheck;

  factory AtsCheck.fromJson(Map<String, dynamic> json) =>
      _$AtsCheckFromJson(json);
}

@freezed
abstract class AnalysisResource with _$AnalysisResource {
  const factory AnalysisResource({
    required String title,
    required String url,
    String? description,
    String? platform,
  }) = _AnalysisResource;

  factory AnalysisResource.fromJson(Map<String, dynamic> json) =>
      _$AnalysisResourceFromJson(json);
}

@freezed
abstract class ResumeUploadRequest with _$ResumeUploadRequest {
  const factory ResumeUploadRequest({
    required String jobRole,
    required String resumeFilePath,
    required String fileType,
  }) = _ResumeUploadRequest;

  factory ResumeUploadRequest.fromJson(Map<String, dynamic> json) =>
      _$ResumeUploadRequestFromJson(json);
}

@freezed
abstract class JobRoleSkills with _$JobRoleSkills {
  const factory JobRoleSkills({
    required String role,
    @Default([]) List<String> skills,
  }) = _JobRoleSkills;

  factory JobRoleSkills.fromJson(Map<String, dynamic> json) =>
      _$JobRoleSkillsFromJson(json);
}

class ResumeValidationException implements Exception {
  final String message;
  final String? code;

  ResumeValidationException({required this.message, this.code});

  @override
  String toString() => message;
}

double _toDouble(dynamic value) {
  if (value is int) return value.toDouble();
  if (value is double) return value;
  if (value is String) return double.tryParse(value) ?? 0.0;
  return 0.0;
}
