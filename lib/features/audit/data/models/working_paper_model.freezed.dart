// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'working_paper_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WorkingPaperModel {

 String get id; String get engagementId; String get procedureId; String get wpCode; String get title; String get status; String get preparerId; String? get reviewerId;
/// Create a copy of WorkingPaperModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkingPaperModelCopyWith<WorkingPaperModel> get copyWith => _$WorkingPaperModelCopyWithImpl<WorkingPaperModel>(this as WorkingPaperModel, _$identity);

  /// Serializes this WorkingPaperModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkingPaperModel&&(identical(other.id, id) || other.id == id)&&(identical(other.engagementId, engagementId) || other.engagementId == engagementId)&&(identical(other.procedureId, procedureId) || other.procedureId == procedureId)&&(identical(other.wpCode, wpCode) || other.wpCode == wpCode)&&(identical(other.title, title) || other.title == title)&&(identical(other.status, status) || other.status == status)&&(identical(other.preparerId, preparerId) || other.preparerId == preparerId)&&(identical(other.reviewerId, reviewerId) || other.reviewerId == reviewerId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,engagementId,procedureId,wpCode,title,status,preparerId,reviewerId);

@override
String toString() {
  return 'WorkingPaperModel(id: $id, engagementId: $engagementId, procedureId: $procedureId, wpCode: $wpCode, title: $title, status: $status, preparerId: $preparerId, reviewerId: $reviewerId)';
}


}

/// @nodoc
abstract mixin class $WorkingPaperModelCopyWith<$Res>  {
  factory $WorkingPaperModelCopyWith(WorkingPaperModel value, $Res Function(WorkingPaperModel) _then) = _$WorkingPaperModelCopyWithImpl;
@useResult
$Res call({
 String id, String engagementId, String procedureId, String wpCode, String title, String status, String preparerId, String? reviewerId
});




}
/// @nodoc
class _$WorkingPaperModelCopyWithImpl<$Res>
    implements $WorkingPaperModelCopyWith<$Res> {
  _$WorkingPaperModelCopyWithImpl(this._self, this._then);

  final WorkingPaperModel _self;
  final $Res Function(WorkingPaperModel) _then;

/// Create a copy of WorkingPaperModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? engagementId = null,Object? procedureId = null,Object? wpCode = null,Object? title = null,Object? status = null,Object? preparerId = null,Object? reviewerId = freezed,}) {
  return _then(WorkingPaperModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,engagementId: null == engagementId ? _self.engagementId : engagementId // ignore: cast_nullable_to_non_nullable
as String,procedureId: null == procedureId ? _self.procedureId : procedureId // ignore: cast_nullable_to_non_nullable
as String,wpCode: null == wpCode ? _self.wpCode : wpCode // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,preparerId: null == preparerId ? _self.preparerId : preparerId // ignore: cast_nullable_to_non_nullable
as String,reviewerId: freezed == reviewerId ? _self.reviewerId : reviewerId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkingPaperModel].
extension WorkingPaperModelPatterns on WorkingPaperModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkingPaperModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkingPaperModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkingPaperModel value)  $default,){
final _that = this;
switch (_that) {
case _WorkingPaperModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkingPaperModel value)?  $default,){
final _that = this;
switch (_that) {
case _WorkingPaperModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String engagementId,  String procedureId,  String wpCode,  String title,  String status,  String preparerId,  String? reviewerId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkingPaperModel() when $default != null:
return $default(_that.id,_that.engagementId,_that.procedureId,_that.wpCode,_that.title,_that.status,_that.preparerId,_that.reviewerId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String engagementId,  String procedureId,  String wpCode,  String title,  String status,  String preparerId,  String? reviewerId)  $default,) {final _that = this;
switch (_that) {
case _WorkingPaperModel():
return $default(_that.id,_that.engagementId,_that.procedureId,_that.wpCode,_that.title,_that.status,_that.preparerId,_that.reviewerId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String engagementId,  String procedureId,  String wpCode,  String title,  String status,  String preparerId,  String? reviewerId)?  $default,) {final _that = this;
switch (_that) {
case _WorkingPaperModel() when $default != null:
return $default(_that.id,_that.engagementId,_that.procedureId,_that.wpCode,_that.title,_that.status,_that.preparerId,_that.reviewerId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkingPaperModel extends WorkingPaperModel {
  const _WorkingPaperModel({required this.id, required this.engagementId, required this.procedureId, required this.wpCode, required this.title, required this.status, required this.preparerId, this.reviewerId}): super._();
  factory _WorkingPaperModel.fromJson(Map<String, dynamic> json) => _$WorkingPaperModelFromJson(json);

@override final  String id;
@override final  String engagementId;
@override final  String procedureId;
@override final  String wpCode;
@override final  String title;
@override final  String status;
@override final  String preparerId;
@override final  String? reviewerId;

/// Create a copy of WorkingPaperModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkingPaperModelCopyWith<_WorkingPaperModel> get copyWith => __$WorkingPaperModelCopyWithImpl<_WorkingPaperModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkingPaperModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkingPaperModel&&(identical(other.id, id) || other.id == id)&&(identical(other.engagementId, engagementId) || other.engagementId == engagementId)&&(identical(other.procedureId, procedureId) || other.procedureId == procedureId)&&(identical(other.wpCode, wpCode) || other.wpCode == wpCode)&&(identical(other.title, title) || other.title == title)&&(identical(other.status, status) || other.status == status)&&(identical(other.preparerId, preparerId) || other.preparerId == preparerId)&&(identical(other.reviewerId, reviewerId) || other.reviewerId == reviewerId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,engagementId,procedureId,wpCode,title,status,preparerId,reviewerId);

@override
String toString() {
  return 'WorkingPaperModel(id: $id, engagementId: $engagementId, procedureId: $procedureId, wpCode: $wpCode, title: $title, status: $status, preparerId: $preparerId, reviewerId: $reviewerId)';
}


}

/// @nodoc
abstract mixin class _$WorkingPaperModelCopyWith<$Res> implements $WorkingPaperModelCopyWith<$Res> {
  factory _$WorkingPaperModelCopyWith(_WorkingPaperModel value, $Res Function(_WorkingPaperModel) _then) = __$WorkingPaperModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String engagementId, String procedureId, String wpCode, String title, String status, String preparerId, String? reviewerId
});




}
/// @nodoc
class __$WorkingPaperModelCopyWithImpl<$Res>
    implements _$WorkingPaperModelCopyWith<$Res> {
  __$WorkingPaperModelCopyWithImpl(this._self, this._then);

  final _WorkingPaperModel _self;
  final $Res Function(_WorkingPaperModel) _then;

/// Create a copy of WorkingPaperModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? engagementId = null,Object? procedureId = null,Object? wpCode = null,Object? title = null,Object? status = null,Object? preparerId = null,Object? reviewerId = freezed,}) {
  return _then(_WorkingPaperModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,engagementId: null == engagementId ? _self.engagementId : engagementId // ignore: cast_nullable_to_non_nullable
as String,procedureId: null == procedureId ? _self.procedureId : procedureId // ignore: cast_nullable_to_non_nullable
as String,wpCode: null == wpCode ? _self.wpCode : wpCode // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,preparerId: null == preparerId ? _self.preparerId : preparerId // ignore: cast_nullable_to_non_nullable
as String,reviewerId: freezed == reviewerId ? _self.reviewerId : reviewerId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
