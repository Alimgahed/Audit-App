// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'finding_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FindingModel {

 String get id; String get engagementId; String get workingPaperId; String get title; String get description; String get severity; String get status;
/// Create a copy of FindingModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FindingModelCopyWith<FindingModel> get copyWith => _$FindingModelCopyWithImpl<FindingModel>(this as FindingModel, _$identity);

  /// Serializes this FindingModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FindingModel&&(identical(other.id, id) || other.id == id)&&(identical(other.engagementId, engagementId) || other.engagementId == engagementId)&&(identical(other.workingPaperId, workingPaperId) || other.workingPaperId == workingPaperId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,engagementId,workingPaperId,title,description,severity,status);

@override
String toString() {
  return 'FindingModel(id: $id, engagementId: $engagementId, workingPaperId: $workingPaperId, title: $title, description: $description, severity: $severity, status: $status)';
}


}

/// @nodoc
abstract mixin class $FindingModelCopyWith<$Res>  {
  factory $FindingModelCopyWith(FindingModel value, $Res Function(FindingModel) _then) = _$FindingModelCopyWithImpl;
@useResult
$Res call({
 String id, String engagementId, String workingPaperId, String title, String description, String severity, String status
});




}
/// @nodoc
class _$FindingModelCopyWithImpl<$Res>
    implements $FindingModelCopyWith<$Res> {
  _$FindingModelCopyWithImpl(this._self, this._then);

  final FindingModel _self;
  final $Res Function(FindingModel) _then;

/// Create a copy of FindingModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? engagementId = null,Object? workingPaperId = null,Object? title = null,Object? description = null,Object? severity = null,Object? status = null,}) {
  return _then(FindingModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,engagementId: null == engagementId ? _self.engagementId : engagementId // ignore: cast_nullable_to_non_nullable
as String,workingPaperId: null == workingPaperId ? _self.workingPaperId : workingPaperId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FindingModel].
extension FindingModelPatterns on FindingModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FindingModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FindingModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FindingModel value)  $default,){
final _that = this;
switch (_that) {
case _FindingModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FindingModel value)?  $default,){
final _that = this;
switch (_that) {
case _FindingModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String engagementId,  String workingPaperId,  String title,  String description,  String severity,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FindingModel() when $default != null:
return $default(_that.id,_that.engagementId,_that.workingPaperId,_that.title,_that.description,_that.severity,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String engagementId,  String workingPaperId,  String title,  String description,  String severity,  String status)  $default,) {final _that = this;
switch (_that) {
case _FindingModel():
return $default(_that.id,_that.engagementId,_that.workingPaperId,_that.title,_that.description,_that.severity,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String engagementId,  String workingPaperId,  String title,  String description,  String severity,  String status)?  $default,) {final _that = this;
switch (_that) {
case _FindingModel() when $default != null:
return $default(_that.id,_that.engagementId,_that.workingPaperId,_that.title,_that.description,_that.severity,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FindingModel extends FindingModel {
  const _FindingModel({required this.id, required this.engagementId, required this.workingPaperId, required this.title, required this.description, required this.severity, required this.status}): super._();
  factory _FindingModel.fromJson(Map<String, dynamic> json) => _$FindingModelFromJson(json);

@override final  String id;
@override final  String engagementId;
@override final  String workingPaperId;
@override final  String title;
@override final  String description;
@override final  String severity;
@override final  String status;

/// Create a copy of FindingModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FindingModelCopyWith<_FindingModel> get copyWith => __$FindingModelCopyWithImpl<_FindingModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FindingModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FindingModel&&(identical(other.id, id) || other.id == id)&&(identical(other.engagementId, engagementId) || other.engagementId == engagementId)&&(identical(other.workingPaperId, workingPaperId) || other.workingPaperId == workingPaperId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,engagementId,workingPaperId,title,description,severity,status);

@override
String toString() {
  return 'FindingModel(id: $id, engagementId: $engagementId, workingPaperId: $workingPaperId, title: $title, description: $description, severity: $severity, status: $status)';
}


}

/// @nodoc
abstract mixin class _$FindingModelCopyWith<$Res> implements $FindingModelCopyWith<$Res> {
  factory _$FindingModelCopyWith(_FindingModel value, $Res Function(_FindingModel) _then) = __$FindingModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String engagementId, String workingPaperId, String title, String description, String severity, String status
});




}
/// @nodoc
class __$FindingModelCopyWithImpl<$Res>
    implements _$FindingModelCopyWith<$Res> {
  __$FindingModelCopyWithImpl(this._self, this._then);

  final _FindingModel _self;
  final $Res Function(_FindingModel) _then;

/// Create a copy of FindingModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? engagementId = null,Object? workingPaperId = null,Object? title = null,Object? description = null,Object? severity = null,Object? status = null,}) {
  return _then(_FindingModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,engagementId: null == engagementId ? _self.engagementId : engagementId // ignore: cast_nullable_to_non_nullable
as String,workingPaperId: null == workingPaperId ? _self.workingPaperId : workingPaperId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
