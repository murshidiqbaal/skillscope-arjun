// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'skill_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SkillModel {

 String get id; String get name; String get description; String get category;@JsonKey(name: 'demand_score') int get demandScore;@JsonKey(name: 'growth_rate') int get growthRate; bool get isTrending; String get iconUrl; List<AnalysisResource>? get resources;
/// Create a copy of SkillModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SkillModelCopyWith<SkillModel> get copyWith => _$SkillModelCopyWithImpl<SkillModel>(this as SkillModel, _$identity);

  /// Serializes this SkillModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SkillModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.category, category) || other.category == category)&&(identical(other.demandScore, demandScore) || other.demandScore == demandScore)&&(identical(other.growthRate, growthRate) || other.growthRate == growthRate)&&(identical(other.isTrending, isTrending) || other.isTrending == isTrending)&&(identical(other.iconUrl, iconUrl) || other.iconUrl == iconUrl)&&const DeepCollectionEquality().equals(other.resources, resources));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,category,demandScore,growthRate,isTrending,iconUrl,const DeepCollectionEquality().hash(resources));

@override
String toString() {
  return 'SkillModel(id: $id, name: $name, description: $description, category: $category, demandScore: $demandScore, growthRate: $growthRate, isTrending: $isTrending, iconUrl: $iconUrl, resources: $resources)';
}


}

/// @nodoc
abstract mixin class $SkillModelCopyWith<$Res>  {
  factory $SkillModelCopyWith(SkillModel value, $Res Function(SkillModel) _then) = _$SkillModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, String category,@JsonKey(name: 'demand_score') int demandScore,@JsonKey(name: 'growth_rate') int growthRate, bool isTrending, String iconUrl, List<AnalysisResource>? resources
});




}
/// @nodoc
class _$SkillModelCopyWithImpl<$Res>
    implements $SkillModelCopyWith<$Res> {
  _$SkillModelCopyWithImpl(this._self, this._then);

  final SkillModel _self;
  final $Res Function(SkillModel) _then;

/// Create a copy of SkillModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? category = null,Object? demandScore = null,Object? growthRate = null,Object? isTrending = null,Object? iconUrl = null,Object? resources = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,demandScore: null == demandScore ? _self.demandScore : demandScore // ignore: cast_nullable_to_non_nullable
as int,growthRate: null == growthRate ? _self.growthRate : growthRate // ignore: cast_nullable_to_non_nullable
as int,isTrending: null == isTrending ? _self.isTrending : isTrending // ignore: cast_nullable_to_non_nullable
as bool,iconUrl: null == iconUrl ? _self.iconUrl : iconUrl // ignore: cast_nullable_to_non_nullable
as String,resources: freezed == resources ? _self.resources : resources // ignore: cast_nullable_to_non_nullable
as List<AnalysisResource>?,
  ));
}

}


/// Adds pattern-matching-related methods to [SkillModel].
extension SkillModelPatterns on SkillModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SkillModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SkillModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SkillModel value)  $default,){
final _that = this;
switch (_that) {
case _SkillModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SkillModel value)?  $default,){
final _that = this;
switch (_that) {
case _SkillModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String category, @JsonKey(name: 'demand_score')  int demandScore, @JsonKey(name: 'growth_rate')  int growthRate,  bool isTrending,  String iconUrl,  List<AnalysisResource>? resources)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SkillModel() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.category,_that.demandScore,_that.growthRate,_that.isTrending,_that.iconUrl,_that.resources);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String category, @JsonKey(name: 'demand_score')  int demandScore, @JsonKey(name: 'growth_rate')  int growthRate,  bool isTrending,  String iconUrl,  List<AnalysisResource>? resources)  $default,) {final _that = this;
switch (_that) {
case _SkillModel():
return $default(_that.id,_that.name,_that.description,_that.category,_that.demandScore,_that.growthRate,_that.isTrending,_that.iconUrl,_that.resources);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  String category, @JsonKey(name: 'demand_score')  int demandScore, @JsonKey(name: 'growth_rate')  int growthRate,  bool isTrending,  String iconUrl,  List<AnalysisResource>? resources)?  $default,) {final _that = this;
switch (_that) {
case _SkillModel() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.category,_that.demandScore,_that.growthRate,_that.isTrending,_that.iconUrl,_that.resources);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SkillModel extends SkillModel {
  const _SkillModel({required this.id, required this.name, required this.description, required this.category, @JsonKey(name: 'demand_score') required this.demandScore, @JsonKey(name: 'growth_rate') required this.growthRate, this.isTrending = false, this.iconUrl = '', final  List<AnalysisResource>? resources}): _resources = resources,super._();
  factory _SkillModel.fromJson(Map<String, dynamic> json) => _$SkillModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override final  String category;
@override@JsonKey(name: 'demand_score') final  int demandScore;
@override@JsonKey(name: 'growth_rate') final  int growthRate;
@override@JsonKey() final  bool isTrending;
@override@JsonKey() final  String iconUrl;
 final  List<AnalysisResource>? _resources;
@override List<AnalysisResource>? get resources {
  final value = _resources;
  if (value == null) return null;
  if (_resources is EqualUnmodifiableListView) return _resources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of SkillModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SkillModelCopyWith<_SkillModel> get copyWith => __$SkillModelCopyWithImpl<_SkillModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SkillModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkillModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.category, category) || other.category == category)&&(identical(other.demandScore, demandScore) || other.demandScore == demandScore)&&(identical(other.growthRate, growthRate) || other.growthRate == growthRate)&&(identical(other.isTrending, isTrending) || other.isTrending == isTrending)&&(identical(other.iconUrl, iconUrl) || other.iconUrl == iconUrl)&&const DeepCollectionEquality().equals(other._resources, _resources));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,category,demandScore,growthRate,isTrending,iconUrl,const DeepCollectionEquality().hash(_resources));

@override
String toString() {
  return 'SkillModel(id: $id, name: $name, description: $description, category: $category, demandScore: $demandScore, growthRate: $growthRate, isTrending: $isTrending, iconUrl: $iconUrl, resources: $resources)';
}


}

/// @nodoc
abstract mixin class _$SkillModelCopyWith<$Res> implements $SkillModelCopyWith<$Res> {
  factory _$SkillModelCopyWith(_SkillModel value, $Res Function(_SkillModel) _then) = __$SkillModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, String category,@JsonKey(name: 'demand_score') int demandScore,@JsonKey(name: 'growth_rate') int growthRate, bool isTrending, String iconUrl, List<AnalysisResource>? resources
});




}
/// @nodoc
class __$SkillModelCopyWithImpl<$Res>
    implements _$SkillModelCopyWith<$Res> {
  __$SkillModelCopyWithImpl(this._self, this._then);

  final _SkillModel _self;
  final $Res Function(_SkillModel) _then;

/// Create a copy of SkillModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? category = null,Object? demandScore = null,Object? growthRate = null,Object? isTrending = null,Object? iconUrl = null,Object? resources = freezed,}) {
  return _then(_SkillModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,demandScore: null == demandScore ? _self.demandScore : demandScore // ignore: cast_nullable_to_non_nullable
as int,growthRate: null == growthRate ? _self.growthRate : growthRate // ignore: cast_nullable_to_non_nullable
as int,isTrending: null == isTrending ? _self.isTrending : isTrending // ignore: cast_nullable_to_non_nullable
as bool,iconUrl: null == iconUrl ? _self.iconUrl : iconUrl // ignore: cast_nullable_to_non_nullable
as String,resources: freezed == resources ? _self._resources : resources // ignore: cast_nullable_to_non_nullable
as List<AnalysisResource>?,
  ));
}


}

// dart format on
