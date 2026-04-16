// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resume_analysis_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ResumeAnalysis _$ResumeAnalysisFromJson(Map<String, dynamic> json) =>
    _ResumeAnalysis(
      jobRole: json['jobRole'] as String,
      matchScore: _toDouble(json['matchScore']),
      atsScore: json['atsScore'] == null ? 0.0 : _toDouble(json['atsScore']),
      keywordCoverage: json['keywordCoverage'] == null
          ? 0.0
          : _toDouble(json['keywordCoverage']),
      detectedSkills:
          (json['detectedSkills'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      missingSkills:
          (json['missingSkills'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      sectionScores:
          (json['sectionScores'] as List<dynamic>?)
              ?.map((e) => AtsSectionScore.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      atsChecks:
          (json['atsChecks'] as List<dynamic>?)
              ?.map((e) => AtsCheck.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      strengths:
          (json['strengths'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      improvementPriorities:
          (json['improvementPriorities'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      rewriteSuggestions:
          (json['rewriteSuggestions'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      summary: json['summary'] as String? ?? '',
      recommendedResources:
          (json['recommendedResources'] as List<dynamic>?)
              ?.map((e) => AnalysisResource.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$ResumeAnalysisToJson(_ResumeAnalysis instance) =>
    <String, dynamic>{
      'jobRole': instance.jobRole,
      'matchScore': instance.matchScore,
      'atsScore': instance.atsScore,
      'keywordCoverage': instance.keywordCoverage,
      'detectedSkills': instance.detectedSkills,
      'missingSkills': instance.missingSkills,
      'sectionScores': instance.sectionScores,
      'atsChecks': instance.atsChecks,
      'strengths': instance.strengths,
      'improvementPriorities': instance.improvementPriorities,
      'rewriteSuggestions': instance.rewriteSuggestions,
      'summary': instance.summary,
      'recommendedResources': instance.recommendedResources,
    };

_AtsSectionScore _$AtsSectionScoreFromJson(Map<String, dynamic> json) =>
    _AtsSectionScore(
      section: json['section'] as String,
      score: _toDouble(json['score']),
      details: json['details'] as String?,
    );

Map<String, dynamic> _$AtsSectionScoreToJson(_AtsSectionScore instance) =>
    <String, dynamic>{
      'section': instance.section,
      'score': instance.score,
      'details': instance.details,
    };

_AtsCheck _$AtsCheckFromJson(Map<String, dynamic> json) => _AtsCheck(
  category: json['category'] as String,
  status: json['status'] as String,
  detail: json['detail'] as String,
  impact: json['impact'] as String?,
  fix: json['fix'] as String?,
);

Map<String, dynamic> _$AtsCheckToJson(_AtsCheck instance) => <String, dynamic>{
  'category': instance.category,
  'status': instance.status,
  'detail': instance.detail,
  'impact': instance.impact,
  'fix': instance.fix,
};

_AnalysisResource _$AnalysisResourceFromJson(Map<String, dynamic> json) =>
    _AnalysisResource(
      title: json['title'] as String,
      url: json['url'] as String,
      description: json['description'] as String?,
      platform: json['platform'] as String?,
    );

Map<String, dynamic> _$AnalysisResourceToJson(_AnalysisResource instance) =>
    <String, dynamic>{
      'title': instance.title,
      'url': instance.url,
      'description': instance.description,
      'platform': instance.platform,
    };

_ResumeUploadRequest _$ResumeUploadRequestFromJson(Map<String, dynamic> json) =>
    _ResumeUploadRequest(
      jobRole: json['jobRole'] as String,
      resumeFilePath: json['resumeFilePath'] as String,
      fileType: json['fileType'] as String,
    );

Map<String, dynamic> _$ResumeUploadRequestToJson(
  _ResumeUploadRequest instance,
) => <String, dynamic>{
  'jobRole': instance.jobRole,
  'resumeFilePath': instance.resumeFilePath,
  'fileType': instance.fileType,
};

_JobRoleSkills _$JobRoleSkillsFromJson(Map<String, dynamic> json) =>
    _JobRoleSkills(
      role: json['role'] as String,
      skills:
          (json['skills'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$JobRoleSkillsToJson(_JobRoleSkills instance) =>
    <String, dynamic>{'role': instance.role, 'skills': instance.skills};
