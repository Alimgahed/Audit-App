// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_note_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReviewNoteModel {

 String get id; String get workingPaperId; String get reviewerId; String get noteText; bool get isResolved; DateTime get createdAt; String? get resolutionText;
/// Create a copy of ReviewNoteModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewNoteModelCopyWith<ReviewNoteModel> get copyWith => _$ReviewNoteModelCopyWithImpl<ReviewNoteModel>(this as ReviewNoteModel, _$identity);

  /// Serializes this ReviewNoteModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewNoteModel&&(identical(other.id, id) || other.id == id)&&(identical(other.workingPaperId, workingPaperId) || other.workingPaperId == workingPaperId)&&(identical(other.reviewerId, reviewerId) || other.reviewerId == reviewerId)&&(identical(other.noteText, noteText) || other.noteText == noteText)&&(identical(other.isResolved, isResolved) || other.isResolved == isResolved)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.resolutionText, resolutionText) || other.resolutionText == resolutionText));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,workingPaperId,reviewerId,noteText,isResolved,createdAt,resolutionText);

@override
String toString() {
  return 'ReviewNoteModel(id: $id, workingPaperId: $workingPaperId, reviewerId: $reviewerId, noteText: $noteText, isResolved: $isResolved, createdAt: $createdAt, resolutionText: $resolutionText)';
}


}

/// @nodoc
abstract mixin class $ReviewNoteModelCopyWith<$Res>  {
  factory $ReviewNoteModelCopyWith(ReviewNoteModel value, $Res Function(ReviewNoteModel) _then) = _$ReviewNoteModelCopyWithImpl;
@useResult
$Res call({
 String id, String workingPaperId, String reviewerId, String noteText, bool isResolved, DateTime createdAt, String? resolutionText
});




}
/// @nodoc
class _$ReviewNoteModelCopyWithImpl<$Res>
    implements $ReviewNoteModelCopyWith<$Res> {
  _$ReviewNoteModelCopyWithImpl(this._self, this._then);

  final ReviewNoteModel _self;
  final $Res Function(ReviewNoteModel) _then;

/// Create a copy of ReviewNoteModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? workingPaperId = null,Object? reviewerId = null,Object? noteText = null,Object? isResolved = null,Object? createdAt = null,Object? resolutionText = freezed,}) {
  return _then(ReviewNoteModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,workingPaperId: null == workingPaperId ? _self.workingPaperId : workingPaperId // ignore: cast_nullable_to_non_nullable
as String,reviewerId: null == reviewerId ? _self.reviewerId : reviewerId // ignore: cast_nullable_to_non_nullable
as String,noteText: null == noteText ? _self.noteText : noteText // ignore: cast_nullable_to_non_nullable
as String,isResolved: null == isResolved ? _self.isResolved : isResolved // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,resolutionText: freezed == resolutionText ? _self.resolutionText : resolutionText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReviewNoteModel].
extension ReviewNoteModelPatterns on ReviewNoteModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReviewNoteModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReviewNoteModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReviewNoteModel value)  $default,){
final _that = this;
switch (_that) {
case _ReviewNoteModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReviewNoteModel value)?  $default,){
final _that = this;
switch (_that) {
case _ReviewNoteModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String workingPaperId,  String reviewerId,  String noteText,  bool isResolved,  DateTime createdAt,  String? resolutionText)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReviewNoteModel() when $default != null:
return $default(_that.id,_that.workingPaperId,_that.reviewerId,_that.noteText,_that.isResolved,_that.createdAt,_that.resolutionText);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String workingPaperId,  String reviewerId,  String noteText,  bool isResolved,  DateTime createdAt,  String? resolutionText)  $default,) {final _that = this;
switch (_that) {
case _ReviewNoteModel():
return $default(_that.id,_that.workingPaperId,_that.reviewerId,_that.noteText,_that.isResolved,_that.createdAt,_that.resolutionText);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String workingPaperId,  String reviewerId,  String noteText,  bool isResolved,  DateTime createdAt,  String? resolutionText)?  $default,) {final _that = this;
switch (_that) {
case _ReviewNoteModel() when $default != null:
return $default(_that.id,_that.workingPaperId,_that.reviewerId,_that.noteText,_that.isResolved,_that.createdAt,_that.resolutionText);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReviewNoteModel extends ReviewNoteModel {
  const _ReviewNoteModel({required this.id, required this.workingPaperId, required this.reviewerId, required this.noteText, required this.isResolved, required this.createdAt, this.resolutionText}): super._();
  factory _ReviewNoteModel.fromJson(Map<String, dynamic> json) => _$ReviewNoteModelFromJson(json);

@override final  String id;
@override final  String workingPaperId;
@override final  String reviewerId;
@override final  String noteText;
@override final  bool isResolved;
@override final  DateTime createdAt;
@override final  String? resolutionText;

/// Create a copy of ReviewNoteModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewNoteModelCopyWith<_ReviewNoteModel> get copyWith => __$ReviewNoteModelCopyWithImpl<_ReviewNoteModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReviewNoteModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewNoteModel&&(identical(other.id, id) || other.id == id)&&(identical(other.workingPaperId, workingPaperId) || other.workingPaperId == workingPaperId)&&(identical(other.reviewerId, reviewerId) || other.reviewerId == reviewerId)&&(identical(other.noteText, noteText) || other.noteText == noteText)&&(identical(other.isResolved, isResolved) || other.isResolved == isResolved)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.resolutionText, resolutionText) || other.resolutionText == resolutionText));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,workingPaperId,reviewerId,noteText,isResolved,createdAt,resolutionText);

@override
String toString() {
  return 'ReviewNoteModel(id: $id, workingPaperId: $workingPaperId, reviewerId: $reviewerId, noteText: $noteText, isResolved: $isResolved, createdAt: $createdAt, resolutionText: $resolutionText)';
}


}

/// @nodoc
abstract mixin class _$ReviewNoteModelCopyWith<$Res> implements $ReviewNoteModelCopyWith<$Res> {
  factory _$ReviewNoteModelCopyWith(_ReviewNoteModel value, $Res Function(_ReviewNoteModel) _then) = __$ReviewNoteModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String workingPaperId, String reviewerId, String noteText, bool isResolved, DateTime createdAt, String? resolutionText
});




}
/// @nodoc
class __$ReviewNoteModelCopyWithImpl<$Res>
    implements _$ReviewNoteModelCopyWith<$Res> {
  __$ReviewNoteModelCopyWithImpl(this._self, this._then);

  final _ReviewNoteModel _self;
  final $Res Function(_ReviewNoteModel) _then;

/// Create a copy of ReviewNoteModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? workingPaperId = null,Object? reviewerId = null,Object? noteText = null,Object? isResolved = null,Object? createdAt = null,Object? resolutionText = freezed,}) {
  return _then(_ReviewNoteModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,workingPaperId: null == workingPaperId ? _self.workingPaperId : workingPaperId // ignore: cast_nullable_to_non_nullable
as String,reviewerId: null == reviewerId ? _self.reviewerId : reviewerId // ignore: cast_nullable_to_non_nullable
as String,noteText: null == noteText ? _self.noteText : noteText // ignore: cast_nullable_to_non_nullable
as String,isResolved: null == isResolved ? _self.isResolved : isResolved // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,resolutionText: freezed == resolutionText ? _self.resolutionText : resolutionText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
