// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'risk_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RiskModel {

 String get id; String get engagementId; String get title; String get description; String get category; String get likelihood; String get impact; String get mitigationPlan; String get source; String? get referenceId; String get status; DateTime? get identifiedAt;
/// Create a copy of RiskModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RiskModelCopyWith<RiskModel> get copyWith => _$RiskModelCopyWithImpl<RiskModel>(this as RiskModel, _$identity);

  /// Serializes this RiskModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RiskModel&&(identical(other.id, id) || other.id == id)&&(identical(other.engagementId, engagementId) || other.engagementId == engagementId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.category, category) || other.category == category)&&(identical(other.likelihood, likelihood) || other.likelihood == likelihood)&&(identical(other.impact, impact) || other.impact == impact)&&(identical(other.mitigationPlan, mitigationPlan) || other.mitigationPlan == mitigationPlan)&&(identical(other.source, source) || other.source == source)&&(identical(other.referenceId, referenceId) || other.referenceId == referenceId)&&(identical(other.status, status) || other.status == status)&&(identical(other.identifiedAt, identifiedAt) || other.identifiedAt == identifiedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,engagementId,title,description,category,likelihood,impact,mitigationPlan,source,referenceId,status,identifiedAt);

@override
String toString() {
  return 'RiskModel(id: $id, engagementId: $engagementId, title: $title, description: $description, category: $category, likelihood: $likelihood, impact: $impact, mitigationPlan: $mitigationPlan, source: $source, referenceId: $referenceId, status: $status, identifiedAt: $identifiedAt)';
}


}

/// @nodoc
abstract mixin class $RiskModelCopyWith<$Res>  {
  factory $RiskModelCopyWith(RiskModel value, $Res Function(RiskModel) _then) = _$RiskModelCopyWithImpl;
@useResult
$Res call({
 String id, String engagementId, String title, String description, String category, String likelihood, String impact, String mitigationPlan, String source, String? referenceId, String status, DateTime? identifiedAt
});




}
/// @nodoc
class _$RiskModelCopyWithImpl<$Res>
    implements $RiskModelCopyWith<$Res> {
  _$RiskModelCopyWithImpl(this._self, this._then);

  final RiskModel _self;
  final $Res Function(RiskModel) _then;

/// Create a copy of RiskModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? engagementId = null,Object? title = null,Object? description = null,Object? category = null,Object? likelihood = null,Object? impact = null,Object? mitigationPlan = null,Object? source = null,Object? referenceId = freezed,Object? status = null,Object? identifiedAt = freezed,}) {
  return _then(RiskModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,engagementId: null == engagementId ? _self.engagementId : engagementId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,likelihood: null == likelihood ? _self.likelihood : likelihood // ignore: cast_nullable_to_non_nullable
as String,impact: null == impact ? _self.impact : impact // ignore: cast_nullable_to_non_nullable
as String,mitigationPlan: null == mitigationPlan ? _self.mitigationPlan : mitigationPlan // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,referenceId: freezed == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,identifiedAt: freezed == identifiedAt ? _self.identifiedAt : identifiedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [RiskModel].
extension RiskModelPatterns on RiskModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RiskModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RiskModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RiskModel value)  $default,){
final _that = this;
switch (_that) {
case _RiskModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RiskModel value)?  $default,){
final _that = this;
switch (_that) {
case _RiskModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String engagementId,  String title,  String description,  String category,  String likelihood,  String impact,  String mitigationPlan,  String source,  String? referenceId,  String status,  DateTime? identifiedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RiskModel() when $default != null:
return $default(_that.id,_that.engagementId,_that.title,_that.description,_that.category,_that.likelihood,_that.impact,_that.mitigationPlan,_that.source,_that.referenceId,_that.status,_that.identifiedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String engagementId,  String title,  String description,  String category,  String likelihood,  String impact,  String mitigationPlan,  String source,  String? referenceId,  String status,  DateTime? identifiedAt)  $default,) {final _that = this;
switch (_that) {
case _RiskModel():
return $default(_that.id,_that.engagementId,_that.title,_that.description,_that.category,_that.likelihood,_that.impact,_that.mitigationPlan,_that.source,_that.referenceId,_that.status,_that.identifiedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String engagementId,  String title,  String description,  String category,  String likelihood,  String impact,  String mitigationPlan,  String source,  String? referenceId,  String status,  DateTime? identifiedAt)?  $default,) {final _that = this;
switch (_that) {
case _RiskModel() when $default != null:
return $default(_that.id,_that.engagementId,_that.title,_that.description,_that.category,_that.likelihood,_that.impact,_that.mitigationPlan,_that.source,_that.referenceId,_that.status,_that.identifiedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RiskModel extends RiskModel {
  const _RiskModel({required this.id, required this.engagementId, required this.title, required this.description, required this.category, required this.likelihood, required this.impact, required this.mitigationPlan, this.source = 'manual', this.referenceId, this.status = 'Open', this.identifiedAt}): super._();
  factory _RiskModel.fromJson(Map<String, dynamic> json) => _$RiskModelFromJson(json);

@override final  String id;
@override final  String engagementId;
@override final  String title;
@override final  String description;
@override final  String category;
@override final  String likelihood;
@override final  String impact;
@override final  String mitigationPlan;
@override@JsonKey() final  String source;
@override final  String? referenceId;
@override@JsonKey() final  String status;
@override final  DateTime? identifiedAt;

/// Create a copy of RiskModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RiskModelCopyWith<_RiskModel> get copyWith => __$RiskModelCopyWithImpl<_RiskModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RiskModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RiskModel&&(identical(other.id, id) || other.id == id)&&(identical(other.engagementId, engagementId) || other.engagementId == engagementId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.category, category) || other.category == category)&&(identical(other.likelihood, likelihood) || other.likelihood == likelihood)&&(identical(other.impact, impact) || other.impact == impact)&&(identical(other.mitigationPlan, mitigationPlan) || other.mitigationPlan == mitigationPlan)&&(identical(other.source, source) || other.source == source)&&(identical(other.referenceId, referenceId) || other.referenceId == referenceId)&&(identical(other.status, status) || other.status == status)&&(identical(other.identifiedAt, identifiedAt) || other.identifiedAt == identifiedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,engagementId,title,description,category,likelihood,impact,mitigationPlan,source,referenceId,status,identifiedAt);

@override
String toString() {
  return 'RiskModel(id: $id, engagementId: $engagementId, title: $title, description: $description, category: $category, likelihood: $likelihood, impact: $impact, mitigationPlan: $mitigationPlan, source: $source, referenceId: $referenceId, status: $status, identifiedAt: $identifiedAt)';
}


}

/// @nodoc
abstract mixin class _$RiskModelCopyWith<$Res> implements $RiskModelCopyWith<$Res> {
  factory _$RiskModelCopyWith(_RiskModel value, $Res Function(_RiskModel) _then) = __$RiskModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String engagementId, String title, String description, String category, String likelihood, String impact, String mitigationPlan, String source, String? referenceId, String status, DateTime? identifiedAt
});




}
/// @nodoc
class __$RiskModelCopyWithImpl<$Res>
    implements _$RiskModelCopyWith<$Res> {
  __$RiskModelCopyWithImpl(this._self, this._then);

  final _RiskModel _self;
  final $Res Function(_RiskModel) _then;

/// Create a copy of RiskModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? engagementId = null,Object? title = null,Object? description = null,Object? category = null,Object? likelihood = null,Object? impact = null,Object? mitigationPlan = null,Object? source = null,Object? referenceId = freezed,Object? status = null,Object? identifiedAt = freezed,}) {
  return _then(_RiskModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,engagementId: null == engagementId ? _self.engagementId : engagementId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,likelihood: null == likelihood ? _self.likelihood : likelihood // ignore: cast_nullable_to_non_nullable
as String,impact: null == impact ? _self.impact : impact // ignore: cast_nullable_to_non_nullable
as String,mitigationPlan: null == mitigationPlan ? _self.mitigationPlan : mitigationPlan // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,referenceId: freezed == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,identifiedAt: freezed == identifiedAt ? _self.identifiedAt : identifiedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
