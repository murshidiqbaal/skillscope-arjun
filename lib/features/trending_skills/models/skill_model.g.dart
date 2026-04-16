// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'skill_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SkillModel _$SkillModelFromJson(Map<String, dynamic> json) => _SkillModel(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  category: json['category'] as String,
  demandScore: (json['demand_score'] as num).toInt(),
  growthRate: (json['growth_rate'] as num).toInt(),
  isTrending: json['isTrending'] as bool? ?? false,
  iconUrl: json['iconUrl'] as String? ?? '',
  resources: (json['resources'] as List<dynamic>?)
      ?.map((e) => AnalysisResource.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SkillModelToJson(_SkillModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'category': instance.category,
      'demand_score': instance.demandScore,
      'growth_rate': instance.growthRate,
      'isTrending': instance.isTrending,
      'iconUrl': instance.iconUrl,
      'resources': instance.resources,
    };
