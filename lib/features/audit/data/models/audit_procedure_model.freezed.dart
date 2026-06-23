// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audit_procedure_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuditProcedureModel {

 String get id; String get programId; String get description; String get assertion; bool get isCompleted; String? get assignedToId; String? get referenceWp;
/// Create a copy of AuditProcedureModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuditProcedureModelCopyWith<AuditProcedureModel> get copyWith => _$AuditProcedureModelCopyWithImpl<AuditProcedureModel>(this as AuditProcedureModel, _$identity);

  /// Serializes this AuditProcedureModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuditProcedureModel&&(identical(other.id, id) || other.id == id)&&(identical(other.programId, programId) || other.programId == programId)&&(identical(other.description, description) || other.description == description)&&(identical(other.assertion, assertion) || other.assertion == assertion)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.assignedToId, assignedToId) || other.assignedToId == assignedToId)&&(identical(other.referenceWp, referenceWp) || other.referenceWp == referenceWp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,programId,description,assertion,isCompleted,assignedToId,referenceWp);

@override
String toString() {
  return 'AuditProcedureModel(id: $id, programId: $programId, description: $description, assertion: $assertion, isCompleted: $isCompleted, assignedToId: $assignedToId, referenceWp: $referenceWp)';
}


}

/// @nodoc
abstract mixin class $AuditProcedureModelCopyWith<$Res>  {
  factory $AuditProcedureModelCopyWith(AuditProcedureModel value, $Res Function(AuditProcedureModel) _then) = _$AuditProcedureModelCopyWithImpl;
@useResult
$Res call({
 String id, String programId, String description, String assertion, bool isCompleted, String? assignedToId, String? referenceWp
});




}
/// @nodoc
class _$AuditProcedureModelCopyWithImpl<$Res>
    implements $AuditProcedureModelCopyWith<$Res> {
  _$AuditProcedureModelCopyWithImpl(this._self, this._then);

  final AuditProcedureModel _self;
  final $Res Function(AuditProcedureModel) _then;

/// Create a copy of AuditProcedureModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? programId = null,Object? description = null,Object? assertion = null,Object? isCompleted = null,Object? assignedToId = freezed,Object? referenceWp = freezed,}) {
  return _then(AuditProcedureModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,programId: null == programId ? _self.programId : programId // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,assertion: null == assertion ? _self.assertion : assertion // ignore: cast_nullable_to_non_nullable
as String,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,assignedToId: freezed == assignedToId ? _self.assignedToId : assignedToId // ignore: cast_nullable_to_non_nullable
as String?,referenceWp: freezed == referenceWp ? _self.referenceWp : referenceWp // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuditProcedureModel].
extension AuditProcedureModelPatterns on AuditProcedureModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuditProcedureModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuditProcedureModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuditProcedureModel value)  $default,){
final _that = this;
switch (_that) {
case _AuditProcedureModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuditProcedureModel value)?  $default,){
final _that = this;
switch (_that) {
case _AuditProcedureModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String programId,  String description,  String assertion,  bool isCompleted,  String? assignedToId,  String? referenceWp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuditProcedureModel() when $default != null:
return $default(_that.id,_that.programId,_that.description,_that.assertion,_that.isCompleted,_that.assignedToId,_that.referenceWp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String programId,  String description,  String assertion,  bool isCompleted,  String? assignedToId,  String? referenceWp)  $default,) {final _that = this;
switch (_that) {
case _AuditProcedureModel():
return $default(_that.id,_that.programId,_that.description,_that.assertion,_that.isCompleted,_that.assignedToId,_that.referenceWp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String programId,  String description,  String assertion,  bool isCompleted,  String? assignedToId,  String? referenceWp)?  $default,) {final _that = this;
switch (_that) {
case _AuditProcedureModel() when $default != null:
return $default(_that.id,_that.programId,_that.description,_that.assertion,_that.isCompleted,_that.assignedToId,_that.referenceWp);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuditProcedureModel extends AuditProcedureModel {
  const _AuditProcedureModel({required this.id, required this.programId, required this.description, required this.assertion, required this.isCompleted, this.assignedToId, this.referenceWp}): super._();
  factory _AuditProcedureModel.fromJson(Map<String, dynamic> json) => _$AuditProcedureModelFromJson(json);

@override final  String id;
@override final  String programId;
@override final  String description;
@override final  String assertion;
@override final  bool isCompleted;
@override final  String? assignedToId;
@override final  String? referenceWp;

/// Create a copy of AuditProcedureModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuditProcedureModelCopyWith<_AuditProcedureModel> get copyWith => __$AuditProcedureModelCopyWithImpl<_AuditProcedureModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuditProcedureModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuditProcedureModel&&(identical(other.id, id) || other.id == id)&&(identical(other.programId, programId) || other.programId == programId)&&(identical(other.description, description) || other.description == description)&&(identical(other.assertion, assertion) || other.assertion == assertion)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.assignedToId, assignedToId) || other.assignedToId == assignedToId)&&(identical(other.referenceWp, referenceWp) || other.referenceWp == referenceWp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,programId,description,assertion,isCompleted,assignedToId,referenceWp);

@override
String toString() {
  return 'AuditProcedureModel(id: $id, programId: $programId, description: $description, assertion: $assertion, isCompleted: $isCompleted, assignedToId: $assignedToId, referenceWp: $referenceWp)';
}


}

/// @nodoc
abstract mixin class _$AuditProcedureModelCopyWith<$Res> implements $AuditProcedureModelCopyWith<$Res> {
  factory _$AuditProcedureModelCopyWith(_AuditProcedureModel value, $Res Function(_AuditProcedureModel) _then) = __$AuditProcedureModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String programId, String description, String assertion, bool isCompleted, String? assignedToId, String? referenceWp
});




}
/// @nodoc
class __$AuditProcedureModelCopyWithImpl<$Res>
    implements _$AuditProcedureModelCopyWith<$Res> {
  __$AuditProcedureModelCopyWithImpl(this._self, this._then);

  final _AuditProcedureModel _self;
  final $Res Function(_AuditProcedureModel) _then;

/// Create a copy of AuditProcedureModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? programId = null,Object? description = null,Object? assertion = null,Object? isCompleted = null,Object? assignedToId = freezed,Object? referenceWp = freezed,}) {
  return _then(_AuditProcedureModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,programId: null == programId ? _self.programId : programId // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,assertion: null == assertion ? _self.assertion : assertion // ignore: cast_nullable_to_non_nullable
as String,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,assignedToId: freezed == assignedToId ? _self.assignedToId : assignedToId // ignore: cast_nullable_to_non_nullable
as String?,referenceWp: freezed == referenceWp ? _self.referenceWp : referenceWp // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
