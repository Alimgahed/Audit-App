// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audit_program_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuditProgramModel {

 String get id; String get engagementId; String get title; String get area; String get objective; String get status;
/// Create a copy of AuditProgramModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuditProgramModelCopyWith<AuditProgramModel> get copyWith => _$AuditProgramModelCopyWithImpl<AuditProgramModel>(this as AuditProgramModel, _$identity);

  /// Serializes this AuditProgramModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuditProgramModel&&(identical(other.id, id) || other.id == id)&&(identical(other.engagementId, engagementId) || other.engagementId == engagementId)&&(identical(other.title, title) || other.title == title)&&(identical(other.area, area) || other.area == area)&&(identical(other.objective, objective) || other.objective == objective)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,engagementId,title,area,objective,status);

@override
String toString() {
  return 'AuditProgramModel(id: $id, engagementId: $engagementId, title: $title, area: $area, objective: $objective, status: $status)';
}


}

/// @nodoc
abstract mixin class $AuditProgramModelCopyWith<$Res>  {
  factory $AuditProgramModelCopyWith(AuditProgramModel value, $Res Function(AuditProgramModel) _then) = _$AuditProgramModelCopyWithImpl;
@useResult
$Res call({
 String id, String engagementId, String title, String area, String objective, String status
});




}
/// @nodoc
class _$AuditProgramModelCopyWithImpl<$Res>
    implements $AuditProgramModelCopyWith<$Res> {
  _$AuditProgramModelCopyWithImpl(this._self, this._then);

  final AuditProgramModel _self;
  final $Res Function(AuditProgramModel) _then;

/// Create a copy of AuditProgramModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? engagementId = null,Object? title = null,Object? area = null,Object? objective = null,Object? status = null,}) {
  return _then(AuditProgramModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,engagementId: null == engagementId ? _self.engagementId : engagementId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,area: null == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as String,objective: null == objective ? _self.objective : objective // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AuditProgramModel].
extension AuditProgramModelPatterns on AuditProgramModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuditProgramModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuditProgramModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuditProgramModel value)  $default,){
final _that = this;
switch (_that) {
case _AuditProgramModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuditProgramModel value)?  $default,){
final _that = this;
switch (_that) {
case _AuditProgramModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String engagementId,  String title,  String area,  String objective,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuditProgramModel() when $default != null:
return $default(_that.id,_that.engagementId,_that.title,_that.area,_that.objective,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String engagementId,  String title,  String area,  String objective,  String status)  $default,) {final _that = this;
switch (_that) {
case _AuditProgramModel():
return $default(_that.id,_that.engagementId,_that.title,_that.area,_that.objective,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String engagementId,  String title,  String area,  String objective,  String status)?  $default,) {final _that = this;
switch (_that) {
case _AuditProgramModel() when $default != null:
return $default(_that.id,_that.engagementId,_that.title,_that.area,_that.objective,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuditProgramModel extends AuditProgramModel {
  const _AuditProgramModel({required this.id, required this.engagementId, required this.title, required this.area, required this.objective, required this.status}): super._();
  factory _AuditProgramModel.fromJson(Map<String, dynamic> json) => _$AuditProgramModelFromJson(json);

@override final  String id;
@override final  String engagementId;
@override final  String title;
@override final  String area;
@override final  String objective;
@override final  String status;

/// Create a copy of AuditProgramModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuditProgramModelCopyWith<_AuditProgramModel> get copyWith => __$AuditProgramModelCopyWithImpl<_AuditProgramModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuditProgramModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuditProgramModel&&(identical(other.id, id) || other.id == id)&&(identical(other.engagementId, engagementId) || other.engagementId == engagementId)&&(identical(other.title, title) || other.title == title)&&(identical(other.area, area) || other.area == area)&&(identical(other.objective, objective) || other.objective == objective)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,engagementId,title,area,objective,status);

@override
String toString() {
  return 'AuditProgramModel(id: $id, engagementId: $engagementId, title: $title, area: $area, objective: $objective, status: $status)';
}


}

/// @nodoc
abstract mixin class _$AuditProgramModelCopyWith<$Res> implements $AuditProgramModelCopyWith<$Res> {
  factory _$AuditProgramModelCopyWith(_AuditProgramModel value, $Res Function(_AuditProgramModel) _then) = __$AuditProgramModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String engagementId, String title, String area, String objective, String status
});




}
/// @nodoc
class __$AuditProgramModelCopyWithImpl<$Res>
    implements _$AuditProgramModelCopyWith<$Res> {
  __$AuditProgramModelCopyWithImpl(this._self, this._then);

  final _AuditProgramModel _self;
  final $Res Function(_AuditProgramModel) _then;

/// Create a copy of AuditProgramModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? engagementId = null,Object? title = null,Object? area = null,Object? objective = null,Object? status = null,}) {
  return _then(_AuditProgramModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,engagementId: null == engagementId ? _self.engagementId : engagementId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,area: null == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as String,objective: null == objective ? _self.objective : objective // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
