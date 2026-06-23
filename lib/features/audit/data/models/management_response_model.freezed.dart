// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'management_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ManagementResponseModel {

 String get id; String get findingId; String get responseText; String get managementContact; DateTime get dateSubmitted;
/// Create a copy of ManagementResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManagementResponseModelCopyWith<ManagementResponseModel> get copyWith => _$ManagementResponseModelCopyWithImpl<ManagementResponseModel>(this as ManagementResponseModel, _$identity);

  /// Serializes this ManagementResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManagementResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.findingId, findingId) || other.findingId == findingId)&&(identical(other.responseText, responseText) || other.responseText == responseText)&&(identical(other.managementContact, managementContact) || other.managementContact == managementContact)&&(identical(other.dateSubmitted, dateSubmitted) || other.dateSubmitted == dateSubmitted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,findingId,responseText,managementContact,dateSubmitted);

@override
String toString() {
  return 'ManagementResponseModel(id: $id, findingId: $findingId, responseText: $responseText, managementContact: $managementContact, dateSubmitted: $dateSubmitted)';
}


}

/// @nodoc
abstract mixin class $ManagementResponseModelCopyWith<$Res>  {
  factory $ManagementResponseModelCopyWith(ManagementResponseModel value, $Res Function(ManagementResponseModel) _then) = _$ManagementResponseModelCopyWithImpl;
@useResult
$Res call({
 String id, String findingId, String responseText, String managementContact, DateTime dateSubmitted
});




}
/// @nodoc
class _$ManagementResponseModelCopyWithImpl<$Res>
    implements $ManagementResponseModelCopyWith<$Res> {
  _$ManagementResponseModelCopyWithImpl(this._self, this._then);

  final ManagementResponseModel _self;
  final $Res Function(ManagementResponseModel) _then;

/// Create a copy of ManagementResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? findingId = null,Object? responseText = null,Object? managementContact = null,Object? dateSubmitted = null,}) {
  return _then(ManagementResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,findingId: null == findingId ? _self.findingId : findingId // ignore: cast_nullable_to_non_nullable
as String,responseText: null == responseText ? _self.responseText : responseText // ignore: cast_nullable_to_non_nullable
as String,managementContact: null == managementContact ? _self.managementContact : managementContact // ignore: cast_nullable_to_non_nullable
as String,dateSubmitted: null == dateSubmitted ? _self.dateSubmitted : dateSubmitted // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ManagementResponseModel].
extension ManagementResponseModelPatterns on ManagementResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManagementResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManagementResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManagementResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _ManagementResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManagementResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _ManagementResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String findingId,  String responseText,  String managementContact,  DateTime dateSubmitted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManagementResponseModel() when $default != null:
return $default(_that.id,_that.findingId,_that.responseText,_that.managementContact,_that.dateSubmitted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String findingId,  String responseText,  String managementContact,  DateTime dateSubmitted)  $default,) {final _that = this;
switch (_that) {
case _ManagementResponseModel():
return $default(_that.id,_that.findingId,_that.responseText,_that.managementContact,_that.dateSubmitted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String findingId,  String responseText,  String managementContact,  DateTime dateSubmitted)?  $default,) {final _that = this;
switch (_that) {
case _ManagementResponseModel() when $default != null:
return $default(_that.id,_that.findingId,_that.responseText,_that.managementContact,_that.dateSubmitted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManagementResponseModel extends ManagementResponseModel {
  const _ManagementResponseModel({required this.id, required this.findingId, required this.responseText, required this.managementContact, required this.dateSubmitted}): super._();
  factory _ManagementResponseModel.fromJson(Map<String, dynamic> json) => _$ManagementResponseModelFromJson(json);

@override final  String id;
@override final  String findingId;
@override final  String responseText;
@override final  String managementContact;
@override final  DateTime dateSubmitted;

/// Create a copy of ManagementResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManagementResponseModelCopyWith<_ManagementResponseModel> get copyWith => __$ManagementResponseModelCopyWithImpl<_ManagementResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManagementResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManagementResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.findingId, findingId) || other.findingId == findingId)&&(identical(other.responseText, responseText) || other.responseText == responseText)&&(identical(other.managementContact, managementContact) || other.managementContact == managementContact)&&(identical(other.dateSubmitted, dateSubmitted) || other.dateSubmitted == dateSubmitted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,findingId,responseText,managementContact,dateSubmitted);

@override
String toString() {
  return 'ManagementResponseModel(id: $id, findingId: $findingId, responseText: $responseText, managementContact: $managementContact, dateSubmitted: $dateSubmitted)';
}


}

/// @nodoc
abstract mixin class _$ManagementResponseModelCopyWith<$Res> implements $ManagementResponseModelCopyWith<$Res> {
  factory _$ManagementResponseModelCopyWith(_ManagementResponseModel value, $Res Function(_ManagementResponseModel) _then) = __$ManagementResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String findingId, String responseText, String managementContact, DateTime dateSubmitted
});




}
/// @nodoc
class __$ManagementResponseModelCopyWithImpl<$Res>
    implements _$ManagementResponseModelCopyWith<$Res> {
  __$ManagementResponseModelCopyWithImpl(this._self, this._then);

  final _ManagementResponseModel _self;
  final $Res Function(_ManagementResponseModel) _then;

/// Create a copy of ManagementResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? findingId = null,Object? responseText = null,Object? managementContact = null,Object? dateSubmitted = null,}) {
  return _then(_ManagementResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,findingId: null == findingId ? _self.findingId : findingId // ignore: cast_nullable_to_non_nullable
as String,responseText: null == responseText ? _self.responseText : responseText // ignore: cast_nullable_to_non_nullable
as String,managementContact: null == managementContact ? _self.managementContact : managementContact // ignore: cast_nullable_to_non_nullable
as String,dateSubmitted: null == dateSubmitted ? _self.dateSubmitted : dateSubmitted // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
