// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'resume_analysis_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ResumeAnalysis {

 String get jobRole;@JsonKey(fromJson: _toDouble) double get matchScore;@JsonKey(fromJson: _toDouble) double get atsScore;@JsonKey(fromJson: _toDouble) double get keywordCoverage; List<String> get detectedSkills; List<String> get missingSkills; List<AtsSectionScore> get sectionScores; List<AtsCheck> get atsChecks; List<String> get strengths; List<String> get improvementPriorities; List<String> get rewriteSuggestions; String get summary; List<AnalysisResource> get recommendedResources;
/// Create a copy of ResumeAnalysis
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResumeAnalysisCopyWith<ResumeAnalysis> get copyWith => _$ResumeAnalysisCopyWithImpl<ResumeAnalysis>(this as ResumeAnalysis, _$identity);

  /// Serializes this ResumeAnalysis to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResumeAnalysis&&(identical(other.jobRole, jobRole) || other.jobRole == jobRole)&&(identical(other.matchScore, matchScore) || other.matchScore == matchScore)&&(identical(other.atsScore, atsScore) || other.atsScore == atsScore)&&(identical(other.keywordCoverage, keywordCoverage) || other.keywordCoverage == keywordCoverage)&&const DeepCollectionEquality().equals(other.detectedSkills, detectedSkills)&&const DeepCollectionEquality().equals(other.missingSkills, missingSkills)&&const DeepCollectionEquality().equals(other.sectionScores, sectionScores)&&const DeepCollectionEquality().equals(other.atsChecks, atsChecks)&&const DeepCollectionEquality().equals(other.strengths, strengths)&&const DeepCollectionEquality().equals(other.improvementPriorities, improvementPriorities)&&const DeepCollectionEquality().equals(other.rewriteSuggestions, rewriteSuggestions)&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other.recommendedResources, recommendedResources));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,jobRole,matchScore,atsScore,keywordCoverage,const DeepCollectionEquality().hash(detectedSkills),const DeepCollectionEquality().hash(missingSkills),const DeepCollectionEquality().hash(sectionScores),const DeepCollectionEquality().hash(atsChecks),const DeepCollectionEquality().hash(strengths),const DeepCollectionEquality().hash(improvementPriorities),const DeepCollectionEquality().hash(rewriteSuggestions),summary,const DeepCollectionEquality().hash(recommendedResources));

@override
String toString() {
  return 'ResumeAnalysis(jobRole: $jobRole, matchScore: $matchScore, atsScore: $atsScore, keywordCoverage: $keywordCoverage, detectedSkills: $detectedSkills, missingSkills: $missingSkills, sectionScores: $sectionScores, atsChecks: $atsChecks, strengths: $strengths, improvementPriorities: $improvementPriorities, rewriteSuggestions: $rewriteSuggestions, summary: $summary, recommendedResources: $recommendedResources)';
}


}

/// @nodoc
abstract mixin class $ResumeAnalysisCopyWith<$Res>  {
  factory $ResumeAnalysisCopyWith(ResumeAnalysis value, $Res Function(ResumeAnalysis) _then) = _$ResumeAnalysisCopyWithImpl;
@useResult
$Res call({
 String jobRole,@JsonKey(fromJson: _toDouble) double matchScore,@JsonKey(fromJson: _toDouble) double atsScore,@JsonKey(fromJson: _toDouble) double keywordCoverage, List<String> detectedSkills, List<String> missingSkills, List<AtsSectionScore> sectionScores, List<AtsCheck> atsChecks, List<String> strengths, List<String> improvementPriorities, List<String> rewriteSuggestions, String summary, List<AnalysisResource> recommendedResources
});




}
/// @nodoc
class _$ResumeAnalysisCopyWithImpl<$Res>
    implements $ResumeAnalysisCopyWith<$Res> {
  _$ResumeAnalysisCopyWithImpl(this._self, this._then);

  final ResumeAnalysis _self;
  final $Res Function(ResumeAnalysis) _then;

/// Create a copy of ResumeAnalysis
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? jobRole = null,Object? matchScore = null,Object? atsScore = null,Object? keywordCoverage = null,Object? detectedSkills = null,Object? missingSkills = null,Object? sectionScores = null,Object? atsChecks = null,Object? strengths = null,Object? improvementPriorities = null,Object? rewriteSuggestions = null,Object? summary = null,Object? recommendedResources = null,}) {
  return _then(_self.copyWith(
jobRole: null == jobRole ? _self.jobRole : jobRole // ignore: cast_nullable_to_non_nullable
as String,matchScore: null == matchScore ? _self.matchScore : matchScore // ignore: cast_nullable_to_non_nullable
as double,atsScore: null == atsScore ? _self.atsScore : atsScore // ignore: cast_nullable_to_non_nullable
as double,keywordCoverage: null == keywordCoverage ? _self.keywordCoverage : keywordCoverage // ignore: cast_nullable_to_non_nullable
as double,detectedSkills: null == detectedSkills ? _self.detectedSkills : detectedSkills // ignore: cast_nullable_to_non_nullable
as List<String>,missingSkills: null == missingSkills ? _self.missingSkills : missingSkills // ignore: cast_nullable_to_non_nullable
as List<String>,sectionScores: null == sectionScores ? _self.sectionScores : sectionScores // ignore: cast_nullable_to_non_nullable
as List<AtsSectionScore>,atsChecks: null == atsChecks ? _self.atsChecks : atsChecks // ignore: cast_nullable_to_non_nullable
as List<AtsCheck>,strengths: null == strengths ? _self.strengths : strengths // ignore: cast_nullable_to_non_nullable
as List<String>,improvementPriorities: null == improvementPriorities ? _self.improvementPriorities : improvementPriorities // ignore: cast_nullable_to_non_nullable
as List<String>,rewriteSuggestions: null == rewriteSuggestions ? _self.rewriteSuggestions : rewriteSuggestions // ignore: cast_nullable_to_non_nullable
as List<String>,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,recommendedResources: null == recommendedResources ? _self.recommendedResources : recommendedResources // ignore: cast_nullable_to_non_nullable
as List<AnalysisResource>,
  ));
}

}


/// Adds pattern-matching-related methods to [ResumeAnalysis].
extension ResumeAnalysisPatterns on ResumeAnalysis {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResumeAnalysis value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResumeAnalysis() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResumeAnalysis value)  $default,){
final _that = this;
switch (_that) {
case _ResumeAnalysis():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResumeAnalysis value)?  $default,){
final _that = this;
switch (_that) {
case _ResumeAnalysis() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String jobRole, @JsonKey(fromJson: _toDouble)  double matchScore, @JsonKey(fromJson: _toDouble)  double atsScore, @JsonKey(fromJson: _toDouble)  double keywordCoverage,  List<String> detectedSkills,  List<String> missingSkills,  List<AtsSectionScore> sectionScores,  List<AtsCheck> atsChecks,  List<String> strengths,  List<String> improvementPriorities,  List<String> rewriteSuggestions,  String summary,  List<AnalysisResource> recommendedResources)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResumeAnalysis() when $default != null:
return $default(_that.jobRole,_that.matchScore,_that.atsScore,_that.keywordCoverage,_that.detectedSkills,_that.missingSkills,_that.sectionScores,_that.atsChecks,_that.strengths,_that.improvementPriorities,_that.rewriteSuggestions,_that.summary,_that.recommendedResources);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String jobRole, @JsonKey(fromJson: _toDouble)  double matchScore, @JsonKey(fromJson: _toDouble)  double atsScore, @JsonKey(fromJson: _toDouble)  double keywordCoverage,  List<String> detectedSkills,  List<String> missingSkills,  List<AtsSectionScore> sectionScores,  List<AtsCheck> atsChecks,  List<String> strengths,  List<String> improvementPriorities,  List<String> rewriteSuggestions,  String summary,  List<AnalysisResource> recommendedResources)  $default,) {final _that = this;
switch (_that) {
case _ResumeAnalysis():
return $default(_that.jobRole,_that.matchScore,_that.atsScore,_that.keywordCoverage,_that.detectedSkills,_that.missingSkills,_that.sectionScores,_that.atsChecks,_that.strengths,_that.improvementPriorities,_that.rewriteSuggestions,_that.summary,_that.recommendedResources);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String jobRole, @JsonKey(fromJson: _toDouble)  double matchScore, @JsonKey(fromJson: _toDouble)  double atsScore, @JsonKey(fromJson: _toDouble)  double keywordCoverage,  List<String> detectedSkills,  List<String> missingSkills,  List<AtsSectionScore> sectionScores,  List<AtsCheck> atsChecks,  List<String> strengths,  List<String> improvementPriorities,  List<String> rewriteSuggestions,  String summary,  List<AnalysisResource> recommendedResources)?  $default,) {final _that = this;
switch (_that) {
case _ResumeAnalysis() when $default != null:
return $default(_that.jobRole,_that.matchScore,_that.atsScore,_that.keywordCoverage,_that.detectedSkills,_that.missingSkills,_that.sectionScores,_that.atsChecks,_that.strengths,_that.improvementPriorities,_that.rewriteSuggestions,_that.summary,_that.recommendedResources);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ResumeAnalysis implements ResumeAnalysis {
  const _ResumeAnalysis({required this.jobRole, @JsonKey(fromJson: _toDouble) required this.matchScore, @JsonKey(fromJson: _toDouble) this.atsScore = 0.0, @JsonKey(fromJson: _toDouble) this.keywordCoverage = 0.0, final  List<String> detectedSkills = const [], final  List<String> missingSkills = const [], final  List<AtsSectionScore> sectionScores = const [], final  List<AtsCheck> atsChecks = const [], final  List<String> strengths = const [], final  List<String> improvementPriorities = const [], final  List<String> rewriteSuggestions = const [], this.summary = '', final  List<AnalysisResource> recommendedResources = const []}): _detectedSkills = detectedSkills,_missingSkills = missingSkills,_sectionScores = sectionScores,_atsChecks = atsChecks,_strengths = strengths,_improvementPriorities = improvementPriorities,_rewriteSuggestions = rewriteSuggestions,_recommendedResources = recommendedResources;
  factory _ResumeAnalysis.fromJson(Map<String, dynamic> json) => _$ResumeAnalysisFromJson(json);

@override final  String jobRole;
@override@JsonKey(fromJson: _toDouble) final  double matchScore;
@override@JsonKey(fromJson: _toDouble) final  double atsScore;
@override@JsonKey(fromJson: _toDouble) final  double keywordCoverage;
 final  List<String> _detectedSkills;
@override@JsonKey() List<String> get detectedSkills {
  if (_detectedSkills is EqualUnmodifiableListView) return _detectedSkills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_detectedSkills);
}

 final  List<String> _missingSkills;
@override@JsonKey() List<String> get missingSkills {
  if (_missingSkills is EqualUnmodifiableListView) return _missingSkills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_missingSkills);
}

 final  List<AtsSectionScore> _sectionScores;
@override@JsonKey() List<AtsSectionScore> get sectionScores {
  if (_sectionScores is EqualUnmodifiableListView) return _sectionScores;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sectionScores);
}

 final  List<AtsCheck> _atsChecks;
@override@JsonKey() List<AtsCheck> get atsChecks {
  if (_atsChecks is EqualUnmodifiableListView) return _atsChecks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_atsChecks);
}

 final  List<String> _strengths;
@override@JsonKey() List<String> get strengths {
  if (_strengths is EqualUnmodifiableListView) return _strengths;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_strengths);
}

 final  List<String> _improvementPriorities;
@override@JsonKey() List<String> get improvementPriorities {
  if (_improvementPriorities is EqualUnmodifiableListView) return _improvementPriorities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_improvementPriorities);
}

 final  List<String> _rewriteSuggestions;
@override@JsonKey() List<String> get rewriteSuggestions {
  if (_rewriteSuggestions is EqualUnmodifiableListView) return _rewriteSuggestions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rewriteSuggestions);
}

@override@JsonKey() final  String summary;
 final  List<AnalysisResource> _recommendedResources;
@override@JsonKey() List<AnalysisResource> get recommendedResources {
  if (_recommendedResources is EqualUnmodifiableListView) return _recommendedResources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recommendedResources);
}


/// Create a copy of ResumeAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResumeAnalysisCopyWith<_ResumeAnalysis> get copyWith => __$ResumeAnalysisCopyWithImpl<_ResumeAnalysis>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResumeAnalysisToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResumeAnalysis&&(identical(other.jobRole, jobRole) || other.jobRole == jobRole)&&(identical(other.matchScore, matchScore) || other.matchScore == matchScore)&&(identical(other.atsScore, atsScore) || other.atsScore == atsScore)&&(identical(other.keywordCoverage, keywordCoverage) || other.keywordCoverage == keywordCoverage)&&const DeepCollectionEquality().equals(other._detectedSkills, _detectedSkills)&&const DeepCollectionEquality().equals(other._missingSkills, _missingSkills)&&const DeepCollectionEquality().equals(other._sectionScores, _sectionScores)&&const DeepCollectionEquality().equals(other._atsChecks, _atsChecks)&&const DeepCollectionEquality().equals(other._strengths, _strengths)&&const DeepCollectionEquality().equals(other._improvementPriorities, _improvementPriorities)&&const DeepCollectionEquality().equals(other._rewriteSuggestions, _rewriteSuggestions)&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other._recommendedResources, _recommendedResources));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,jobRole,matchScore,atsScore,keywordCoverage,const DeepCollectionEquality().hash(_detectedSkills),const DeepCollectionEquality().hash(_missingSkills),const DeepCollectionEquality().hash(_sectionScores),const DeepCollectionEquality().hash(_atsChecks),const DeepCollectionEquality().hash(_strengths),const DeepCollectionEquality().hash(_improvementPriorities),const DeepCollectionEquality().hash(_rewriteSuggestions),summary,const DeepCollectionEquality().hash(_recommendedResources));

@override
String toString() {
  return 'ResumeAnalysis(jobRole: $jobRole, matchScore: $matchScore, atsScore: $atsScore, keywordCoverage: $keywordCoverage, detectedSkills: $detectedSkills, missingSkills: $missingSkills, sectionScores: $sectionScores, atsChecks: $atsChecks, strengths: $strengths, improvementPriorities: $improvementPriorities, rewriteSuggestions: $rewriteSuggestions, summary: $summary, recommendedResources: $recommendedResources)';
}


}

/// @nodoc
abstract mixin class _$ResumeAnalysisCopyWith<$Res> implements $ResumeAnalysisCopyWith<$Res> {
  factory _$ResumeAnalysisCopyWith(_ResumeAnalysis value, $Res Function(_ResumeAnalysis) _then) = __$ResumeAnalysisCopyWithImpl;
@override @useResult
$Res call({
 String jobRole,@JsonKey(fromJson: _toDouble) double matchScore,@JsonKey(fromJson: _toDouble) double atsScore,@JsonKey(fromJson: _toDouble) double keywordCoverage, List<String> detectedSkills, List<String> missingSkills, List<AtsSectionScore> sectionScores, List<AtsCheck> atsChecks, List<String> strengths, List<String> improvementPriorities, List<String> rewriteSuggestions, String summary, List<AnalysisResource> recommendedResources
});




}
/// @nodoc
class __$ResumeAnalysisCopyWithImpl<$Res>
    implements _$ResumeAnalysisCopyWith<$Res> {
  __$ResumeAnalysisCopyWithImpl(this._self, this._then);

  final _ResumeAnalysis _self;
  final $Res Function(_ResumeAnalysis) _then;

/// Create a copy of ResumeAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? jobRole = null,Object? matchScore = null,Object? atsScore = null,Object? keywordCoverage = null,Object? detectedSkills = null,Object? missingSkills = null,Object? sectionScores = null,Object? atsChecks = null,Object? strengths = null,Object? improvementPriorities = null,Object? rewriteSuggestions = null,Object? summary = null,Object? recommendedResources = null,}) {
  return _then(_ResumeAnalysis(
jobRole: null == jobRole ? _self.jobRole : jobRole // ignore: cast_nullable_to_non_nullable
as String,matchScore: null == matchScore ? _self.matchScore : matchScore // ignore: cast_nullable_to_non_nullable
as double,atsScore: null == atsScore ? _self.atsScore : atsScore // ignore: cast_nullable_to_non_nullable
as double,keywordCoverage: null == keywordCoverage ? _self.keywordCoverage : keywordCoverage // ignore: cast_nullable_to_non_nullable
as double,detectedSkills: null == detectedSkills ? _self._detectedSkills : detectedSkills // ignore: cast_nullable_to_non_nullable
as List<String>,missingSkills: null == missingSkills ? _self._missingSkills : missingSkills // ignore: cast_nullable_to_non_nullable
as List<String>,sectionScores: null == sectionScores ? _self._sectionScores : sectionScores // ignore: cast_nullable_to_non_nullable
as List<AtsSectionScore>,atsChecks: null == atsChecks ? _self._atsChecks : atsChecks // ignore: cast_nullable_to_non_nullable
as List<AtsCheck>,strengths: null == strengths ? _self._strengths : strengths // ignore: cast_nullable_to_non_nullable
as List<String>,improvementPriorities: null == improvementPriorities ? _self._improvementPriorities : improvementPriorities // ignore: cast_nullable_to_non_nullable
as List<String>,rewriteSuggestions: null == rewriteSuggestions ? _self._rewriteSuggestions : rewriteSuggestions // ignore: cast_nullable_to_non_nullable
as List<String>,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,recommendedResources: null == recommendedResources ? _self._recommendedResources : recommendedResources // ignore: cast_nullable_to_non_nullable
as List<AnalysisResource>,
  ));
}


}


/// @nodoc
mixin _$AtsSectionScore {

 String get section;@JsonKey(fromJson: _toDouble) double get score; String? get details;
/// Create a copy of AtsSectionScore
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AtsSectionScoreCopyWith<AtsSectionScore> get copyWith => _$AtsSectionScoreCopyWithImpl<AtsSectionScore>(this as AtsSectionScore, _$identity);

  /// Serializes this AtsSectionScore to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AtsSectionScore&&(identical(other.section, section) || other.section == section)&&(identical(other.score, score) || other.score == score)&&(identical(other.details, details) || other.details == details));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,section,score,details);

@override
String toString() {
  return 'AtsSectionScore(section: $section, score: $score, details: $details)';
}


}

/// @nodoc
abstract mixin class $AtsSectionScoreCopyWith<$Res>  {
  factory $AtsSectionScoreCopyWith(AtsSectionScore value, $Res Function(AtsSectionScore) _then) = _$AtsSectionScoreCopyWithImpl;
@useResult
$Res call({
 String section,@JsonKey(fromJson: _toDouble) double score, String? details
});




}
/// @nodoc
class _$AtsSectionScoreCopyWithImpl<$Res>
    implements $AtsSectionScoreCopyWith<$Res> {
  _$AtsSectionScoreCopyWithImpl(this._self, this._then);

  final AtsSectionScore _self;
  final $Res Function(AtsSectionScore) _then;

/// Create a copy of AtsSectionScore
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? section = null,Object? score = null,Object? details = freezed,}) {
  return _then(_self.copyWith(
section: null == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,details: freezed == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AtsSectionScore].
extension AtsSectionScorePatterns on AtsSectionScore {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AtsSectionScore value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AtsSectionScore() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AtsSectionScore value)  $default,){
final _that = this;
switch (_that) {
case _AtsSectionScore():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AtsSectionScore value)?  $default,){
final _that = this;
switch (_that) {
case _AtsSectionScore() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String section, @JsonKey(fromJson: _toDouble)  double score,  String? details)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AtsSectionScore() when $default != null:
return $default(_that.section,_that.score,_that.details);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String section, @JsonKey(fromJson: _toDouble)  double score,  String? details)  $default,) {final _that = this;
switch (_that) {
case _AtsSectionScore():
return $default(_that.section,_that.score,_that.details);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String section, @JsonKey(fromJson: _toDouble)  double score,  String? details)?  $default,) {final _that = this;
switch (_that) {
case _AtsSectionScore() when $default != null:
return $default(_that.section,_that.score,_that.details);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AtsSectionScore implements AtsSectionScore {
  const _AtsSectionScore({required this.section, @JsonKey(fromJson: _toDouble) required this.score, this.details});
  factory _AtsSectionScore.fromJson(Map<String, dynamic> json) => _$AtsSectionScoreFromJson(json);

@override final  String section;
@override@JsonKey(fromJson: _toDouble) final  double score;
@override final  String? details;

/// Create a copy of AtsSectionScore
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AtsSectionScoreCopyWith<_AtsSectionScore> get copyWith => __$AtsSectionScoreCopyWithImpl<_AtsSectionScore>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AtsSectionScoreToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AtsSectionScore&&(identical(other.section, section) || other.section == section)&&(identical(other.score, score) || other.score == score)&&(identical(other.details, details) || other.details == details));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,section,score,details);

@override
String toString() {
  return 'AtsSectionScore(section: $section, score: $score, details: $details)';
}


}

/// @nodoc
abstract mixin class _$AtsSectionScoreCopyWith<$Res> implements $AtsSectionScoreCopyWith<$Res> {
  factory _$AtsSectionScoreCopyWith(_AtsSectionScore value, $Res Function(_AtsSectionScore) _then) = __$AtsSectionScoreCopyWithImpl;
@override @useResult
$Res call({
 String section,@JsonKey(fromJson: _toDouble) double score, String? details
});




}
/// @nodoc
class __$AtsSectionScoreCopyWithImpl<$Res>
    implements _$AtsSectionScoreCopyWith<$Res> {
  __$AtsSectionScoreCopyWithImpl(this._self, this._then);

  final _AtsSectionScore _self;
  final $Res Function(_AtsSectionScore) _then;

/// Create a copy of AtsSectionScore
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? section = null,Object? score = null,Object? details = freezed,}) {
  return _then(_AtsSectionScore(
section: null == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,details: freezed == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AtsCheck {

 String get category; String get status; String get detail; String? get impact; String? get fix;
/// Create a copy of AtsCheck
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AtsCheckCopyWith<AtsCheck> get copyWith => _$AtsCheckCopyWithImpl<AtsCheck>(this as AtsCheck, _$identity);

  /// Serializes this AtsCheck to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AtsCheck&&(identical(other.category, category) || other.category == category)&&(identical(other.status, status) || other.status == status)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.impact, impact) || other.impact == impact)&&(identical(other.fix, fix) || other.fix == fix));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,category,status,detail,impact,fix);

@override
String toString() {
  return 'AtsCheck(category: $category, status: $status, detail: $detail, impact: $impact, fix: $fix)';
}


}

/// @nodoc
abstract mixin class $AtsCheckCopyWith<$Res>  {
  factory $AtsCheckCopyWith(AtsCheck value, $Res Function(AtsCheck) _then) = _$AtsCheckCopyWithImpl;
@useResult
$Res call({
 String category, String status, String detail, String? impact, String? fix
});




}
/// @nodoc
class _$AtsCheckCopyWithImpl<$Res>
    implements $AtsCheckCopyWith<$Res> {
  _$AtsCheckCopyWithImpl(this._self, this._then);

  final AtsCheck _self;
  final $Res Function(AtsCheck) _then;

/// Create a copy of AtsCheck
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? category = null,Object? status = null,Object? detail = null,Object? impact = freezed,Object? fix = freezed,}) {
  return _then(_self.copyWith(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,impact: freezed == impact ? _self.impact : impact // ignore: cast_nullable_to_non_nullable
as String?,fix: freezed == fix ? _self.fix : fix // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AtsCheck].
extension AtsCheckPatterns on AtsCheck {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AtsCheck value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AtsCheck() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AtsCheck value)  $default,){
final _that = this;
switch (_that) {
case _AtsCheck():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AtsCheck value)?  $default,){
final _that = this;
switch (_that) {
case _AtsCheck() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String category,  String status,  String detail,  String? impact,  String? fix)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AtsCheck() when $default != null:
return $default(_that.category,_that.status,_that.detail,_that.impact,_that.fix);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String category,  String status,  String detail,  String? impact,  String? fix)  $default,) {final _that = this;
switch (_that) {
case _AtsCheck():
return $default(_that.category,_that.status,_that.detail,_that.impact,_that.fix);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String category,  String status,  String detail,  String? impact,  String? fix)?  $default,) {final _that = this;
switch (_that) {
case _AtsCheck() when $default != null:
return $default(_that.category,_that.status,_that.detail,_that.impact,_that.fix);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AtsCheck implements AtsCheck {
  const _AtsCheck({required this.category, required this.status, required this.detail, this.impact, this.fix});
  factory _AtsCheck.fromJson(Map<String, dynamic> json) => _$AtsCheckFromJson(json);

@override final  String category;
@override final  String status;
@override final  String detail;
@override final  String? impact;
@override final  String? fix;

/// Create a copy of AtsCheck
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AtsCheckCopyWith<_AtsCheck> get copyWith => __$AtsCheckCopyWithImpl<_AtsCheck>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AtsCheckToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AtsCheck&&(identical(other.category, category) || other.category == category)&&(identical(other.status, status) || other.status == status)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.impact, impact) || other.impact == impact)&&(identical(other.fix, fix) || other.fix == fix));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,category,status,detail,impact,fix);

@override
String toString() {
  return 'AtsCheck(category: $category, status: $status, detail: $detail, impact: $impact, fix: $fix)';
}


}

/// @nodoc
abstract mixin class _$AtsCheckCopyWith<$Res> implements $AtsCheckCopyWith<$Res> {
  factory _$AtsCheckCopyWith(_AtsCheck value, $Res Function(_AtsCheck) _then) = __$AtsCheckCopyWithImpl;
@override @useResult
$Res call({
 String category, String status, String detail, String? impact, String? fix
});




}
/// @nodoc
class __$AtsCheckCopyWithImpl<$Res>
    implements _$AtsCheckCopyWith<$Res> {
  __$AtsCheckCopyWithImpl(this._self, this._then);

  final _AtsCheck _self;
  final $Res Function(_AtsCheck) _then;

/// Create a copy of AtsCheck
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? category = null,Object? status = null,Object? detail = null,Object? impact = freezed,Object? fix = freezed,}) {
  return _then(_AtsCheck(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,impact: freezed == impact ? _self.impact : impact // ignore: cast_nullable_to_non_nullable
as String?,fix: freezed == fix ? _self.fix : fix // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AnalysisResource {

 String get title; String get url; String? get description; String? get platform;
/// Create a copy of AnalysisResource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnalysisResourceCopyWith<AnalysisResource> get copyWith => _$AnalysisResourceCopyWithImpl<AnalysisResource>(this as AnalysisResource, _$identity);

  /// Serializes this AnalysisResource to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalysisResource&&(identical(other.title, title) || other.title == title)&&(identical(other.url, url) || other.url == url)&&(identical(other.description, description) || other.description == description)&&(identical(other.platform, platform) || other.platform == platform));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,url,description,platform);

@override
String toString() {
  return 'AnalysisResource(title: $title, url: $url, description: $description, platform: $platform)';
}


}

/// @nodoc
abstract mixin class $AnalysisResourceCopyWith<$Res>  {
  factory $AnalysisResourceCopyWith(AnalysisResource value, $Res Function(AnalysisResource) _then) = _$AnalysisResourceCopyWithImpl;
@useResult
$Res call({
 String title, String url, String? description, String? platform
});




}
/// @nodoc
class _$AnalysisResourceCopyWithImpl<$Res>
    implements $AnalysisResourceCopyWith<$Res> {
  _$AnalysisResourceCopyWithImpl(this._self, this._then);

  final AnalysisResource _self;
  final $Res Function(AnalysisResource) _then;

/// Create a copy of AnalysisResource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? url = null,Object? description = freezed,Object? platform = freezed,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,platform: freezed == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AnalysisResource].
extension AnalysisResourcePatterns on AnalysisResource {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnalysisResource value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnalysisResource() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnalysisResource value)  $default,){
final _that = this;
switch (_that) {
case _AnalysisResource():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnalysisResource value)?  $default,){
final _that = this;
switch (_that) {
case _AnalysisResource() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String url,  String? description,  String? platform)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnalysisResource() when $default != null:
return $default(_that.title,_that.url,_that.description,_that.platform);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String url,  String? description,  String? platform)  $default,) {final _that = this;
switch (_that) {
case _AnalysisResource():
return $default(_that.title,_that.url,_that.description,_that.platform);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String url,  String? description,  String? platform)?  $default,) {final _that = this;
switch (_that) {
case _AnalysisResource() when $default != null:
return $default(_that.title,_that.url,_that.description,_that.platform);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnalysisResource implements AnalysisResource {
  const _AnalysisResource({required this.title, required this.url, this.description, this.platform});
  factory _AnalysisResource.fromJson(Map<String, dynamic> json) => _$AnalysisResourceFromJson(json);

@override final  String title;
@override final  String url;
@override final  String? description;
@override final  String? platform;

/// Create a copy of AnalysisResource
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnalysisResourceCopyWith<_AnalysisResource> get copyWith => __$AnalysisResourceCopyWithImpl<_AnalysisResource>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnalysisResourceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnalysisResource&&(identical(other.title, title) || other.title == title)&&(identical(other.url, url) || other.url == url)&&(identical(other.description, description) || other.description == description)&&(identical(other.platform, platform) || other.platform == platform));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,url,description,platform);

@override
String toString() {
  return 'AnalysisResource(title: $title, url: $url, description: $description, platform: $platform)';
}


}

/// @nodoc
abstract mixin class _$AnalysisResourceCopyWith<$Res> implements $AnalysisResourceCopyWith<$Res> {
  factory _$AnalysisResourceCopyWith(_AnalysisResource value, $Res Function(_AnalysisResource) _then) = __$AnalysisResourceCopyWithImpl;
@override @useResult
$Res call({
 String title, String url, String? description, String? platform
});




}
/// @nodoc
class __$AnalysisResourceCopyWithImpl<$Res>
    implements _$AnalysisResourceCopyWith<$Res> {
  __$AnalysisResourceCopyWithImpl(this._self, this._then);

  final _AnalysisResource _self;
  final $Res Function(_AnalysisResource) _then;

/// Create a copy of AnalysisResource
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? url = null,Object? description = freezed,Object? platform = freezed,}) {
  return _then(_AnalysisResource(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,platform: freezed == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ResumeUploadRequest {

 String get jobRole; String get resumeFilePath; String get fileType;
/// Create a copy of ResumeUploadRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResumeUploadRequestCopyWith<ResumeUploadRequest> get copyWith => _$ResumeUploadRequestCopyWithImpl<ResumeUploadRequest>(this as ResumeUploadRequest, _$identity);

  /// Serializes this ResumeUploadRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResumeUploadRequest&&(identical(other.jobRole, jobRole) || other.jobRole == jobRole)&&(identical(other.resumeFilePath, resumeFilePath) || other.resumeFilePath == resumeFilePath)&&(identical(other.fileType, fileType) || other.fileType == fileType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,jobRole,resumeFilePath,fileType);

@override
String toString() {
  return 'ResumeUploadRequest(jobRole: $jobRole, resumeFilePath: $resumeFilePath, fileType: $fileType)';
}


}

/// @nodoc
abstract mixin class $ResumeUploadRequestCopyWith<$Res>  {
  factory $ResumeUploadRequestCopyWith(ResumeUploadRequest value, $Res Function(ResumeUploadRequest) _then) = _$ResumeUploadRequestCopyWithImpl;
@useResult
$Res call({
 String jobRole, String resumeFilePath, String fileType
});




}
/// @nodoc
class _$ResumeUploadRequestCopyWithImpl<$Res>
    implements $ResumeUploadRequestCopyWith<$Res> {
  _$ResumeUploadRequestCopyWithImpl(this._self, this._then);

  final ResumeUploadRequest _self;
  final $Res Function(ResumeUploadRequest) _then;

/// Create a copy of ResumeUploadRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? jobRole = null,Object? resumeFilePath = null,Object? fileType = null,}) {
  return _then(_self.copyWith(
jobRole: null == jobRole ? _self.jobRole : jobRole // ignore: cast_nullable_to_non_nullable
as String,resumeFilePath: null == resumeFilePath ? _self.resumeFilePath : resumeFilePath // ignore: cast_nullable_to_non_nullable
as String,fileType: null == fileType ? _self.fileType : fileType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ResumeUploadRequest].
extension ResumeUploadRequestPatterns on ResumeUploadRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResumeUploadRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResumeUploadRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResumeUploadRequest value)  $default,){
final _that = this;
switch (_that) {
case _ResumeUploadRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResumeUploadRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ResumeUploadRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String jobRole,  String resumeFilePath,  String fileType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResumeUploadRequest() when $default != null:
return $default(_that.jobRole,_that.resumeFilePath,_that.fileType);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String jobRole,  String resumeFilePath,  String fileType)  $default,) {final _that = this;
switch (_that) {
case _ResumeUploadRequest():
return $default(_that.jobRole,_that.resumeFilePath,_that.fileType);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String jobRole,  String resumeFilePath,  String fileType)?  $default,) {final _that = this;
switch (_that) {
case _ResumeUploadRequest() when $default != null:
return $default(_that.jobRole,_that.resumeFilePath,_that.fileType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ResumeUploadRequest implements ResumeUploadRequest {
  const _ResumeUploadRequest({required this.jobRole, required this.resumeFilePath, required this.fileType});
  factory _ResumeUploadRequest.fromJson(Map<String, dynamic> json) => _$ResumeUploadRequestFromJson(json);

@override final  String jobRole;
@override final  String resumeFilePath;
@override final  String fileType;

/// Create a copy of ResumeUploadRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResumeUploadRequestCopyWith<_ResumeUploadRequest> get copyWith => __$ResumeUploadRequestCopyWithImpl<_ResumeUploadRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResumeUploadRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResumeUploadRequest&&(identical(other.jobRole, jobRole) || other.jobRole == jobRole)&&(identical(other.resumeFilePath, resumeFilePath) || other.resumeFilePath == resumeFilePath)&&(identical(other.fileType, fileType) || other.fileType == fileType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,jobRole,resumeFilePath,fileType);

@override
String toString() {
  return 'ResumeUploadRequest(jobRole: $jobRole, resumeFilePath: $resumeFilePath, fileType: $fileType)';
}


}

/// @nodoc
abstract mixin class _$ResumeUploadRequestCopyWith<$Res> implements $ResumeUploadRequestCopyWith<$Res> {
  factory _$ResumeUploadRequestCopyWith(_ResumeUploadRequest value, $Res Function(_ResumeUploadRequest) _then) = __$ResumeUploadRequestCopyWithImpl;
@override @useResult
$Res call({
 String jobRole, String resumeFilePath, String fileType
});




}
/// @nodoc
class __$ResumeUploadRequestCopyWithImpl<$Res>
    implements _$ResumeUploadRequestCopyWith<$Res> {
  __$ResumeUploadRequestCopyWithImpl(this._self, this._then);

  final _ResumeUploadRequest _self;
  final $Res Function(_ResumeUploadRequest) _then;

/// Create a copy of ResumeUploadRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? jobRole = null,Object? resumeFilePath = null,Object? fileType = null,}) {
  return _then(_ResumeUploadRequest(
jobRole: null == jobRole ? _self.jobRole : jobRole // ignore: cast_nullable_to_non_nullable
as String,resumeFilePath: null == resumeFilePath ? _self.resumeFilePath : resumeFilePath // ignore: cast_nullable_to_non_nullable
as String,fileType: null == fileType ? _self.fileType : fileType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$JobRoleSkills {

 String get role; List<String> get skills;
/// Create a copy of JobRoleSkills
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobRoleSkillsCopyWith<JobRoleSkills> get copyWith => _$JobRoleSkillsCopyWithImpl<JobRoleSkills>(this as JobRoleSkills, _$identity);

  /// Serializes this JobRoleSkills to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobRoleSkills&&(identical(other.role, role) || other.role == role)&&const DeepCollectionEquality().equals(other.skills, skills));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,role,const DeepCollectionEquality().hash(skills));

@override
String toString() {
  return 'JobRoleSkills(role: $role, skills: $skills)';
}


}

/// @nodoc
abstract mixin class $JobRoleSkillsCopyWith<$Res>  {
  factory $JobRoleSkillsCopyWith(JobRoleSkills value, $Res Function(JobRoleSkills) _then) = _$JobRoleSkillsCopyWithImpl;
@useResult
$Res call({
 String role, List<String> skills
});




}
/// @nodoc
class _$JobRoleSkillsCopyWithImpl<$Res>
    implements $JobRoleSkillsCopyWith<$Res> {
  _$JobRoleSkillsCopyWithImpl(this._self, this._then);

  final JobRoleSkills _self;
  final $Res Function(JobRoleSkills) _then;

/// Create a copy of JobRoleSkills
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? role = null,Object? skills = null,}) {
  return _then(_self.copyWith(
role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,skills: null == skills ? _self.skills : skills // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [JobRoleSkills].
extension JobRoleSkillsPatterns on JobRoleSkills {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JobRoleSkills value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JobRoleSkills() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JobRoleSkills value)  $default,){
final _that = this;
switch (_that) {
case _JobRoleSkills():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JobRoleSkills value)?  $default,){
final _that = this;
switch (_that) {
case _JobRoleSkills() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String role,  List<String> skills)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JobRoleSkills() when $default != null:
return $default(_that.role,_that.skills);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String role,  List<String> skills)  $default,) {final _that = this;
switch (_that) {
case _JobRoleSkills():
return $default(_that.role,_that.skills);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String role,  List<String> skills)?  $default,) {final _that = this;
switch (_that) {
case _JobRoleSkills() when $default != null:
return $default(_that.role,_that.skills);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JobRoleSkills implements JobRoleSkills {
  const _JobRoleSkills({required this.role, final  List<String> skills = const []}): _skills = skills;
  factory _JobRoleSkills.fromJson(Map<String, dynamic> json) => _$JobRoleSkillsFromJson(json);

@override final  String role;
 final  List<String> _skills;
@override@JsonKey() List<String> get skills {
  if (_skills is EqualUnmodifiableListView) return _skills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_skills);
}


/// Create a copy of JobRoleSkills
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JobRoleSkillsCopyWith<_JobRoleSkills> get copyWith => __$JobRoleSkillsCopyWithImpl<_JobRoleSkills>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JobRoleSkillsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JobRoleSkills&&(identical(other.role, role) || other.role == role)&&const DeepCollectionEquality().equals(other._skills, _skills));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,role,const DeepCollectionEquality().hash(_skills));

@override
String toString() {
  return 'JobRoleSkills(role: $role, skills: $skills)';
}


}

/// @nodoc
abstract mixin class _$JobRoleSkillsCopyWith<$Res> implements $JobRoleSkillsCopyWith<$Res> {
  factory _$JobRoleSkillsCopyWith(_JobRoleSkills value, $Res Function(_JobRoleSkills) _then) = __$JobRoleSkillsCopyWithImpl;
@override @useResult
$Res call({
 String role, List<String> skills
});




}
/// @nodoc
class __$JobRoleSkillsCopyWithImpl<$Res>
    implements _$JobRoleSkillsCopyWith<$Res> {
  __$JobRoleSkillsCopyWithImpl(this._self, this._then);

  final _JobRoleSkills _self;
  final $Res Function(_JobRoleSkills) _then;

/// Create a copy of JobRoleSkills
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? role = null,Object? skills = null,}) {
  return _then(_JobRoleSkills(
role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,skills: null == skills ? _self._skills : skills // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
