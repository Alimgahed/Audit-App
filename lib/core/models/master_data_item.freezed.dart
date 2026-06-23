// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'master_data_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MasterDataItem {

 String get id; String get code; String get nameEn; String get nameAr; bool get isActive; String? get description;
/// Create a copy of MasterDataItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MasterDataItemCopyWith<MasterDataItem> get copyWith => _$MasterDataItemCopyWithImpl<MasterDataItem>(this as MasterDataItem, _$identity);

  /// Serializes this MasterDataItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MasterDataItem&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,nameEn,nameAr,isActive,description);

@override
String toString() {
  return 'MasterDataItem(id: $id, code: $code, nameEn: $nameEn, nameAr: $nameAr, isActive: $isActive, description: $description)';
}


}

/// @nodoc
abstract mixin class $MasterDataItemCopyWith<$Res>  {
  factory $MasterDataItemCopyWith(MasterDataItem value, $Res Function(MasterDataItem) _then) = _$MasterDataItemCopyWithImpl;
@useResult
$Res call({
 String id, String code, String nameEn, String nameAr, bool isActive, String? description
});




}
/// @nodoc
class _$MasterDataItemCopyWithImpl<$Res>
    implements $MasterDataItemCopyWith<$Res> {
  _$MasterDataItemCopyWithImpl(this._self, this._then);

  final MasterDataItem _self;
  final $Res Function(MasterDataItem) _then;

/// Create a copy of MasterDataItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? nameEn = null,Object? nameAr = null,Object? isActive = null,Object? description = freezed,}) {
  return _then(MasterDataItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MasterDataItem].
extension MasterDataItemPatterns on MasterDataItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MasterDataItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MasterDataItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MasterDataItem value)  $default,){
final _that = this;
switch (_that) {
case _MasterDataItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MasterDataItem value)?  $default,){
final _that = this;
switch (_that) {
case _MasterDataItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String code,  String nameEn,  String nameAr,  bool isActive,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MasterDataItem() when $default != null:
return $default(_that.id,_that.code,_that.nameEn,_that.nameAr,_that.isActive,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String code,  String nameEn,  String nameAr,  bool isActive,  String? description)  $default,) {final _that = this;
switch (_that) {
case _MasterDataItem():
return $default(_that.id,_that.code,_that.nameEn,_that.nameAr,_that.isActive,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String code,  String nameEn,  String nameAr,  bool isActive,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _MasterDataItem() when $default != null:
return $default(_that.id,_that.code,_that.nameEn,_that.nameAr,_that.isActive,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MasterDataItem extends MasterDataItem {
  const _MasterDataItem({required this.id, required this.code, required this.nameEn, required this.nameAr, this.isActive = true, this.description}): super._();
  factory _MasterDataItem.fromJson(Map<String, dynamic> json) => _$MasterDataItemFromJson(json);

@override final  String id;
@override final  String code;
@override final  String nameEn;
@override final  String nameAr;
@override@JsonKey() final  bool isActive;
@override final  String? description;

/// Create a copy of MasterDataItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MasterDataItemCopyWith<_MasterDataItem> get copyWith => __$MasterDataItemCopyWithImpl<_MasterDataItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MasterDataItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MasterDataItem&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,nameEn,nameAr,isActive,description);

@override
String toString() {
  return 'MasterDataItem(id: $id, code: $code, nameEn: $nameEn, nameAr: $nameAr, isActive: $isActive, description: $description)';
}


}

/// @nodoc
abstract mixin class _$MasterDataItemCopyWith<$Res> implements $MasterDataItemCopyWith<$Res> {
  factory _$MasterDataItemCopyWith(_MasterDataItem value, $Res Function(_MasterDataItem) _then) = __$MasterDataItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String code, String nameEn, String nameAr, bool isActive, String? description
});




}
/// @nodoc
class __$MasterDataItemCopyWithImpl<$Res>
    implements _$MasterDataItemCopyWith<$Res> {
  __$MasterDataItemCopyWithImpl(this._self, this._then);

  final _MasterDataItem _self;
  final $Res Function(_MasterDataItem) _then;

/// Create a copy of MasterDataItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? nameEn = null,Object? nameAr = null,Object? isActive = null,Object? description = freezed,}) {
  return _then(_MasterDataItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
