// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'client_sub_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClientLegalInfo {

 String get commercialRegistrationNumber; DateTime get commercialRegistrationIssueDate; DateTime get commercialRegistrationExpiryDate; String get taxRegistrationNumber; DateTime? get taxRegistrationExpiryDate; String get vatRegistrationNumber; DateTime? get vatRegistrationExpiryDate; String get legalForm; double? get capital; DateTime? get establishmentDate; String? get chamberOfCommerceNumber;
/// Create a copy of ClientLegalInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClientLegalInfoCopyWith<ClientLegalInfo> get copyWith => _$ClientLegalInfoCopyWithImpl<ClientLegalInfo>(this as ClientLegalInfo, _$identity);

  /// Serializes this ClientLegalInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClientLegalInfo&&(identical(other.commercialRegistrationNumber, commercialRegistrationNumber) || other.commercialRegistrationNumber == commercialRegistrationNumber)&&(identical(other.commercialRegistrationIssueDate, commercialRegistrationIssueDate) || other.commercialRegistrationIssueDate == commercialRegistrationIssueDate)&&(identical(other.commercialRegistrationExpiryDate, commercialRegistrationExpiryDate) || other.commercialRegistrationExpiryDate == commercialRegistrationExpiryDate)&&(identical(other.taxRegistrationNumber, taxRegistrationNumber) || other.taxRegistrationNumber == taxRegistrationNumber)&&(identical(other.taxRegistrationExpiryDate, taxRegistrationExpiryDate) || other.taxRegistrationExpiryDate == taxRegistrationExpiryDate)&&(identical(other.vatRegistrationNumber, vatRegistrationNumber) || other.vatRegistrationNumber == vatRegistrationNumber)&&(identical(other.vatRegistrationExpiryDate, vatRegistrationExpiryDate) || other.vatRegistrationExpiryDate == vatRegistrationExpiryDate)&&(identical(other.legalForm, legalForm) || other.legalForm == legalForm)&&(identical(other.capital, capital) || other.capital == capital)&&(identical(other.establishmentDate, establishmentDate) || other.establishmentDate == establishmentDate)&&(identical(other.chamberOfCommerceNumber, chamberOfCommerceNumber) || other.chamberOfCommerceNumber == chamberOfCommerceNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,commercialRegistrationNumber,commercialRegistrationIssueDate,commercialRegistrationExpiryDate,taxRegistrationNumber,taxRegistrationExpiryDate,vatRegistrationNumber,vatRegistrationExpiryDate,legalForm,capital,establishmentDate,chamberOfCommerceNumber);

@override
String toString() {
  return 'ClientLegalInfo(commercialRegistrationNumber: $commercialRegistrationNumber, commercialRegistrationIssueDate: $commercialRegistrationIssueDate, commercialRegistrationExpiryDate: $commercialRegistrationExpiryDate, taxRegistrationNumber: $taxRegistrationNumber, taxRegistrationExpiryDate: $taxRegistrationExpiryDate, vatRegistrationNumber: $vatRegistrationNumber, vatRegistrationExpiryDate: $vatRegistrationExpiryDate, legalForm: $legalForm, capital: $capital, establishmentDate: $establishmentDate, chamberOfCommerceNumber: $chamberOfCommerceNumber)';
}


}

/// @nodoc
abstract mixin class $ClientLegalInfoCopyWith<$Res>  {
  factory $ClientLegalInfoCopyWith(ClientLegalInfo value, $Res Function(ClientLegalInfo) _then) = _$ClientLegalInfoCopyWithImpl;
@useResult
$Res call({
 String commercialRegistrationNumber, DateTime commercialRegistrationIssueDate, DateTime commercialRegistrationExpiryDate, String taxRegistrationNumber, DateTime? taxRegistrationExpiryDate, String vatRegistrationNumber, DateTime? vatRegistrationExpiryDate, String legalForm, double? capital, DateTime? establishmentDate, String? chamberOfCommerceNumber
});




}
/// @nodoc
class _$ClientLegalInfoCopyWithImpl<$Res>
    implements $ClientLegalInfoCopyWith<$Res> {
  _$ClientLegalInfoCopyWithImpl(this._self, this._then);

  final ClientLegalInfo _self;
  final $Res Function(ClientLegalInfo) _then;

/// Create a copy of ClientLegalInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? commercialRegistrationNumber = null,Object? commercialRegistrationIssueDate = null,Object? commercialRegistrationExpiryDate = null,Object? taxRegistrationNumber = null,Object? taxRegistrationExpiryDate = freezed,Object? vatRegistrationNumber = null,Object? vatRegistrationExpiryDate = freezed,Object? legalForm = null,Object? capital = freezed,Object? establishmentDate = freezed,Object? chamberOfCommerceNumber = freezed,}) {
  return _then(ClientLegalInfo(
commercialRegistrationNumber: null == commercialRegistrationNumber ? _self.commercialRegistrationNumber : commercialRegistrationNumber // ignore: cast_nullable_to_non_nullable
as String,commercialRegistrationIssueDate: null == commercialRegistrationIssueDate ? _self.commercialRegistrationIssueDate : commercialRegistrationIssueDate // ignore: cast_nullable_to_non_nullable
as DateTime,commercialRegistrationExpiryDate: null == commercialRegistrationExpiryDate ? _self.commercialRegistrationExpiryDate : commercialRegistrationExpiryDate // ignore: cast_nullable_to_non_nullable
as DateTime,taxRegistrationNumber: null == taxRegistrationNumber ? _self.taxRegistrationNumber : taxRegistrationNumber // ignore: cast_nullable_to_non_nullable
as String,taxRegistrationExpiryDate: freezed == taxRegistrationExpiryDate ? _self.taxRegistrationExpiryDate : taxRegistrationExpiryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,vatRegistrationNumber: null == vatRegistrationNumber ? _self.vatRegistrationNumber : vatRegistrationNumber // ignore: cast_nullable_to_non_nullable
as String,vatRegistrationExpiryDate: freezed == vatRegistrationExpiryDate ? _self.vatRegistrationExpiryDate : vatRegistrationExpiryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,legalForm: null == legalForm ? _self.legalForm : legalForm // ignore: cast_nullable_to_non_nullable
as String,capital: freezed == capital ? _self.capital : capital // ignore: cast_nullable_to_non_nullable
as double?,establishmentDate: freezed == establishmentDate ? _self.establishmentDate : establishmentDate // ignore: cast_nullable_to_non_nullable
as DateTime?,chamberOfCommerceNumber: freezed == chamberOfCommerceNumber ? _self.chamberOfCommerceNumber : chamberOfCommerceNumber // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ClientLegalInfo].
extension ClientLegalInfoPatterns on ClientLegalInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClientLegalInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClientLegalInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClientLegalInfo value)  $default,){
final _that = this;
switch (_that) {
case _ClientLegalInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClientLegalInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ClientLegalInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String commercialRegistrationNumber,  DateTime commercialRegistrationIssueDate,  DateTime commercialRegistrationExpiryDate,  String taxRegistrationNumber,  DateTime? taxRegistrationExpiryDate,  String vatRegistrationNumber,  DateTime? vatRegistrationExpiryDate,  String legalForm,  double? capital,  DateTime? establishmentDate,  String? chamberOfCommerceNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClientLegalInfo() when $default != null:
return $default(_that.commercialRegistrationNumber,_that.commercialRegistrationIssueDate,_that.commercialRegistrationExpiryDate,_that.taxRegistrationNumber,_that.taxRegistrationExpiryDate,_that.vatRegistrationNumber,_that.vatRegistrationExpiryDate,_that.legalForm,_that.capital,_that.establishmentDate,_that.chamberOfCommerceNumber);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String commercialRegistrationNumber,  DateTime commercialRegistrationIssueDate,  DateTime commercialRegistrationExpiryDate,  String taxRegistrationNumber,  DateTime? taxRegistrationExpiryDate,  String vatRegistrationNumber,  DateTime? vatRegistrationExpiryDate,  String legalForm,  double? capital,  DateTime? establishmentDate,  String? chamberOfCommerceNumber)  $default,) {final _that = this;
switch (_that) {
case _ClientLegalInfo():
return $default(_that.commercialRegistrationNumber,_that.commercialRegistrationIssueDate,_that.commercialRegistrationExpiryDate,_that.taxRegistrationNumber,_that.taxRegistrationExpiryDate,_that.vatRegistrationNumber,_that.vatRegistrationExpiryDate,_that.legalForm,_that.capital,_that.establishmentDate,_that.chamberOfCommerceNumber);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String commercialRegistrationNumber,  DateTime commercialRegistrationIssueDate,  DateTime commercialRegistrationExpiryDate,  String taxRegistrationNumber,  DateTime? taxRegistrationExpiryDate,  String vatRegistrationNumber,  DateTime? vatRegistrationExpiryDate,  String legalForm,  double? capital,  DateTime? establishmentDate,  String? chamberOfCommerceNumber)?  $default,) {final _that = this;
switch (_that) {
case _ClientLegalInfo() when $default != null:
return $default(_that.commercialRegistrationNumber,_that.commercialRegistrationIssueDate,_that.commercialRegistrationExpiryDate,_that.taxRegistrationNumber,_that.taxRegistrationExpiryDate,_that.vatRegistrationNumber,_that.vatRegistrationExpiryDate,_that.legalForm,_that.capital,_that.establishmentDate,_that.chamberOfCommerceNumber);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClientLegalInfo implements ClientLegalInfo {
  const _ClientLegalInfo({required this.commercialRegistrationNumber, required this.commercialRegistrationIssueDate, required this.commercialRegistrationExpiryDate, required this.taxRegistrationNumber, this.taxRegistrationExpiryDate, required this.vatRegistrationNumber, this.vatRegistrationExpiryDate, required this.legalForm, this.capital, this.establishmentDate, this.chamberOfCommerceNumber});
  factory _ClientLegalInfo.fromJson(Map<String, dynamic> json) => _$ClientLegalInfoFromJson(json);

@override final  String commercialRegistrationNumber;
@override final  DateTime commercialRegistrationIssueDate;
@override final  DateTime commercialRegistrationExpiryDate;
@override final  String taxRegistrationNumber;
@override final  DateTime? taxRegistrationExpiryDate;
@override final  String vatRegistrationNumber;
@override final  DateTime? vatRegistrationExpiryDate;
@override final  String legalForm;
@override final  double? capital;
@override final  DateTime? establishmentDate;
@override final  String? chamberOfCommerceNumber;

/// Create a copy of ClientLegalInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClientLegalInfoCopyWith<_ClientLegalInfo> get copyWith => __$ClientLegalInfoCopyWithImpl<_ClientLegalInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClientLegalInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClientLegalInfo&&(identical(other.commercialRegistrationNumber, commercialRegistrationNumber) || other.commercialRegistrationNumber == commercialRegistrationNumber)&&(identical(other.commercialRegistrationIssueDate, commercialRegistrationIssueDate) || other.commercialRegistrationIssueDate == commercialRegistrationIssueDate)&&(identical(other.commercialRegistrationExpiryDate, commercialRegistrationExpiryDate) || other.commercialRegistrationExpiryDate == commercialRegistrationExpiryDate)&&(identical(other.taxRegistrationNumber, taxRegistrationNumber) || other.taxRegistrationNumber == taxRegistrationNumber)&&(identical(other.taxRegistrationExpiryDate, taxRegistrationExpiryDate) || other.taxRegistrationExpiryDate == taxRegistrationExpiryDate)&&(identical(other.vatRegistrationNumber, vatRegistrationNumber) || other.vatRegistrationNumber == vatRegistrationNumber)&&(identical(other.vatRegistrationExpiryDate, vatRegistrationExpiryDate) || other.vatRegistrationExpiryDate == vatRegistrationExpiryDate)&&(identical(other.legalForm, legalForm) || other.legalForm == legalForm)&&(identical(other.capital, capital) || other.capital == capital)&&(identical(other.establishmentDate, establishmentDate) || other.establishmentDate == establishmentDate)&&(identical(other.chamberOfCommerceNumber, chamberOfCommerceNumber) || other.chamberOfCommerceNumber == chamberOfCommerceNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,commercialRegistrationNumber,commercialRegistrationIssueDate,commercialRegistrationExpiryDate,taxRegistrationNumber,taxRegistrationExpiryDate,vatRegistrationNumber,vatRegistrationExpiryDate,legalForm,capital,establishmentDate,chamberOfCommerceNumber);

@override
String toString() {
  return 'ClientLegalInfo(commercialRegistrationNumber: $commercialRegistrationNumber, commercialRegistrationIssueDate: $commercialRegistrationIssueDate, commercialRegistrationExpiryDate: $commercialRegistrationExpiryDate, taxRegistrationNumber: $taxRegistrationNumber, taxRegistrationExpiryDate: $taxRegistrationExpiryDate, vatRegistrationNumber: $vatRegistrationNumber, vatRegistrationExpiryDate: $vatRegistrationExpiryDate, legalForm: $legalForm, capital: $capital, establishmentDate: $establishmentDate, chamberOfCommerceNumber: $chamberOfCommerceNumber)';
}


}

/// @nodoc
abstract mixin class _$ClientLegalInfoCopyWith<$Res> implements $ClientLegalInfoCopyWith<$Res> {
  factory _$ClientLegalInfoCopyWith(_ClientLegalInfo value, $Res Function(_ClientLegalInfo) _then) = __$ClientLegalInfoCopyWithImpl;
@override @useResult
$Res call({
 String commercialRegistrationNumber, DateTime commercialRegistrationIssueDate, DateTime commercialRegistrationExpiryDate, String taxRegistrationNumber, DateTime? taxRegistrationExpiryDate, String vatRegistrationNumber, DateTime? vatRegistrationExpiryDate, String legalForm, double? capital, DateTime? establishmentDate, String? chamberOfCommerceNumber
});




}
/// @nodoc
class __$ClientLegalInfoCopyWithImpl<$Res>
    implements _$ClientLegalInfoCopyWith<$Res> {
  __$ClientLegalInfoCopyWithImpl(this._self, this._then);

  final _ClientLegalInfo _self;
  final $Res Function(_ClientLegalInfo) _then;

/// Create a copy of ClientLegalInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? commercialRegistrationNumber = null,Object? commercialRegistrationIssueDate = null,Object? commercialRegistrationExpiryDate = null,Object? taxRegistrationNumber = null,Object? taxRegistrationExpiryDate = freezed,Object? vatRegistrationNumber = null,Object? vatRegistrationExpiryDate = freezed,Object? legalForm = null,Object? capital = freezed,Object? establishmentDate = freezed,Object? chamberOfCommerceNumber = freezed,}) {
  return _then(_ClientLegalInfo(
commercialRegistrationNumber: null == commercialRegistrationNumber ? _self.commercialRegistrationNumber : commercialRegistrationNumber // ignore: cast_nullable_to_non_nullable
as String,commercialRegistrationIssueDate: null == commercialRegistrationIssueDate ? _self.commercialRegistrationIssueDate : commercialRegistrationIssueDate // ignore: cast_nullable_to_non_nullable
as DateTime,commercialRegistrationExpiryDate: null == commercialRegistrationExpiryDate ? _self.commercialRegistrationExpiryDate : commercialRegistrationExpiryDate // ignore: cast_nullable_to_non_nullable
as DateTime,taxRegistrationNumber: null == taxRegistrationNumber ? _self.taxRegistrationNumber : taxRegistrationNumber // ignore: cast_nullable_to_non_nullable
as String,taxRegistrationExpiryDate: freezed == taxRegistrationExpiryDate ? _self.taxRegistrationExpiryDate : taxRegistrationExpiryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,vatRegistrationNumber: null == vatRegistrationNumber ? _self.vatRegistrationNumber : vatRegistrationNumber // ignore: cast_nullable_to_non_nullable
as String,vatRegistrationExpiryDate: freezed == vatRegistrationExpiryDate ? _self.vatRegistrationExpiryDate : vatRegistrationExpiryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,legalForm: null == legalForm ? _self.legalForm : legalForm // ignore: cast_nullable_to_non_nullable
as String,capital: freezed == capital ? _self.capital : capital // ignore: cast_nullable_to_non_nullable
as double?,establishmentDate: freezed == establishmentDate ? _self.establishmentDate : establishmentDate // ignore: cast_nullable_to_non_nullable
as DateTime?,chamberOfCommerceNumber: freezed == chamberOfCommerceNumber ? _self.chamberOfCommerceNumber : chamberOfCommerceNumber // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ClientContactPerson {

 String get id; String get fullName; String get position; String get email; String get phone; String? get mobile; String? get notes;
/// Create a copy of ClientContactPerson
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClientContactPersonCopyWith<ClientContactPerson> get copyWith => _$ClientContactPersonCopyWithImpl<ClientContactPerson>(this as ClientContactPerson, _$identity);

  /// Serializes this ClientContactPerson to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClientContactPerson&&(identical(other.id, id) || other.id == id)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.position, position) || other.position == position)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.mobile, mobile) || other.mobile == mobile)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,fullName,position,email,phone,mobile,notes);

@override
String toString() {
  return 'ClientContactPerson(id: $id, fullName: $fullName, position: $position, email: $email, phone: $phone, mobile: $mobile, notes: $notes)';
}


}

/// @nodoc
abstract mixin class $ClientContactPersonCopyWith<$Res>  {
  factory $ClientContactPersonCopyWith(ClientContactPerson value, $Res Function(ClientContactPerson) _then) = _$ClientContactPersonCopyWithImpl;
@useResult
$Res call({
 String id, String fullName, String position, String email, String phone, String? mobile, String? notes
});




}
/// @nodoc
class _$ClientContactPersonCopyWithImpl<$Res>
    implements $ClientContactPersonCopyWith<$Res> {
  _$ClientContactPersonCopyWithImpl(this._self, this._then);

  final ClientContactPerson _self;
  final $Res Function(ClientContactPerson) _then;

/// Create a copy of ClientContactPerson
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fullName = null,Object? position = null,Object? email = null,Object? phone = null,Object? mobile = freezed,Object? notes = freezed,}) {
  return _then(ClientContactPerson(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,mobile: freezed == mobile ? _self.mobile : mobile // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ClientContactPerson].
extension ClientContactPersonPatterns on ClientContactPerson {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClientContactPerson value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClientContactPerson() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClientContactPerson value)  $default,){
final _that = this;
switch (_that) {
case _ClientContactPerson():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClientContactPerson value)?  $default,){
final _that = this;
switch (_that) {
case _ClientContactPerson() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String fullName,  String position,  String email,  String phone,  String? mobile,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClientContactPerson() when $default != null:
return $default(_that.id,_that.fullName,_that.position,_that.email,_that.phone,_that.mobile,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String fullName,  String position,  String email,  String phone,  String? mobile,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _ClientContactPerson():
return $default(_that.id,_that.fullName,_that.position,_that.email,_that.phone,_that.mobile,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String fullName,  String position,  String email,  String phone,  String? mobile,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _ClientContactPerson() when $default != null:
return $default(_that.id,_that.fullName,_that.position,_that.email,_that.phone,_that.mobile,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClientContactPerson implements ClientContactPerson {
  const _ClientContactPerson({required this.id, required this.fullName, required this.position, required this.email, required this.phone, this.mobile, this.notes});
  factory _ClientContactPerson.fromJson(Map<String, dynamic> json) => _$ClientContactPersonFromJson(json);

@override final  String id;
@override final  String fullName;
@override final  String position;
@override final  String email;
@override final  String phone;
@override final  String? mobile;
@override final  String? notes;

/// Create a copy of ClientContactPerson
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClientContactPersonCopyWith<_ClientContactPerson> get copyWith => __$ClientContactPersonCopyWithImpl<_ClientContactPerson>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClientContactPersonToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClientContactPerson&&(identical(other.id, id) || other.id == id)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.position, position) || other.position == position)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.mobile, mobile) || other.mobile == mobile)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,fullName,position,email,phone,mobile,notes);

@override
String toString() {
  return 'ClientContactPerson(id: $id, fullName: $fullName, position: $position, email: $email, phone: $phone, mobile: $mobile, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$ClientContactPersonCopyWith<$Res> implements $ClientContactPersonCopyWith<$Res> {
  factory _$ClientContactPersonCopyWith(_ClientContactPerson value, $Res Function(_ClientContactPerson) _then) = __$ClientContactPersonCopyWithImpl;
@override @useResult
$Res call({
 String id, String fullName, String position, String email, String phone, String? mobile, String? notes
});




}
/// @nodoc
class __$ClientContactPersonCopyWithImpl<$Res>
    implements _$ClientContactPersonCopyWith<$Res> {
  __$ClientContactPersonCopyWithImpl(this._self, this._then);

  final _ClientContactPerson _self;
  final $Res Function(_ClientContactPerson) _then;

/// Create a copy of ClientContactPerson
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fullName = null,Object? position = null,Object? email = null,Object? phone = null,Object? mobile = freezed,Object? notes = freezed,}) {
  return _then(_ClientContactPerson(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,mobile: freezed == mobile ? _self.mobile : mobile // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ClientBranch {

 String get id; String get branchName; String get country; String get city; String get address; String? get postalCode; String? get branchManager;
/// Create a copy of ClientBranch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClientBranchCopyWith<ClientBranch> get copyWith => _$ClientBranchCopyWithImpl<ClientBranch>(this as ClientBranch, _$identity);

  /// Serializes this ClientBranch to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClientBranch&&(identical(other.id, id) || other.id == id)&&(identical(other.branchName, branchName) || other.branchName == branchName)&&(identical(other.country, country) || other.country == country)&&(identical(other.city, city) || other.city == city)&&(identical(other.address, address) || other.address == address)&&(identical(other.postalCode, postalCode) || other.postalCode == postalCode)&&(identical(other.branchManager, branchManager) || other.branchManager == branchManager));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,branchName,country,city,address,postalCode,branchManager);

@override
String toString() {
  return 'ClientBranch(id: $id, branchName: $branchName, country: $country, city: $city, address: $address, postalCode: $postalCode, branchManager: $branchManager)';
}


}

/// @nodoc
abstract mixin class $ClientBranchCopyWith<$Res>  {
  factory $ClientBranchCopyWith(ClientBranch value, $Res Function(ClientBranch) _then) = _$ClientBranchCopyWithImpl;
@useResult
$Res call({
 String id, String branchName, String country, String city, String address, String? postalCode, String? branchManager
});




}
/// @nodoc
class _$ClientBranchCopyWithImpl<$Res>
    implements $ClientBranchCopyWith<$Res> {
  _$ClientBranchCopyWithImpl(this._self, this._then);

  final ClientBranch _self;
  final $Res Function(ClientBranch) _then;

/// Create a copy of ClientBranch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? branchName = null,Object? country = null,Object? city = null,Object? address = null,Object? postalCode = freezed,Object? branchManager = freezed,}) {
  return _then(ClientBranch(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,branchName: null == branchName ? _self.branchName : branchName // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,postalCode: freezed == postalCode ? _self.postalCode : postalCode // ignore: cast_nullable_to_non_nullable
as String?,branchManager: freezed == branchManager ? _self.branchManager : branchManager // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ClientBranch].
extension ClientBranchPatterns on ClientBranch {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClientBranch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClientBranch() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClientBranch value)  $default,){
final _that = this;
switch (_that) {
case _ClientBranch():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClientBranch value)?  $default,){
final _that = this;
switch (_that) {
case _ClientBranch() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String branchName,  String country,  String city,  String address,  String? postalCode,  String? branchManager)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClientBranch() when $default != null:
return $default(_that.id,_that.branchName,_that.country,_that.city,_that.address,_that.postalCode,_that.branchManager);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String branchName,  String country,  String city,  String address,  String? postalCode,  String? branchManager)  $default,) {final _that = this;
switch (_that) {
case _ClientBranch():
return $default(_that.id,_that.branchName,_that.country,_that.city,_that.address,_that.postalCode,_that.branchManager);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String branchName,  String country,  String city,  String address,  String? postalCode,  String? branchManager)?  $default,) {final _that = this;
switch (_that) {
case _ClientBranch() when $default != null:
return $default(_that.id,_that.branchName,_that.country,_that.city,_that.address,_that.postalCode,_that.branchManager);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClientBranch implements ClientBranch {
  const _ClientBranch({required this.id, required this.branchName, required this.country, required this.city, required this.address, this.postalCode, this.branchManager});
  factory _ClientBranch.fromJson(Map<String, dynamic> json) => _$ClientBranchFromJson(json);

@override final  String id;
@override final  String branchName;
@override final  String country;
@override final  String city;
@override final  String address;
@override final  String? postalCode;
@override final  String? branchManager;

/// Create a copy of ClientBranch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClientBranchCopyWith<_ClientBranch> get copyWith => __$ClientBranchCopyWithImpl<_ClientBranch>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClientBranchToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClientBranch&&(identical(other.id, id) || other.id == id)&&(identical(other.branchName, branchName) || other.branchName == branchName)&&(identical(other.country, country) || other.country == country)&&(identical(other.city, city) || other.city == city)&&(identical(other.address, address) || other.address == address)&&(identical(other.postalCode, postalCode) || other.postalCode == postalCode)&&(identical(other.branchManager, branchManager) || other.branchManager == branchManager));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,branchName,country,city,address,postalCode,branchManager);

@override
String toString() {
  return 'ClientBranch(id: $id, branchName: $branchName, country: $country, city: $city, address: $address, postalCode: $postalCode, branchManager: $branchManager)';
}


}

/// @nodoc
abstract mixin class _$ClientBranchCopyWith<$Res> implements $ClientBranchCopyWith<$Res> {
  factory _$ClientBranchCopyWith(_ClientBranch value, $Res Function(_ClientBranch) _then) = __$ClientBranchCopyWithImpl;
@override @useResult
$Res call({
 String id, String branchName, String country, String city, String address, String? postalCode, String? branchManager
});




}
/// @nodoc
class __$ClientBranchCopyWithImpl<$Res>
    implements _$ClientBranchCopyWith<$Res> {
  __$ClientBranchCopyWithImpl(this._self, this._then);

  final _ClientBranch _self;
  final $Res Function(_ClientBranch) _then;

/// Create a copy of ClientBranch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? branchName = null,Object? country = null,Object? city = null,Object? address = null,Object? postalCode = freezed,Object? branchManager = freezed,}) {
  return _then(_ClientBranch(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,branchName: null == branchName ? _self.branchName : branchName // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,postalCode: freezed == postalCode ? _self.postalCode : postalCode // ignore: cast_nullable_to_non_nullable
as String?,branchManager: freezed == branchManager ? _self.branchManager : branchManager // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ClientBankAccount {

 String get id; String get bankName; String get branchName; String get accountNumber; String get iban; String get swiftCode; String get currency;
/// Create a copy of ClientBankAccount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClientBankAccountCopyWith<ClientBankAccount> get copyWith => _$ClientBankAccountCopyWithImpl<ClientBankAccount>(this as ClientBankAccount, _$identity);

  /// Serializes this ClientBankAccount to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClientBankAccount&&(identical(other.id, id) || other.id == id)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.branchName, branchName) || other.branchName == branchName)&&(identical(other.accountNumber, accountNumber) || other.accountNumber == accountNumber)&&(identical(other.iban, iban) || other.iban == iban)&&(identical(other.swiftCode, swiftCode) || other.swiftCode == swiftCode)&&(identical(other.currency, currency) || other.currency == currency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,bankName,branchName,accountNumber,iban,swiftCode,currency);

@override
String toString() {
  return 'ClientBankAccount(id: $id, bankName: $bankName, branchName: $branchName, accountNumber: $accountNumber, iban: $iban, swiftCode: $swiftCode, currency: $currency)';
}


}

/// @nodoc
abstract mixin class $ClientBankAccountCopyWith<$Res>  {
  factory $ClientBankAccountCopyWith(ClientBankAccount value, $Res Function(ClientBankAccount) _then) = _$ClientBankAccountCopyWithImpl;
@useResult
$Res call({
 String id, String bankName, String branchName, String accountNumber, String iban, String swiftCode, String currency
});




}
/// @nodoc
class _$ClientBankAccountCopyWithImpl<$Res>
    implements $ClientBankAccountCopyWith<$Res> {
  _$ClientBankAccountCopyWithImpl(this._self, this._then);

  final ClientBankAccount _self;
  final $Res Function(ClientBankAccount) _then;

/// Create a copy of ClientBankAccount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? bankName = null,Object? branchName = null,Object? accountNumber = null,Object? iban = null,Object? swiftCode = null,Object? currency = null,}) {
  return _then(ClientBankAccount(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bankName: null == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String,branchName: null == branchName ? _self.branchName : branchName // ignore: cast_nullable_to_non_nullable
as String,accountNumber: null == accountNumber ? _self.accountNumber : accountNumber // ignore: cast_nullable_to_non_nullable
as String,iban: null == iban ? _self.iban : iban // ignore: cast_nullable_to_non_nullable
as String,swiftCode: null == swiftCode ? _self.swiftCode : swiftCode // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ClientBankAccount].
extension ClientBankAccountPatterns on ClientBankAccount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClientBankAccount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClientBankAccount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClientBankAccount value)  $default,){
final _that = this;
switch (_that) {
case _ClientBankAccount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClientBankAccount value)?  $default,){
final _that = this;
switch (_that) {
case _ClientBankAccount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String bankName,  String branchName,  String accountNumber,  String iban,  String swiftCode,  String currency)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClientBankAccount() when $default != null:
return $default(_that.id,_that.bankName,_that.branchName,_that.accountNumber,_that.iban,_that.swiftCode,_that.currency);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String bankName,  String branchName,  String accountNumber,  String iban,  String swiftCode,  String currency)  $default,) {final _that = this;
switch (_that) {
case _ClientBankAccount():
return $default(_that.id,_that.bankName,_that.branchName,_that.accountNumber,_that.iban,_that.swiftCode,_that.currency);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String bankName,  String branchName,  String accountNumber,  String iban,  String swiftCode,  String currency)?  $default,) {final _that = this;
switch (_that) {
case _ClientBankAccount() when $default != null:
return $default(_that.id,_that.bankName,_that.branchName,_that.accountNumber,_that.iban,_that.swiftCode,_that.currency);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClientBankAccount implements ClientBankAccount {
  const _ClientBankAccount({required this.id, required this.bankName, required this.branchName, required this.accountNumber, required this.iban, required this.swiftCode, required this.currency});
  factory _ClientBankAccount.fromJson(Map<String, dynamic> json) => _$ClientBankAccountFromJson(json);

@override final  String id;
@override final  String bankName;
@override final  String branchName;
@override final  String accountNumber;
@override final  String iban;
@override final  String swiftCode;
@override final  String currency;

/// Create a copy of ClientBankAccount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClientBankAccountCopyWith<_ClientBankAccount> get copyWith => __$ClientBankAccountCopyWithImpl<_ClientBankAccount>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClientBankAccountToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClientBankAccount&&(identical(other.id, id) || other.id == id)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.branchName, branchName) || other.branchName == branchName)&&(identical(other.accountNumber, accountNumber) || other.accountNumber == accountNumber)&&(identical(other.iban, iban) || other.iban == iban)&&(identical(other.swiftCode, swiftCode) || other.swiftCode == swiftCode)&&(identical(other.currency, currency) || other.currency == currency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,bankName,branchName,accountNumber,iban,swiftCode,currency);

@override
String toString() {
  return 'ClientBankAccount(id: $id, bankName: $bankName, branchName: $branchName, accountNumber: $accountNumber, iban: $iban, swiftCode: $swiftCode, currency: $currency)';
}


}

/// @nodoc
abstract mixin class _$ClientBankAccountCopyWith<$Res> implements $ClientBankAccountCopyWith<$Res> {
  factory _$ClientBankAccountCopyWith(_ClientBankAccount value, $Res Function(_ClientBankAccount) _then) = __$ClientBankAccountCopyWithImpl;
@override @useResult
$Res call({
 String id, String bankName, String branchName, String accountNumber, String iban, String swiftCode, String currency
});




}
/// @nodoc
class __$ClientBankAccountCopyWithImpl<$Res>
    implements _$ClientBankAccountCopyWith<$Res> {
  __$ClientBankAccountCopyWithImpl(this._self, this._then);

  final _ClientBankAccount _self;
  final $Res Function(_ClientBankAccount) _then;

/// Create a copy of ClientBankAccount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? bankName = null,Object? branchName = null,Object? accountNumber = null,Object? iban = null,Object? swiftCode = null,Object? currency = null,}) {
  return _then(_ClientBankAccount(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bankName: null == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String,branchName: null == branchName ? _self.branchName : branchName // ignore: cast_nullable_to_non_nullable
as String,accountNumber: null == accountNumber ? _self.accountNumber : accountNumber // ignore: cast_nullable_to_non_nullable
as String,iban: null == iban ? _self.iban : iban // ignore: cast_nullable_to_non_nullable
as String,swiftCode: null == swiftCode ? _self.swiftCode : swiftCode // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ClientAuditInfo {

 String get fiscalYearStart; String get fiscalYearEnd; String get currentAuditor; String? get previousAuditor; DateTime? get lastAuditDate; String get riskLevel;
/// Create a copy of ClientAuditInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClientAuditInfoCopyWith<ClientAuditInfo> get copyWith => _$ClientAuditInfoCopyWithImpl<ClientAuditInfo>(this as ClientAuditInfo, _$identity);

  /// Serializes this ClientAuditInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClientAuditInfo&&(identical(other.fiscalYearStart, fiscalYearStart) || other.fiscalYearStart == fiscalYearStart)&&(identical(other.fiscalYearEnd, fiscalYearEnd) || other.fiscalYearEnd == fiscalYearEnd)&&(identical(other.currentAuditor, currentAuditor) || other.currentAuditor == currentAuditor)&&(identical(other.previousAuditor, previousAuditor) || other.previousAuditor == previousAuditor)&&(identical(other.lastAuditDate, lastAuditDate) || other.lastAuditDate == lastAuditDate)&&(identical(other.riskLevel, riskLevel) || other.riskLevel == riskLevel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,fiscalYearStart,fiscalYearEnd,currentAuditor,previousAuditor,lastAuditDate,riskLevel);

@override
String toString() {
  return 'ClientAuditInfo(fiscalYearStart: $fiscalYearStart, fiscalYearEnd: $fiscalYearEnd, currentAuditor: $currentAuditor, previousAuditor: $previousAuditor, lastAuditDate: $lastAuditDate, riskLevel: $riskLevel)';
}


}

/// @nodoc
abstract mixin class $ClientAuditInfoCopyWith<$Res>  {
  factory $ClientAuditInfoCopyWith(ClientAuditInfo value, $Res Function(ClientAuditInfo) _then) = _$ClientAuditInfoCopyWithImpl;
@useResult
$Res call({
 String fiscalYearStart, String fiscalYearEnd, String currentAuditor, String? previousAuditor, DateTime? lastAuditDate, String riskLevel
});




}
/// @nodoc
class _$ClientAuditInfoCopyWithImpl<$Res>
    implements $ClientAuditInfoCopyWith<$Res> {
  _$ClientAuditInfoCopyWithImpl(this._self, this._then);

  final ClientAuditInfo _self;
  final $Res Function(ClientAuditInfo) _then;

/// Create a copy of ClientAuditInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fiscalYearStart = null,Object? fiscalYearEnd = null,Object? currentAuditor = null,Object? previousAuditor = freezed,Object? lastAuditDate = freezed,Object? riskLevel = null,}) {
  return _then(ClientAuditInfo(
fiscalYearStart: null == fiscalYearStart ? _self.fiscalYearStart : fiscalYearStart // ignore: cast_nullable_to_non_nullable
as String,fiscalYearEnd: null == fiscalYearEnd ? _self.fiscalYearEnd : fiscalYearEnd // ignore: cast_nullable_to_non_nullable
as String,currentAuditor: null == currentAuditor ? _self.currentAuditor : currentAuditor // ignore: cast_nullable_to_non_nullable
as String,previousAuditor: freezed == previousAuditor ? _self.previousAuditor : previousAuditor // ignore: cast_nullable_to_non_nullable
as String?,lastAuditDate: freezed == lastAuditDate ? _self.lastAuditDate : lastAuditDate // ignore: cast_nullable_to_non_nullable
as DateTime?,riskLevel: null == riskLevel ? _self.riskLevel : riskLevel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ClientAuditInfo].
extension ClientAuditInfoPatterns on ClientAuditInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClientAuditInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClientAuditInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClientAuditInfo value)  $default,){
final _that = this;
switch (_that) {
case _ClientAuditInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClientAuditInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ClientAuditInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String fiscalYearStart,  String fiscalYearEnd,  String currentAuditor,  String? previousAuditor,  DateTime? lastAuditDate,  String riskLevel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClientAuditInfo() when $default != null:
return $default(_that.fiscalYearStart,_that.fiscalYearEnd,_that.currentAuditor,_that.previousAuditor,_that.lastAuditDate,_that.riskLevel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String fiscalYearStart,  String fiscalYearEnd,  String currentAuditor,  String? previousAuditor,  DateTime? lastAuditDate,  String riskLevel)  $default,) {final _that = this;
switch (_that) {
case _ClientAuditInfo():
return $default(_that.fiscalYearStart,_that.fiscalYearEnd,_that.currentAuditor,_that.previousAuditor,_that.lastAuditDate,_that.riskLevel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String fiscalYearStart,  String fiscalYearEnd,  String currentAuditor,  String? previousAuditor,  DateTime? lastAuditDate,  String riskLevel)?  $default,) {final _that = this;
switch (_that) {
case _ClientAuditInfo() when $default != null:
return $default(_that.fiscalYearStart,_that.fiscalYearEnd,_that.currentAuditor,_that.previousAuditor,_that.lastAuditDate,_that.riskLevel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClientAuditInfo implements ClientAuditInfo {
  const _ClientAuditInfo({required this.fiscalYearStart, required this.fiscalYearEnd, required this.currentAuditor, this.previousAuditor, this.lastAuditDate, required this.riskLevel});
  factory _ClientAuditInfo.fromJson(Map<String, dynamic> json) => _$ClientAuditInfoFromJson(json);

@override final  String fiscalYearStart;
@override final  String fiscalYearEnd;
@override final  String currentAuditor;
@override final  String? previousAuditor;
@override final  DateTime? lastAuditDate;
@override final  String riskLevel;

/// Create a copy of ClientAuditInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClientAuditInfoCopyWith<_ClientAuditInfo> get copyWith => __$ClientAuditInfoCopyWithImpl<_ClientAuditInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClientAuditInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClientAuditInfo&&(identical(other.fiscalYearStart, fiscalYearStart) || other.fiscalYearStart == fiscalYearStart)&&(identical(other.fiscalYearEnd, fiscalYearEnd) || other.fiscalYearEnd == fiscalYearEnd)&&(identical(other.currentAuditor, currentAuditor) || other.currentAuditor == currentAuditor)&&(identical(other.previousAuditor, previousAuditor) || other.previousAuditor == previousAuditor)&&(identical(other.lastAuditDate, lastAuditDate) || other.lastAuditDate == lastAuditDate)&&(identical(other.riskLevel, riskLevel) || other.riskLevel == riskLevel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,fiscalYearStart,fiscalYearEnd,currentAuditor,previousAuditor,lastAuditDate,riskLevel);

@override
String toString() {
  return 'ClientAuditInfo(fiscalYearStart: $fiscalYearStart, fiscalYearEnd: $fiscalYearEnd, currentAuditor: $currentAuditor, previousAuditor: $previousAuditor, lastAuditDate: $lastAuditDate, riskLevel: $riskLevel)';
}


}

/// @nodoc
abstract mixin class _$ClientAuditInfoCopyWith<$Res> implements $ClientAuditInfoCopyWith<$Res> {
  factory _$ClientAuditInfoCopyWith(_ClientAuditInfo value, $Res Function(_ClientAuditInfo) _then) = __$ClientAuditInfoCopyWithImpl;
@override @useResult
$Res call({
 String fiscalYearStart, String fiscalYearEnd, String currentAuditor, String? previousAuditor, DateTime? lastAuditDate, String riskLevel
});




}
/// @nodoc
class __$ClientAuditInfoCopyWithImpl<$Res>
    implements _$ClientAuditInfoCopyWith<$Res> {
  __$ClientAuditInfoCopyWithImpl(this._self, this._then);

  final _ClientAuditInfo _self;
  final $Res Function(_ClientAuditInfo) _then;

/// Create a copy of ClientAuditInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fiscalYearStart = null,Object? fiscalYearEnd = null,Object? currentAuditor = null,Object? previousAuditor = freezed,Object? lastAuditDate = freezed,Object? riskLevel = null,}) {
  return _then(_ClientAuditInfo(
fiscalYearStart: null == fiscalYearStart ? _self.fiscalYearStart : fiscalYearStart // ignore: cast_nullable_to_non_nullable
as String,fiscalYearEnd: null == fiscalYearEnd ? _self.fiscalYearEnd : fiscalYearEnd // ignore: cast_nullable_to_non_nullable
as String,currentAuditor: null == currentAuditor ? _self.currentAuditor : currentAuditor // ignore: cast_nullable_to_non_nullable
as String,previousAuditor: freezed == previousAuditor ? _self.previousAuditor : previousAuditor // ignore: cast_nullable_to_non_nullable
as String?,lastAuditDate: freezed == lastAuditDate ? _self.lastAuditDate : lastAuditDate // ignore: cast_nullable_to_non_nullable
as DateTime?,riskLevel: null == riskLevel ? _self.riskLevel : riskLevel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ServiceStep {

 String get id; String get stepName; String get assignedTo; String get status; DateTime? get dueDate; DateTime? get completionDate; String? get notes;
/// Create a copy of ServiceStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServiceStepCopyWith<ServiceStep> get copyWith => _$ServiceStepCopyWithImpl<ServiceStep>(this as ServiceStep, _$identity);

  /// Serializes this ServiceStep to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServiceStep&&(identical(other.id, id) || other.id == id)&&(identical(other.stepName, stepName) || other.stepName == stepName)&&(identical(other.assignedTo, assignedTo) || other.assignedTo == assignedTo)&&(identical(other.status, status) || other.status == status)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.completionDate, completionDate) || other.completionDate == completionDate)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,stepName,assignedTo,status,dueDate,completionDate,notes);

@override
String toString() {
  return 'ServiceStep(id: $id, stepName: $stepName, assignedTo: $assignedTo, status: $status, dueDate: $dueDate, completionDate: $completionDate, notes: $notes)';
}


}

/// @nodoc
abstract mixin class $ServiceStepCopyWith<$Res>  {
  factory $ServiceStepCopyWith(ServiceStep value, $Res Function(ServiceStep) _then) = _$ServiceStepCopyWithImpl;
@useResult
$Res call({
 String id, String stepName, String assignedTo, String status, DateTime? dueDate, DateTime? completionDate, String? notes
});




}
/// @nodoc
class _$ServiceStepCopyWithImpl<$Res>
    implements $ServiceStepCopyWith<$Res> {
  _$ServiceStepCopyWithImpl(this._self, this._then);

  final ServiceStep _self;
  final $Res Function(ServiceStep) _then;

/// Create a copy of ServiceStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? stepName = null,Object? assignedTo = null,Object? status = null,Object? dueDate = freezed,Object? completionDate = freezed,Object? notes = freezed,}) {
  return _then(ServiceStep(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,stepName: null == stepName ? _self.stepName : stepName // ignore: cast_nullable_to_non_nullable
as String,assignedTo: null == assignedTo ? _self.assignedTo : assignedTo // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,completionDate: freezed == completionDate ? _self.completionDate : completionDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ServiceStep].
extension ServiceStepPatterns on ServiceStep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServiceStep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServiceStep() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServiceStep value)  $default,){
final _that = this;
switch (_that) {
case _ServiceStep():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServiceStep value)?  $default,){
final _that = this;
switch (_that) {
case _ServiceStep() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String stepName,  String assignedTo,  String status,  DateTime? dueDate,  DateTime? completionDate,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServiceStep() when $default != null:
return $default(_that.id,_that.stepName,_that.assignedTo,_that.status,_that.dueDate,_that.completionDate,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String stepName,  String assignedTo,  String status,  DateTime? dueDate,  DateTime? completionDate,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _ServiceStep():
return $default(_that.id,_that.stepName,_that.assignedTo,_that.status,_that.dueDate,_that.completionDate,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String stepName,  String assignedTo,  String status,  DateTime? dueDate,  DateTime? completionDate,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _ServiceStep() when $default != null:
return $default(_that.id,_that.stepName,_that.assignedTo,_that.status,_that.dueDate,_that.completionDate,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServiceStep implements ServiceStep {
  const _ServiceStep({required this.id, required this.stepName, required this.assignedTo, required this.status, this.dueDate, this.completionDate, this.notes});
  factory _ServiceStep.fromJson(Map<String, dynamic> json) => _$ServiceStepFromJson(json);

@override final  String id;
@override final  String stepName;
@override final  String assignedTo;
@override final  String status;
@override final  DateTime? dueDate;
@override final  DateTime? completionDate;
@override final  String? notes;

/// Create a copy of ServiceStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServiceStepCopyWith<_ServiceStep> get copyWith => __$ServiceStepCopyWithImpl<_ServiceStep>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServiceStepToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServiceStep&&(identical(other.id, id) || other.id == id)&&(identical(other.stepName, stepName) || other.stepName == stepName)&&(identical(other.assignedTo, assignedTo) || other.assignedTo == assignedTo)&&(identical(other.status, status) || other.status == status)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.completionDate, completionDate) || other.completionDate == completionDate)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,stepName,assignedTo,status,dueDate,completionDate,notes);

@override
String toString() {
  return 'ServiceStep(id: $id, stepName: $stepName, assignedTo: $assignedTo, status: $status, dueDate: $dueDate, completionDate: $completionDate, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$ServiceStepCopyWith<$Res> implements $ServiceStepCopyWith<$Res> {
  factory _$ServiceStepCopyWith(_ServiceStep value, $Res Function(_ServiceStep) _then) = __$ServiceStepCopyWithImpl;
@override @useResult
$Res call({
 String id, String stepName, String assignedTo, String status, DateTime? dueDate, DateTime? completionDate, String? notes
});




}
/// @nodoc
class __$ServiceStepCopyWithImpl<$Res>
    implements _$ServiceStepCopyWith<$Res> {
  __$ServiceStepCopyWithImpl(this._self, this._then);

  final _ServiceStep _self;
  final $Res Function(_ServiceStep) _then;

/// Create a copy of ServiceStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? stepName = null,Object? assignedTo = null,Object? status = null,Object? dueDate = freezed,Object? completionDate = freezed,Object? notes = freezed,}) {
  return _then(_ServiceStep(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,stepName: null == stepName ? _self.stepName : stepName // ignore: cast_nullable_to_non_nullable
as String,assignedTo: null == assignedTo ? _self.assignedTo : assignedTo // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,completionDate: freezed == completionDate ? _self.completionDate : completionDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ClientService {

 String get id; String get serviceNumber; String get serviceName; String get status; DateTime get startDate; DateTime get endDate; String? get attachmentPath; List<ServiceStep> get steps;
/// Create a copy of ClientService
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClientServiceCopyWith<ClientService> get copyWith => _$ClientServiceCopyWithImpl<ClientService>(this as ClientService, _$identity);

  /// Serializes this ClientService to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClientService&&(identical(other.id, id) || other.id == id)&&(identical(other.serviceNumber, serviceNumber) || other.serviceNumber == serviceNumber)&&(identical(other.serviceName, serviceName) || other.serviceName == serviceName)&&(identical(other.status, status) || other.status == status)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.attachmentPath, attachmentPath) || other.attachmentPath == attachmentPath)&&const DeepCollectionEquality().equals(other.steps, steps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,serviceNumber,serviceName,status,startDate,endDate,attachmentPath,const DeepCollectionEquality().hash(steps));

@override
String toString() {
  return 'ClientService(id: $id, serviceNumber: $serviceNumber, serviceName: $serviceName, status: $status, startDate: $startDate, endDate: $endDate, attachmentPath: $attachmentPath, steps: $steps)';
}


}

/// @nodoc
abstract mixin class $ClientServiceCopyWith<$Res>  {
  factory $ClientServiceCopyWith(ClientService value, $Res Function(ClientService) _then) = _$ClientServiceCopyWithImpl;
@useResult
$Res call({
 String id, String serviceNumber, String serviceName, String status, DateTime startDate, DateTime endDate, String? attachmentPath, List<ServiceStep> steps
});




}
/// @nodoc
class _$ClientServiceCopyWithImpl<$Res>
    implements $ClientServiceCopyWith<$Res> {
  _$ClientServiceCopyWithImpl(this._self, this._then);

  final ClientService _self;
  final $Res Function(ClientService) _then;

/// Create a copy of ClientService
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? serviceNumber = null,Object? serviceName = null,Object? status = null,Object? startDate = null,Object? endDate = null,Object? attachmentPath = freezed,Object? steps = null,}) {
  return _then(ClientService(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,serviceNumber: null == serviceNumber ? _self.serviceNumber : serviceNumber // ignore: cast_nullable_to_non_nullable
as String,serviceName: null == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,attachmentPath: freezed == attachmentPath ? _self.attachmentPath : attachmentPath // ignore: cast_nullable_to_non_nullable
as String?,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<ServiceStep>,
  ));
}

}


/// Adds pattern-matching-related methods to [ClientService].
extension ClientServicePatterns on ClientService {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClientService value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClientService() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClientService value)  $default,){
final _that = this;
switch (_that) {
case _ClientService():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClientService value)?  $default,){
final _that = this;
switch (_that) {
case _ClientService() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String serviceNumber,  String serviceName,  String status,  DateTime startDate,  DateTime endDate,  String? attachmentPath,  List<ServiceStep> steps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClientService() when $default != null:
return $default(_that.id,_that.serviceNumber,_that.serviceName,_that.status,_that.startDate,_that.endDate,_that.attachmentPath,_that.steps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String serviceNumber,  String serviceName,  String status,  DateTime startDate,  DateTime endDate,  String? attachmentPath,  List<ServiceStep> steps)  $default,) {final _that = this;
switch (_that) {
case _ClientService():
return $default(_that.id,_that.serviceNumber,_that.serviceName,_that.status,_that.startDate,_that.endDate,_that.attachmentPath,_that.steps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String serviceNumber,  String serviceName,  String status,  DateTime startDate,  DateTime endDate,  String? attachmentPath,  List<ServiceStep> steps)?  $default,) {final _that = this;
switch (_that) {
case _ClientService() when $default != null:
return $default(_that.id,_that.serviceNumber,_that.serviceName,_that.status,_that.startDate,_that.endDate,_that.attachmentPath,_that.steps);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClientService implements ClientService {
  const _ClientService({required this.id, required this.serviceNumber, required this.serviceName, required this.status, required this.startDate, required this.endDate, this.attachmentPath,  List<ServiceStep> steps = const []}): _steps = steps;
  factory _ClientService.fromJson(Map<String, dynamic> json) => _$ClientServiceFromJson(json);

@override final  String id;
@override final  String serviceNumber;
@override final  String serviceName;
@override final  String status;
@override final  DateTime startDate;
@override final  DateTime endDate;
@override final  String? attachmentPath;
 final  List<ServiceStep> _steps;
@override@JsonKey() List<ServiceStep> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}


/// Create a copy of ClientService
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClientServiceCopyWith<_ClientService> get copyWith => __$ClientServiceCopyWithImpl<_ClientService>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClientServiceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClientService&&(identical(other.id, id) || other.id == id)&&(identical(other.serviceNumber, serviceNumber) || other.serviceNumber == serviceNumber)&&(identical(other.serviceName, serviceName) || other.serviceName == serviceName)&&(identical(other.status, status) || other.status == status)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.attachmentPath, attachmentPath) || other.attachmentPath == attachmentPath)&&const DeepCollectionEquality().equals(other._steps, _steps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,serviceNumber,serviceName,status,startDate,endDate,attachmentPath,const DeepCollectionEquality().hash(_steps));

@override
String toString() {
  return 'ClientService(id: $id, serviceNumber: $serviceNumber, serviceName: $serviceName, status: $status, startDate: $startDate, endDate: $endDate, attachmentPath: $attachmentPath, steps: $steps)';
}


}

/// @nodoc
abstract mixin class _$ClientServiceCopyWith<$Res> implements $ClientServiceCopyWith<$Res> {
  factory _$ClientServiceCopyWith(_ClientService value, $Res Function(_ClientService) _then) = __$ClientServiceCopyWithImpl;
@override @useResult
$Res call({
 String id, String serviceNumber, String serviceName, String status, DateTime startDate, DateTime endDate, String? attachmentPath, List<ServiceStep> steps
});




}
/// @nodoc
class __$ClientServiceCopyWithImpl<$Res>
    implements _$ClientServiceCopyWith<$Res> {
  __$ClientServiceCopyWithImpl(this._self, this._then);

  final _ClientService _self;
  final $Res Function(_ClientService) _then;

/// Create a copy of ClientService
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? serviceNumber = null,Object? serviceName = null,Object? status = null,Object? startDate = null,Object? endDate = null,Object? attachmentPath = freezed,Object? steps = null,}) {
  return _then(_ClientService(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,serviceNumber: null == serviceNumber ? _self.serviceNumber : serviceNumber // ignore: cast_nullable_to_non_nullable
as String,serviceName: null == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,attachmentPath: freezed == attachmentPath ? _self.attachmentPath : attachmentPath // ignore: cast_nullable_to_non_nullable
as String?,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<ServiceStep>,
  ));
}


}


/// @nodoc
mixin _$PBCRequestModel {

 String get id; String get documentName; String get description; String get status; DateTime get requestedDate; DateTime? get uploadedDate; String? get attachmentPath;
/// Create a copy of PBCRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PBCRequestModelCopyWith<PBCRequestModel> get copyWith => _$PBCRequestModelCopyWithImpl<PBCRequestModel>(this as PBCRequestModel, _$identity);

  /// Serializes this PBCRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PBCRequestModel&&(identical(other.id, id) || other.id == id)&&(identical(other.documentName, documentName) || other.documentName == documentName)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status)&&(identical(other.requestedDate, requestedDate) || other.requestedDate == requestedDate)&&(identical(other.uploadedDate, uploadedDate) || other.uploadedDate == uploadedDate)&&(identical(other.attachmentPath, attachmentPath) || other.attachmentPath == attachmentPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,documentName,description,status,requestedDate,uploadedDate,attachmentPath);

@override
String toString() {
  return 'PBCRequestModel(id: $id, documentName: $documentName, description: $description, status: $status, requestedDate: $requestedDate, uploadedDate: $uploadedDate, attachmentPath: $attachmentPath)';
}


}

/// @nodoc
abstract mixin class $PBCRequestModelCopyWith<$Res>  {
  factory $PBCRequestModelCopyWith(PBCRequestModel value, $Res Function(PBCRequestModel) _then) = _$PBCRequestModelCopyWithImpl;
@useResult
$Res call({
 String id, String documentName, String description, String status, DateTime requestedDate, DateTime? uploadedDate, String? attachmentPath
});




}
/// @nodoc
class _$PBCRequestModelCopyWithImpl<$Res>
    implements $PBCRequestModelCopyWith<$Res> {
  _$PBCRequestModelCopyWithImpl(this._self, this._then);

  final PBCRequestModel _self;
  final $Res Function(PBCRequestModel) _then;

/// Create a copy of PBCRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? documentName = null,Object? description = null,Object? status = null,Object? requestedDate = null,Object? uploadedDate = freezed,Object? attachmentPath = freezed,}) {
  return _then(PBCRequestModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,documentName: null == documentName ? _self.documentName : documentName // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,requestedDate: null == requestedDate ? _self.requestedDate : requestedDate // ignore: cast_nullable_to_non_nullable
as DateTime,uploadedDate: freezed == uploadedDate ? _self.uploadedDate : uploadedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,attachmentPath: freezed == attachmentPath ? _self.attachmentPath : attachmentPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PBCRequestModel].
extension PBCRequestModelPatterns on PBCRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PBCRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PBCRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PBCRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _PBCRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PBCRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _PBCRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String documentName,  String description,  String status,  DateTime requestedDate,  DateTime? uploadedDate,  String? attachmentPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PBCRequestModel() when $default != null:
return $default(_that.id,_that.documentName,_that.description,_that.status,_that.requestedDate,_that.uploadedDate,_that.attachmentPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String documentName,  String description,  String status,  DateTime requestedDate,  DateTime? uploadedDate,  String? attachmentPath)  $default,) {final _that = this;
switch (_that) {
case _PBCRequestModel():
return $default(_that.id,_that.documentName,_that.description,_that.status,_that.requestedDate,_that.uploadedDate,_that.attachmentPath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String documentName,  String description,  String status,  DateTime requestedDate,  DateTime? uploadedDate,  String? attachmentPath)?  $default,) {final _that = this;
switch (_that) {
case _PBCRequestModel() when $default != null:
return $default(_that.id,_that.documentName,_that.description,_that.status,_that.requestedDate,_that.uploadedDate,_that.attachmentPath);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PBCRequestModel implements PBCRequestModel {
  const _PBCRequestModel({required this.id, required this.documentName, required this.description, required this.status, required this.requestedDate, this.uploadedDate, this.attachmentPath});
  factory _PBCRequestModel.fromJson(Map<String, dynamic> json) => _$PBCRequestModelFromJson(json);

@override final  String id;
@override final  String documentName;
@override final  String description;
@override final  String status;
@override final  DateTime requestedDate;
@override final  DateTime? uploadedDate;
@override final  String? attachmentPath;

/// Create a copy of PBCRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PBCRequestModelCopyWith<_PBCRequestModel> get copyWith => __$PBCRequestModelCopyWithImpl<_PBCRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PBCRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PBCRequestModel&&(identical(other.id, id) || other.id == id)&&(identical(other.documentName, documentName) || other.documentName == documentName)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status)&&(identical(other.requestedDate, requestedDate) || other.requestedDate == requestedDate)&&(identical(other.uploadedDate, uploadedDate) || other.uploadedDate == uploadedDate)&&(identical(other.attachmentPath, attachmentPath) || other.attachmentPath == attachmentPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,documentName,description,status,requestedDate,uploadedDate,attachmentPath);

@override
String toString() {
  return 'PBCRequestModel(id: $id, documentName: $documentName, description: $description, status: $status, requestedDate: $requestedDate, uploadedDate: $uploadedDate, attachmentPath: $attachmentPath)';
}


}

/// @nodoc
abstract mixin class _$PBCRequestModelCopyWith<$Res> implements $PBCRequestModelCopyWith<$Res> {
  factory _$PBCRequestModelCopyWith(_PBCRequestModel value, $Res Function(_PBCRequestModel) _then) = __$PBCRequestModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String documentName, String description, String status, DateTime requestedDate, DateTime? uploadedDate, String? attachmentPath
});




}
/// @nodoc
class __$PBCRequestModelCopyWithImpl<$Res>
    implements _$PBCRequestModelCopyWith<$Res> {
  __$PBCRequestModelCopyWithImpl(this._self, this._then);

  final _PBCRequestModel _self;
  final $Res Function(_PBCRequestModel) _then;

/// Create a copy of PBCRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? documentName = null,Object? description = null,Object? status = null,Object? requestedDate = null,Object? uploadedDate = freezed,Object? attachmentPath = freezed,}) {
  return _then(_PBCRequestModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,documentName: null == documentName ? _self.documentName : documentName // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,requestedDate: null == requestedDate ? _self.requestedDate : requestedDate // ignore: cast_nullable_to_non_nullable
as DateTime,uploadedDate: freezed == uploadedDate ? _self.uploadedDate : uploadedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,attachmentPath: freezed == attachmentPath ? _self.attachmentPath : attachmentPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ContractService {

 String get id; String get serviceId; String get serviceName; double get basePrice; double get discountPercentage; double get taxPercentage; bool get isTaxIncluded; double get finalTotal; String get contractBoilerplate; String? get notes;
/// Create a copy of ContractService
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContractServiceCopyWith<ContractService> get copyWith => _$ContractServiceCopyWithImpl<ContractService>(this as ContractService, _$identity);

  /// Serializes this ContractService to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContractService&&(identical(other.id, id) || other.id == id)&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&(identical(other.serviceName, serviceName) || other.serviceName == serviceName)&&(identical(other.basePrice, basePrice) || other.basePrice == basePrice)&&(identical(other.discountPercentage, discountPercentage) || other.discountPercentage == discountPercentage)&&(identical(other.taxPercentage, taxPercentage) || other.taxPercentage == taxPercentage)&&(identical(other.isTaxIncluded, isTaxIncluded) || other.isTaxIncluded == isTaxIncluded)&&(identical(other.finalTotal, finalTotal) || other.finalTotal == finalTotal)&&(identical(other.contractBoilerplate, contractBoilerplate) || other.contractBoilerplate == contractBoilerplate)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,serviceId,serviceName,basePrice,discountPercentage,taxPercentage,isTaxIncluded,finalTotal,contractBoilerplate,notes);

@override
String toString() {
  return 'ContractService(id: $id, serviceId: $serviceId, serviceName: $serviceName, basePrice: $basePrice, discountPercentage: $discountPercentage, taxPercentage: $taxPercentage, isTaxIncluded: $isTaxIncluded, finalTotal: $finalTotal, contractBoilerplate: $contractBoilerplate, notes: $notes)';
}


}

/// @nodoc
abstract mixin class $ContractServiceCopyWith<$Res>  {
  factory $ContractServiceCopyWith(ContractService value, $Res Function(ContractService) _then) = _$ContractServiceCopyWithImpl;
@useResult
$Res call({
 String id, String serviceId, String serviceName, double basePrice, double discountPercentage, double taxPercentage, bool isTaxIncluded, double finalTotal, String contractBoilerplate, String? notes
});




}
/// @nodoc
class _$ContractServiceCopyWithImpl<$Res>
    implements $ContractServiceCopyWith<$Res> {
  _$ContractServiceCopyWithImpl(this._self, this._then);

  final ContractService _self;
  final $Res Function(ContractService) _then;

/// Create a copy of ContractService
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? serviceId = null,Object? serviceName = null,Object? basePrice = null,Object? discountPercentage = null,Object? taxPercentage = null,Object? isTaxIncluded = null,Object? finalTotal = null,Object? contractBoilerplate = null,Object? notes = freezed,}) {
  return _then(ContractService(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,serviceId: null == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String,serviceName: null == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String,basePrice: null == basePrice ? _self.basePrice : basePrice // ignore: cast_nullable_to_non_nullable
as double,discountPercentage: null == discountPercentage ? _self.discountPercentage : discountPercentage // ignore: cast_nullable_to_non_nullable
as double,taxPercentage: null == taxPercentage ? _self.taxPercentage : taxPercentage // ignore: cast_nullable_to_non_nullable
as double,isTaxIncluded: null == isTaxIncluded ? _self.isTaxIncluded : isTaxIncluded // ignore: cast_nullable_to_non_nullable
as bool,finalTotal: null == finalTotal ? _self.finalTotal : finalTotal // ignore: cast_nullable_to_non_nullable
as double,contractBoilerplate: null == contractBoilerplate ? _self.contractBoilerplate : contractBoilerplate // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ContractService].
extension ContractServicePatterns on ContractService {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContractService value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContractService() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContractService value)  $default,){
final _that = this;
switch (_that) {
case _ContractService():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContractService value)?  $default,){
final _that = this;
switch (_that) {
case _ContractService() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String serviceId,  String serviceName,  double basePrice,  double discountPercentage,  double taxPercentage,  bool isTaxIncluded,  double finalTotal,  String contractBoilerplate,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContractService() when $default != null:
return $default(_that.id,_that.serviceId,_that.serviceName,_that.basePrice,_that.discountPercentage,_that.taxPercentage,_that.isTaxIncluded,_that.finalTotal,_that.contractBoilerplate,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String serviceId,  String serviceName,  double basePrice,  double discountPercentage,  double taxPercentage,  bool isTaxIncluded,  double finalTotal,  String contractBoilerplate,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _ContractService():
return $default(_that.id,_that.serviceId,_that.serviceName,_that.basePrice,_that.discountPercentage,_that.taxPercentage,_that.isTaxIncluded,_that.finalTotal,_that.contractBoilerplate,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String serviceId,  String serviceName,  double basePrice,  double discountPercentage,  double taxPercentage,  bool isTaxIncluded,  double finalTotal,  String contractBoilerplate,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _ContractService() when $default != null:
return $default(_that.id,_that.serviceId,_that.serviceName,_that.basePrice,_that.discountPercentage,_that.taxPercentage,_that.isTaxIncluded,_that.finalTotal,_that.contractBoilerplate,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContractService implements ContractService {
  const _ContractService({required this.id, required this.serviceId, required this.serviceName, required this.basePrice, required this.discountPercentage, required this.taxPercentage, required this.isTaxIncluded, required this.finalTotal, this.contractBoilerplate = '', this.notes});
  factory _ContractService.fromJson(Map<String, dynamic> json) => _$ContractServiceFromJson(json);

@override final  String id;
@override final  String serviceId;
@override final  String serviceName;
@override final  double basePrice;
@override final  double discountPercentage;
@override final  double taxPercentage;
@override final  bool isTaxIncluded;
@override final  double finalTotal;
@override@JsonKey() final  String contractBoilerplate;
@override final  String? notes;

/// Create a copy of ContractService
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContractServiceCopyWith<_ContractService> get copyWith => __$ContractServiceCopyWithImpl<_ContractService>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContractServiceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContractService&&(identical(other.id, id) || other.id == id)&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&(identical(other.serviceName, serviceName) || other.serviceName == serviceName)&&(identical(other.basePrice, basePrice) || other.basePrice == basePrice)&&(identical(other.discountPercentage, discountPercentage) || other.discountPercentage == discountPercentage)&&(identical(other.taxPercentage, taxPercentage) || other.taxPercentage == taxPercentage)&&(identical(other.isTaxIncluded, isTaxIncluded) || other.isTaxIncluded == isTaxIncluded)&&(identical(other.finalTotal, finalTotal) || other.finalTotal == finalTotal)&&(identical(other.contractBoilerplate, contractBoilerplate) || other.contractBoilerplate == contractBoilerplate)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,serviceId,serviceName,basePrice,discountPercentage,taxPercentage,isTaxIncluded,finalTotal,contractBoilerplate,notes);

@override
String toString() {
  return 'ContractService(id: $id, serviceId: $serviceId, serviceName: $serviceName, basePrice: $basePrice, discountPercentage: $discountPercentage, taxPercentage: $taxPercentage, isTaxIncluded: $isTaxIncluded, finalTotal: $finalTotal, contractBoilerplate: $contractBoilerplate, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$ContractServiceCopyWith<$Res> implements $ContractServiceCopyWith<$Res> {
  factory _$ContractServiceCopyWith(_ContractService value, $Res Function(_ContractService) _then) = __$ContractServiceCopyWithImpl;
@override @useResult
$Res call({
 String id, String serviceId, String serviceName, double basePrice, double discountPercentage, double taxPercentage, bool isTaxIncluded, double finalTotal, String contractBoilerplate, String? notes
});




}
/// @nodoc
class __$ContractServiceCopyWithImpl<$Res>
    implements _$ContractServiceCopyWith<$Res> {
  __$ContractServiceCopyWithImpl(this._self, this._then);

  final _ContractService _self;
  final $Res Function(_ContractService) _then;

/// Create a copy of ContractService
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? serviceId = null,Object? serviceName = null,Object? basePrice = null,Object? discountPercentage = null,Object? taxPercentage = null,Object? isTaxIncluded = null,Object? finalTotal = null,Object? contractBoilerplate = null,Object? notes = freezed,}) {
  return _then(_ContractService(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,serviceId: null == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String,serviceName: null == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String,basePrice: null == basePrice ? _self.basePrice : basePrice // ignore: cast_nullable_to_non_nullable
as double,discountPercentage: null == discountPercentage ? _self.discountPercentage : discountPercentage // ignore: cast_nullable_to_non_nullable
as double,taxPercentage: null == taxPercentage ? _self.taxPercentage : taxPercentage // ignore: cast_nullable_to_non_nullable
as double,isTaxIncluded: null == isTaxIncluded ? _self.isTaxIncluded : isTaxIncluded // ignore: cast_nullable_to_non_nullable
as bool,finalTotal: null == finalTotal ? _self.finalTotal : finalTotal // ignore: cast_nullable_to_non_nullable
as double,contractBoilerplate: null == contractBoilerplate ? _self.contractBoilerplate : contractBoilerplate // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ClientContract {

 String get id; String get contractNumber; String get contractType; String get secondPartyName; DateTime get startDate; DateTime get endDate; DateTime get financialPeriodEnd; List<ContractService> get services; double get subtotal; double get totalDiscount; double get totalTax; double get contractValue; String get status; String get signatureStatus; String? get generatedDocumentPath; String? get internalNotes;
/// Create a copy of ClientContract
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClientContractCopyWith<ClientContract> get copyWith => _$ClientContractCopyWithImpl<ClientContract>(this as ClientContract, _$identity);

  /// Serializes this ClientContract to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClientContract&&(identical(other.id, id) || other.id == id)&&(identical(other.contractNumber, contractNumber) || other.contractNumber == contractNumber)&&(identical(other.contractType, contractType) || other.contractType == contractType)&&(identical(other.secondPartyName, secondPartyName) || other.secondPartyName == secondPartyName)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.financialPeriodEnd, financialPeriodEnd) || other.financialPeriodEnd == financialPeriodEnd)&&const DeepCollectionEquality().equals(other.services, services)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.totalDiscount, totalDiscount) || other.totalDiscount == totalDiscount)&&(identical(other.totalTax, totalTax) || other.totalTax == totalTax)&&(identical(other.contractValue, contractValue) || other.contractValue == contractValue)&&(identical(other.status, status) || other.status == status)&&(identical(other.signatureStatus, signatureStatus) || other.signatureStatus == signatureStatus)&&(identical(other.generatedDocumentPath, generatedDocumentPath) || other.generatedDocumentPath == generatedDocumentPath)&&(identical(other.internalNotes, internalNotes) || other.internalNotes == internalNotes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,contractNumber,contractType,secondPartyName,startDate,endDate,financialPeriodEnd,const DeepCollectionEquality().hash(services),subtotal,totalDiscount,totalTax,contractValue,status,signatureStatus,generatedDocumentPath,internalNotes);

@override
String toString() {
  return 'ClientContract(id: $id, contractNumber: $contractNumber, contractType: $contractType, secondPartyName: $secondPartyName, startDate: $startDate, endDate: $endDate, financialPeriodEnd: $financialPeriodEnd, services: $services, subtotal: $subtotal, totalDiscount: $totalDiscount, totalTax: $totalTax, contractValue: $contractValue, status: $status, signatureStatus: $signatureStatus, generatedDocumentPath: $generatedDocumentPath, internalNotes: $internalNotes)';
}


}

/// @nodoc
abstract mixin class $ClientContractCopyWith<$Res>  {
  factory $ClientContractCopyWith(ClientContract value, $Res Function(ClientContract) _then) = _$ClientContractCopyWithImpl;
@useResult
$Res call({
 String id, String contractNumber, String contractType, String secondPartyName, DateTime startDate, DateTime endDate, DateTime financialPeriodEnd, List<ContractService> services, double subtotal, double totalDiscount, double totalTax, double contractValue, String status, String signatureStatus, String? generatedDocumentPath, String? internalNotes
});




}
/// @nodoc
class _$ClientContractCopyWithImpl<$Res>
    implements $ClientContractCopyWith<$Res> {
  _$ClientContractCopyWithImpl(this._self, this._then);

  final ClientContract _self;
  final $Res Function(ClientContract) _then;

/// Create a copy of ClientContract
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? contractNumber = null,Object? contractType = null,Object? secondPartyName = null,Object? startDate = null,Object? endDate = null,Object? financialPeriodEnd = null,Object? services = null,Object? subtotal = null,Object? totalDiscount = null,Object? totalTax = null,Object? contractValue = null,Object? status = null,Object? signatureStatus = null,Object? generatedDocumentPath = freezed,Object? internalNotes = freezed,}) {
  return _then(ClientContract(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,contractNumber: null == contractNumber ? _self.contractNumber : contractNumber // ignore: cast_nullable_to_non_nullable
as String,contractType: null == contractType ? _self.contractType : contractType // ignore: cast_nullable_to_non_nullable
as String,secondPartyName: null == secondPartyName ? _self.secondPartyName : secondPartyName // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,financialPeriodEnd: null == financialPeriodEnd ? _self.financialPeriodEnd : financialPeriodEnd // ignore: cast_nullable_to_non_nullable
as DateTime,services: null == services ? _self.services : services // ignore: cast_nullable_to_non_nullable
as List<ContractService>,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,totalDiscount: null == totalDiscount ? _self.totalDiscount : totalDiscount // ignore: cast_nullable_to_non_nullable
as double,totalTax: null == totalTax ? _self.totalTax : totalTax // ignore: cast_nullable_to_non_nullable
as double,contractValue: null == contractValue ? _self.contractValue : contractValue // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,signatureStatus: null == signatureStatus ? _self.signatureStatus : signatureStatus // ignore: cast_nullable_to_non_nullable
as String,generatedDocumentPath: freezed == generatedDocumentPath ? _self.generatedDocumentPath : generatedDocumentPath // ignore: cast_nullable_to_non_nullable
as String?,internalNotes: freezed == internalNotes ? _self.internalNotes : internalNotes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ClientContract].
extension ClientContractPatterns on ClientContract {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClientContract value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClientContract() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClientContract value)  $default,){
final _that = this;
switch (_that) {
case _ClientContract():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClientContract value)?  $default,){
final _that = this;
switch (_that) {
case _ClientContract() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String contractNumber,  String contractType,  String secondPartyName,  DateTime startDate,  DateTime endDate,  DateTime financialPeriodEnd,  List<ContractService> services,  double subtotal,  double totalDiscount,  double totalTax,  double contractValue,  String status,  String signatureStatus,  String? generatedDocumentPath,  String? internalNotes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClientContract() when $default != null:
return $default(_that.id,_that.contractNumber,_that.contractType,_that.secondPartyName,_that.startDate,_that.endDate,_that.financialPeriodEnd,_that.services,_that.subtotal,_that.totalDiscount,_that.totalTax,_that.contractValue,_that.status,_that.signatureStatus,_that.generatedDocumentPath,_that.internalNotes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String contractNumber,  String contractType,  String secondPartyName,  DateTime startDate,  DateTime endDate,  DateTime financialPeriodEnd,  List<ContractService> services,  double subtotal,  double totalDiscount,  double totalTax,  double contractValue,  String status,  String signatureStatus,  String? generatedDocumentPath,  String? internalNotes)  $default,) {final _that = this;
switch (_that) {
case _ClientContract():
return $default(_that.id,_that.contractNumber,_that.contractType,_that.secondPartyName,_that.startDate,_that.endDate,_that.financialPeriodEnd,_that.services,_that.subtotal,_that.totalDiscount,_that.totalTax,_that.contractValue,_that.status,_that.signatureStatus,_that.generatedDocumentPath,_that.internalNotes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String contractNumber,  String contractType,  String secondPartyName,  DateTime startDate,  DateTime endDate,  DateTime financialPeriodEnd,  List<ContractService> services,  double subtotal,  double totalDiscount,  double totalTax,  double contractValue,  String status,  String signatureStatus,  String? generatedDocumentPath,  String? internalNotes)?  $default,) {final _that = this;
switch (_that) {
case _ClientContract() when $default != null:
return $default(_that.id,_that.contractNumber,_that.contractType,_that.secondPartyName,_that.startDate,_that.endDate,_that.financialPeriodEnd,_that.services,_that.subtotal,_that.totalDiscount,_that.totalTax,_that.contractValue,_that.status,_that.signatureStatus,_that.generatedDocumentPath,_that.internalNotes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClientContract implements ClientContract {
  const _ClientContract({required this.id, required this.contractNumber, required this.contractType, required this.secondPartyName, required this.startDate, required this.endDate, required this.financialPeriodEnd,  List<ContractService> services = const [], required this.subtotal, required this.totalDiscount, required this.totalTax, required this.contractValue, required this.status, required this.signatureStatus, this.generatedDocumentPath, this.internalNotes}): _services = services;
  factory _ClientContract.fromJson(Map<String, dynamic> json) => _$ClientContractFromJson(json);

@override final  String id;
@override final  String contractNumber;
@override final  String contractType;
@override final  String secondPartyName;
@override final  DateTime startDate;
@override final  DateTime endDate;
@override final  DateTime financialPeriodEnd;
 final  List<ContractService> _services;
@override@JsonKey() List<ContractService> get services {
  if (_services is EqualUnmodifiableListView) return _services;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_services);
}

@override final  double subtotal;
@override final  double totalDiscount;
@override final  double totalTax;
@override final  double contractValue;
@override final  String status;
@override final  String signatureStatus;
@override final  String? generatedDocumentPath;
@override final  String? internalNotes;

/// Create a copy of ClientContract
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClientContractCopyWith<_ClientContract> get copyWith => __$ClientContractCopyWithImpl<_ClientContract>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClientContractToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClientContract&&(identical(other.id, id) || other.id == id)&&(identical(other.contractNumber, contractNumber) || other.contractNumber == contractNumber)&&(identical(other.contractType, contractType) || other.contractType == contractType)&&(identical(other.secondPartyName, secondPartyName) || other.secondPartyName == secondPartyName)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.financialPeriodEnd, financialPeriodEnd) || other.financialPeriodEnd == financialPeriodEnd)&&const DeepCollectionEquality().equals(other._services, _services)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.totalDiscount, totalDiscount) || other.totalDiscount == totalDiscount)&&(identical(other.totalTax, totalTax) || other.totalTax == totalTax)&&(identical(other.contractValue, contractValue) || other.contractValue == contractValue)&&(identical(other.status, status) || other.status == status)&&(identical(other.signatureStatus, signatureStatus) || other.signatureStatus == signatureStatus)&&(identical(other.generatedDocumentPath, generatedDocumentPath) || other.generatedDocumentPath == generatedDocumentPath)&&(identical(other.internalNotes, internalNotes) || other.internalNotes == internalNotes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,contractNumber,contractType,secondPartyName,startDate,endDate,financialPeriodEnd,const DeepCollectionEquality().hash(_services),subtotal,totalDiscount,totalTax,contractValue,status,signatureStatus,generatedDocumentPath,internalNotes);

@override
String toString() {
  return 'ClientContract(id: $id, contractNumber: $contractNumber, contractType: $contractType, secondPartyName: $secondPartyName, startDate: $startDate, endDate: $endDate, financialPeriodEnd: $financialPeriodEnd, services: $services, subtotal: $subtotal, totalDiscount: $totalDiscount, totalTax: $totalTax, contractValue: $contractValue, status: $status, signatureStatus: $signatureStatus, generatedDocumentPath: $generatedDocumentPath, internalNotes: $internalNotes)';
}


}

/// @nodoc
abstract mixin class _$ClientContractCopyWith<$Res> implements $ClientContractCopyWith<$Res> {
  factory _$ClientContractCopyWith(_ClientContract value, $Res Function(_ClientContract) _then) = __$ClientContractCopyWithImpl;
@override @useResult
$Res call({
 String id, String contractNumber, String contractType, String secondPartyName, DateTime startDate, DateTime endDate, DateTime financialPeriodEnd, List<ContractService> services, double subtotal, double totalDiscount, double totalTax, double contractValue, String status, String signatureStatus, String? generatedDocumentPath, String? internalNotes
});




}
/// @nodoc
class __$ClientContractCopyWithImpl<$Res>
    implements _$ClientContractCopyWith<$Res> {
  __$ClientContractCopyWithImpl(this._self, this._then);

  final _ClientContract _self;
  final $Res Function(_ClientContract) _then;

/// Create a copy of ClientContract
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? contractNumber = null,Object? contractType = null,Object? secondPartyName = null,Object? startDate = null,Object? endDate = null,Object? financialPeriodEnd = null,Object? services = null,Object? subtotal = null,Object? totalDiscount = null,Object? totalTax = null,Object? contractValue = null,Object? status = null,Object? signatureStatus = null,Object? generatedDocumentPath = freezed,Object? internalNotes = freezed,}) {
  return _then(_ClientContract(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,contractNumber: null == contractNumber ? _self.contractNumber : contractNumber // ignore: cast_nullable_to_non_nullable
as String,contractType: null == contractType ? _self.contractType : contractType // ignore: cast_nullable_to_non_nullable
as String,secondPartyName: null == secondPartyName ? _self.secondPartyName : secondPartyName // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,financialPeriodEnd: null == financialPeriodEnd ? _self.financialPeriodEnd : financialPeriodEnd // ignore: cast_nullable_to_non_nullable
as DateTime,services: null == services ? _self._services : services // ignore: cast_nullable_to_non_nullable
as List<ContractService>,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,totalDiscount: null == totalDiscount ? _self.totalDiscount : totalDiscount // ignore: cast_nullable_to_non_nullable
as double,totalTax: null == totalTax ? _self.totalTax : totalTax // ignore: cast_nullable_to_non_nullable
as double,contractValue: null == contractValue ? _self.contractValue : contractValue // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,signatureStatus: null == signatureStatus ? _self.signatureStatus : signatureStatus // ignore: cast_nullable_to_non_nullable
as String,generatedDocumentPath: freezed == generatedDocumentPath ? _self.generatedDocumentPath : generatedDocumentPath // ignore: cast_nullable_to_non_nullable
as String?,internalNotes: freezed == internalNotes ? _self.internalNotes : internalNotes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ClientBillingSettings {

 String get billingType; String get paymentTerms; double get creditLimit; String get currency;
/// Create a copy of ClientBillingSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClientBillingSettingsCopyWith<ClientBillingSettings> get copyWith => _$ClientBillingSettingsCopyWithImpl<ClientBillingSettings>(this as ClientBillingSettings, _$identity);

  /// Serializes this ClientBillingSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClientBillingSettings&&(identical(other.billingType, billingType) || other.billingType == billingType)&&(identical(other.paymentTerms, paymentTerms) || other.paymentTerms == paymentTerms)&&(identical(other.creditLimit, creditLimit) || other.creditLimit == creditLimit)&&(identical(other.currency, currency) || other.currency == currency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,billingType,paymentTerms,creditLimit,currency);

@override
String toString() {
  return 'ClientBillingSettings(billingType: $billingType, paymentTerms: $paymentTerms, creditLimit: $creditLimit, currency: $currency)';
}


}

/// @nodoc
abstract mixin class $ClientBillingSettingsCopyWith<$Res>  {
  factory $ClientBillingSettingsCopyWith(ClientBillingSettings value, $Res Function(ClientBillingSettings) _then) = _$ClientBillingSettingsCopyWithImpl;
@useResult
$Res call({
 String billingType, String paymentTerms, double creditLimit, String currency
});




}
/// @nodoc
class _$ClientBillingSettingsCopyWithImpl<$Res>
    implements $ClientBillingSettingsCopyWith<$Res> {
  _$ClientBillingSettingsCopyWithImpl(this._self, this._then);

  final ClientBillingSettings _self;
  final $Res Function(ClientBillingSettings) _then;

/// Create a copy of ClientBillingSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? billingType = null,Object? paymentTerms = null,Object? creditLimit = null,Object? currency = null,}) {
  return _then(ClientBillingSettings(
billingType: null == billingType ? _self.billingType : billingType // ignore: cast_nullable_to_non_nullable
as String,paymentTerms: null == paymentTerms ? _self.paymentTerms : paymentTerms // ignore: cast_nullable_to_non_nullable
as String,creditLimit: null == creditLimit ? _self.creditLimit : creditLimit // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ClientBillingSettings].
extension ClientBillingSettingsPatterns on ClientBillingSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClientBillingSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClientBillingSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClientBillingSettings value)  $default,){
final _that = this;
switch (_that) {
case _ClientBillingSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClientBillingSettings value)?  $default,){
final _that = this;
switch (_that) {
case _ClientBillingSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String billingType,  String paymentTerms,  double creditLimit,  String currency)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClientBillingSettings() when $default != null:
return $default(_that.billingType,_that.paymentTerms,_that.creditLimit,_that.currency);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String billingType,  String paymentTerms,  double creditLimit,  String currency)  $default,) {final _that = this;
switch (_that) {
case _ClientBillingSettings():
return $default(_that.billingType,_that.paymentTerms,_that.creditLimit,_that.currency);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String billingType,  String paymentTerms,  double creditLimit,  String currency)?  $default,) {final _that = this;
switch (_that) {
case _ClientBillingSettings() when $default != null:
return $default(_that.billingType,_that.paymentTerms,_that.creditLimit,_that.currency);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClientBillingSettings implements ClientBillingSettings {
  const _ClientBillingSettings({required this.billingType, required this.paymentTerms, required this.creditLimit, required this.currency});
  factory _ClientBillingSettings.fromJson(Map<String, dynamic> json) => _$ClientBillingSettingsFromJson(json);

@override final  String billingType;
@override final  String paymentTerms;
@override final  double creditLimit;
@override final  String currency;

/// Create a copy of ClientBillingSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClientBillingSettingsCopyWith<_ClientBillingSettings> get copyWith => __$ClientBillingSettingsCopyWithImpl<_ClientBillingSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClientBillingSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClientBillingSettings&&(identical(other.billingType, billingType) || other.billingType == billingType)&&(identical(other.paymentTerms, paymentTerms) || other.paymentTerms == paymentTerms)&&(identical(other.creditLimit, creditLimit) || other.creditLimit == creditLimit)&&(identical(other.currency, currency) || other.currency == currency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,billingType,paymentTerms,creditLimit,currency);

@override
String toString() {
  return 'ClientBillingSettings(billingType: $billingType, paymentTerms: $paymentTerms, creditLimit: $creditLimit, currency: $currency)';
}


}

/// @nodoc
abstract mixin class _$ClientBillingSettingsCopyWith<$Res> implements $ClientBillingSettingsCopyWith<$Res> {
  factory _$ClientBillingSettingsCopyWith(_ClientBillingSettings value, $Res Function(_ClientBillingSettings) _then) = __$ClientBillingSettingsCopyWithImpl;
@override @useResult
$Res call({
 String billingType, String paymentTerms, double creditLimit, String currency
});




}
/// @nodoc
class __$ClientBillingSettingsCopyWithImpl<$Res>
    implements _$ClientBillingSettingsCopyWith<$Res> {
  __$ClientBillingSettingsCopyWithImpl(this._self, this._then);

  final _ClientBillingSettings _self;
  final $Res Function(_ClientBillingSettings) _then;

/// Create a copy of ClientBillingSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? billingType = null,Object? paymentTerms = null,Object? creditLimit = null,Object? currency = null,}) {
  return _then(_ClientBillingSettings(
billingType: null == billingType ? _self.billingType : billingType // ignore: cast_nullable_to_non_nullable
as String,paymentTerms: null == paymentTerms ? _self.paymentTerms : paymentTerms // ignore: cast_nullable_to_non_nullable
as String,creditLimit: null == creditLimit ? _self.creditLimit : creditLimit // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ClientFinancialProfile {

 double get annualRevenue; int get employeeCount; int get numberOfBranches; String get companySize;
/// Create a copy of ClientFinancialProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClientFinancialProfileCopyWith<ClientFinancialProfile> get copyWith => _$ClientFinancialProfileCopyWithImpl<ClientFinancialProfile>(this as ClientFinancialProfile, _$identity);

  /// Serializes this ClientFinancialProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClientFinancialProfile&&(identical(other.annualRevenue, annualRevenue) || other.annualRevenue == annualRevenue)&&(identical(other.employeeCount, employeeCount) || other.employeeCount == employeeCount)&&(identical(other.numberOfBranches, numberOfBranches) || other.numberOfBranches == numberOfBranches)&&(identical(other.companySize, companySize) || other.companySize == companySize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,annualRevenue,employeeCount,numberOfBranches,companySize);

@override
String toString() {
  return 'ClientFinancialProfile(annualRevenue: $annualRevenue, employeeCount: $employeeCount, numberOfBranches: $numberOfBranches, companySize: $companySize)';
}


}

/// @nodoc
abstract mixin class $ClientFinancialProfileCopyWith<$Res>  {
  factory $ClientFinancialProfileCopyWith(ClientFinancialProfile value, $Res Function(ClientFinancialProfile) _then) = _$ClientFinancialProfileCopyWithImpl;
@useResult
$Res call({
 double annualRevenue, int employeeCount, int numberOfBranches, String companySize
});




}
/// @nodoc
class _$ClientFinancialProfileCopyWithImpl<$Res>
    implements $ClientFinancialProfileCopyWith<$Res> {
  _$ClientFinancialProfileCopyWithImpl(this._self, this._then);

  final ClientFinancialProfile _self;
  final $Res Function(ClientFinancialProfile) _then;

/// Create a copy of ClientFinancialProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? annualRevenue = null,Object? employeeCount = null,Object? numberOfBranches = null,Object? companySize = null,}) {
  return _then(ClientFinancialProfile(
annualRevenue: null == annualRevenue ? _self.annualRevenue : annualRevenue // ignore: cast_nullable_to_non_nullable
as double,employeeCount: null == employeeCount ? _self.employeeCount : employeeCount // ignore: cast_nullable_to_non_nullable
as int,numberOfBranches: null == numberOfBranches ? _self.numberOfBranches : numberOfBranches // ignore: cast_nullable_to_non_nullable
as int,companySize: null == companySize ? _self.companySize : companySize // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ClientFinancialProfile].
extension ClientFinancialProfilePatterns on ClientFinancialProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClientFinancialProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClientFinancialProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClientFinancialProfile value)  $default,){
final _that = this;
switch (_that) {
case _ClientFinancialProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClientFinancialProfile value)?  $default,){
final _that = this;
switch (_that) {
case _ClientFinancialProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double annualRevenue,  int employeeCount,  int numberOfBranches,  String companySize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClientFinancialProfile() when $default != null:
return $default(_that.annualRevenue,_that.employeeCount,_that.numberOfBranches,_that.companySize);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double annualRevenue,  int employeeCount,  int numberOfBranches,  String companySize)  $default,) {final _that = this;
switch (_that) {
case _ClientFinancialProfile():
return $default(_that.annualRevenue,_that.employeeCount,_that.numberOfBranches,_that.companySize);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double annualRevenue,  int employeeCount,  int numberOfBranches,  String companySize)?  $default,) {final _that = this;
switch (_that) {
case _ClientFinancialProfile() when $default != null:
return $default(_that.annualRevenue,_that.employeeCount,_that.numberOfBranches,_that.companySize);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClientFinancialProfile implements ClientFinancialProfile {
  const _ClientFinancialProfile({required this.annualRevenue, required this.employeeCount, required this.numberOfBranches, required this.companySize});
  factory _ClientFinancialProfile.fromJson(Map<String, dynamic> json) => _$ClientFinancialProfileFromJson(json);

@override final  double annualRevenue;
@override final  int employeeCount;
@override final  int numberOfBranches;
@override final  String companySize;

/// Create a copy of ClientFinancialProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClientFinancialProfileCopyWith<_ClientFinancialProfile> get copyWith => __$ClientFinancialProfileCopyWithImpl<_ClientFinancialProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClientFinancialProfileToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClientFinancialProfile&&(identical(other.annualRevenue, annualRevenue) || other.annualRevenue == annualRevenue)&&(identical(other.employeeCount, employeeCount) || other.employeeCount == employeeCount)&&(identical(other.numberOfBranches, numberOfBranches) || other.numberOfBranches == numberOfBranches)&&(identical(other.companySize, companySize) || other.companySize == companySize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,annualRevenue,employeeCount,numberOfBranches,companySize);

@override
String toString() {
  return 'ClientFinancialProfile(annualRevenue: $annualRevenue, employeeCount: $employeeCount, numberOfBranches: $numberOfBranches, companySize: $companySize)';
}


}

/// @nodoc
abstract mixin class _$ClientFinancialProfileCopyWith<$Res> implements $ClientFinancialProfileCopyWith<$Res> {
  factory _$ClientFinancialProfileCopyWith(_ClientFinancialProfile value, $Res Function(_ClientFinancialProfile) _then) = __$ClientFinancialProfileCopyWithImpl;
@override @useResult
$Res call({
 double annualRevenue, int employeeCount, int numberOfBranches, String companySize
});




}
/// @nodoc
class __$ClientFinancialProfileCopyWithImpl<$Res>
    implements _$ClientFinancialProfileCopyWith<$Res> {
  __$ClientFinancialProfileCopyWithImpl(this._self, this._then);

  final _ClientFinancialProfile _self;
  final $Res Function(_ClientFinancialProfile) _then;

/// Create a copy of ClientFinancialProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? annualRevenue = null,Object? employeeCount = null,Object? numberOfBranches = null,Object? companySize = null,}) {
  return _then(_ClientFinancialProfile(
annualRevenue: null == annualRevenue ? _self.annualRevenue : annualRevenue // ignore: cast_nullable_to_non_nullable
as double,employeeCount: null == employeeCount ? _self.employeeCount : employeeCount // ignore: cast_nullable_to_non_nullable
as int,numberOfBranches: null == numberOfBranches ? _self.numberOfBranches : numberOfBranches // ignore: cast_nullable_to_non_nullable
as int,companySize: null == companySize ? _self.companySize : companySize // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ClientRiskProfile {

 String get riskLevel; List<String> get riskFactors; String? get complianceNotes; String? get legalCases;
/// Create a copy of ClientRiskProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClientRiskProfileCopyWith<ClientRiskProfile> get copyWith => _$ClientRiskProfileCopyWithImpl<ClientRiskProfile>(this as ClientRiskProfile, _$identity);

  /// Serializes this ClientRiskProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClientRiskProfile&&(identical(other.riskLevel, riskLevel) || other.riskLevel == riskLevel)&&const DeepCollectionEquality().equals(other.riskFactors, riskFactors)&&(identical(other.complianceNotes, complianceNotes) || other.complianceNotes == complianceNotes)&&(identical(other.legalCases, legalCases) || other.legalCases == legalCases));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,riskLevel,const DeepCollectionEquality().hash(riskFactors),complianceNotes,legalCases);

@override
String toString() {
  return 'ClientRiskProfile(riskLevel: $riskLevel, riskFactors: $riskFactors, complianceNotes: $complianceNotes, legalCases: $legalCases)';
}


}

/// @nodoc
abstract mixin class $ClientRiskProfileCopyWith<$Res>  {
  factory $ClientRiskProfileCopyWith(ClientRiskProfile value, $Res Function(ClientRiskProfile) _then) = _$ClientRiskProfileCopyWithImpl;
@useResult
$Res call({
 String riskLevel, List<String> riskFactors, String? complianceNotes, String? legalCases
});




}
/// @nodoc
class _$ClientRiskProfileCopyWithImpl<$Res>
    implements $ClientRiskProfileCopyWith<$Res> {
  _$ClientRiskProfileCopyWithImpl(this._self, this._then);

  final ClientRiskProfile _self;
  final $Res Function(ClientRiskProfile) _then;

/// Create a copy of ClientRiskProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? riskLevel = null,Object? riskFactors = null,Object? complianceNotes = freezed,Object? legalCases = freezed,}) {
  return _then(ClientRiskProfile(
riskLevel: null == riskLevel ? _self.riskLevel : riskLevel // ignore: cast_nullable_to_non_nullable
as String,riskFactors: null == riskFactors ? _self.riskFactors : riskFactors // ignore: cast_nullable_to_non_nullable
as List<String>,complianceNotes: freezed == complianceNotes ? _self.complianceNotes : complianceNotes // ignore: cast_nullable_to_non_nullable
as String?,legalCases: freezed == legalCases ? _self.legalCases : legalCases // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ClientRiskProfile].
extension ClientRiskProfilePatterns on ClientRiskProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClientRiskProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClientRiskProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClientRiskProfile value)  $default,){
final _that = this;
switch (_that) {
case _ClientRiskProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClientRiskProfile value)?  $default,){
final _that = this;
switch (_that) {
case _ClientRiskProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String riskLevel,  List<String> riskFactors,  String? complianceNotes,  String? legalCases)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClientRiskProfile() when $default != null:
return $default(_that.riskLevel,_that.riskFactors,_that.complianceNotes,_that.legalCases);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String riskLevel,  List<String> riskFactors,  String? complianceNotes,  String? legalCases)  $default,) {final _that = this;
switch (_that) {
case _ClientRiskProfile():
return $default(_that.riskLevel,_that.riskFactors,_that.complianceNotes,_that.legalCases);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String riskLevel,  List<String> riskFactors,  String? complianceNotes,  String? legalCases)?  $default,) {final _that = this;
switch (_that) {
case _ClientRiskProfile() when $default != null:
return $default(_that.riskLevel,_that.riskFactors,_that.complianceNotes,_that.legalCases);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClientRiskProfile implements ClientRiskProfile {
  const _ClientRiskProfile({required this.riskLevel, required  List<String> riskFactors, this.complianceNotes, this.legalCases}): _riskFactors = riskFactors;
  factory _ClientRiskProfile.fromJson(Map<String, dynamic> json) => _$ClientRiskProfileFromJson(json);

@override final  String riskLevel;
 final  List<String> _riskFactors;
@override List<String> get riskFactors {
  if (_riskFactors is EqualUnmodifiableListView) return _riskFactors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_riskFactors);
}

@override final  String? complianceNotes;
@override final  String? legalCases;

/// Create a copy of ClientRiskProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClientRiskProfileCopyWith<_ClientRiskProfile> get copyWith => __$ClientRiskProfileCopyWithImpl<_ClientRiskProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClientRiskProfileToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClientRiskProfile&&(identical(other.riskLevel, riskLevel) || other.riskLevel == riskLevel)&&const DeepCollectionEquality().equals(other._riskFactors, _riskFactors)&&(identical(other.complianceNotes, complianceNotes) || other.complianceNotes == complianceNotes)&&(identical(other.legalCases, legalCases) || other.legalCases == legalCases));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,riskLevel,const DeepCollectionEquality().hash(_riskFactors),complianceNotes,legalCases);

@override
String toString() {
  return 'ClientRiskProfile(riskLevel: $riskLevel, riskFactors: $riskFactors, complianceNotes: $complianceNotes, legalCases: $legalCases)';
}


}

/// @nodoc
abstract mixin class _$ClientRiskProfileCopyWith<$Res> implements $ClientRiskProfileCopyWith<$Res> {
  factory _$ClientRiskProfileCopyWith(_ClientRiskProfile value, $Res Function(_ClientRiskProfile) _then) = __$ClientRiskProfileCopyWithImpl;
@override @useResult
$Res call({
 String riskLevel, List<String> riskFactors, String? complianceNotes, String? legalCases
});




}
/// @nodoc
class __$ClientRiskProfileCopyWithImpl<$Res>
    implements _$ClientRiskProfileCopyWith<$Res> {
  __$ClientRiskProfileCopyWithImpl(this._self, this._then);

  final _ClientRiskProfile _self;
  final $Res Function(_ClientRiskProfile) _then;

/// Create a copy of ClientRiskProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? riskLevel = null,Object? riskFactors = null,Object? complianceNotes = freezed,Object? legalCases = freezed,}) {
  return _then(_ClientRiskProfile(
riskLevel: null == riskLevel ? _self.riskLevel : riskLevel // ignore: cast_nullable_to_non_nullable
as String,riskFactors: null == riskFactors ? _self._riskFactors : riskFactors // ignore: cast_nullable_to_non_nullable
as List<String>,complianceNotes: freezed == complianceNotes ? _self.complianceNotes : complianceNotes // ignore: cast_nullable_to_non_nullable
as String?,legalCases: freezed == legalCases ? _self.legalCases : legalCases // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ClientInternalNote {

 String get id; String get authorId; String get note; DateTime get createdAt;
/// Create a copy of ClientInternalNote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClientInternalNoteCopyWith<ClientInternalNote> get copyWith => _$ClientInternalNoteCopyWithImpl<ClientInternalNote>(this as ClientInternalNote, _$identity);

  /// Serializes this ClientInternalNote to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClientInternalNote&&(identical(other.id, id) || other.id == id)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,authorId,note,createdAt);

@override
String toString() {
  return 'ClientInternalNote(id: $id, authorId: $authorId, note: $note, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $ClientInternalNoteCopyWith<$Res>  {
  factory $ClientInternalNoteCopyWith(ClientInternalNote value, $Res Function(ClientInternalNote) _then) = _$ClientInternalNoteCopyWithImpl;
@useResult
$Res call({
 String id, String authorId, String note, DateTime createdAt
});




}
/// @nodoc
class _$ClientInternalNoteCopyWithImpl<$Res>
    implements $ClientInternalNoteCopyWith<$Res> {
  _$ClientInternalNoteCopyWithImpl(this._self, this._then);

  final ClientInternalNote _self;
  final $Res Function(ClientInternalNote) _then;

/// Create a copy of ClientInternalNote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? authorId = null,Object? note = null,Object? createdAt = null,}) {
  return _then(ClientInternalNote(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ClientInternalNote].
extension ClientInternalNotePatterns on ClientInternalNote {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClientInternalNote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClientInternalNote() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClientInternalNote value)  $default,){
final _that = this;
switch (_that) {
case _ClientInternalNote():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClientInternalNote value)?  $default,){
final _that = this;
switch (_that) {
case _ClientInternalNote() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String authorId,  String note,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClientInternalNote() when $default != null:
return $default(_that.id,_that.authorId,_that.note,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String authorId,  String note,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _ClientInternalNote():
return $default(_that.id,_that.authorId,_that.note,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String authorId,  String note,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _ClientInternalNote() when $default != null:
return $default(_that.id,_that.authorId,_that.note,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClientInternalNote implements ClientInternalNote {
  const _ClientInternalNote({required this.id, required this.authorId, required this.note, required this.createdAt});
  factory _ClientInternalNote.fromJson(Map<String, dynamic> json) => _$ClientInternalNoteFromJson(json);

@override final  String id;
@override final  String authorId;
@override final  String note;
@override final  DateTime createdAt;

/// Create a copy of ClientInternalNote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClientInternalNoteCopyWith<_ClientInternalNote> get copyWith => __$ClientInternalNoteCopyWithImpl<_ClientInternalNote>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClientInternalNoteToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClientInternalNote&&(identical(other.id, id) || other.id == id)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,authorId,note,createdAt);

@override
String toString() {
  return 'ClientInternalNote(id: $id, authorId: $authorId, note: $note, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ClientInternalNoteCopyWith<$Res> implements $ClientInternalNoteCopyWith<$Res> {
  factory _$ClientInternalNoteCopyWith(_ClientInternalNote value, $Res Function(_ClientInternalNote) _then) = __$ClientInternalNoteCopyWithImpl;
@override @useResult
$Res call({
 String id, String authorId, String note, DateTime createdAt
});




}
/// @nodoc
class __$ClientInternalNoteCopyWithImpl<$Res>
    implements _$ClientInternalNoteCopyWith<$Res> {
  __$ClientInternalNoteCopyWithImpl(this._self, this._then);

  final _ClientInternalNote _self;
  final $Res Function(_ClientInternalNote) _then;

/// Create a copy of ClientInternalNote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? authorId = null,Object? note = null,Object? createdAt = null,}) {
  return _then(_ClientInternalNote(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$ClientDocument {

 String get id; String get documentNumber; String get documentName; String get category; DateTime get issueDate; DateTime? get expiryDate; String get version; String get status; String get attachmentPath;
/// Create a copy of ClientDocument
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClientDocumentCopyWith<ClientDocument> get copyWith => _$ClientDocumentCopyWithImpl<ClientDocument>(this as ClientDocument, _$identity);

  /// Serializes this ClientDocument to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClientDocument&&(identical(other.id, id) || other.id == id)&&(identical(other.documentNumber, documentNumber) || other.documentNumber == documentNumber)&&(identical(other.documentName, documentName) || other.documentName == documentName)&&(identical(other.category, category) || other.category == category)&&(identical(other.issueDate, issueDate) || other.issueDate == issueDate)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.version, version) || other.version == version)&&(identical(other.status, status) || other.status == status)&&(identical(other.attachmentPath, attachmentPath) || other.attachmentPath == attachmentPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,documentNumber,documentName,category,issueDate,expiryDate,version,status,attachmentPath);

@override
String toString() {
  return 'ClientDocument(id: $id, documentNumber: $documentNumber, documentName: $documentName, category: $category, issueDate: $issueDate, expiryDate: $expiryDate, version: $version, status: $status, attachmentPath: $attachmentPath)';
}


}

/// @nodoc
abstract mixin class $ClientDocumentCopyWith<$Res>  {
  factory $ClientDocumentCopyWith(ClientDocument value, $Res Function(ClientDocument) _then) = _$ClientDocumentCopyWithImpl;
@useResult
$Res call({
 String id, String documentNumber, String documentName, String category, DateTime issueDate, DateTime? expiryDate, String version, String status, String attachmentPath
});




}
/// @nodoc
class _$ClientDocumentCopyWithImpl<$Res>
    implements $ClientDocumentCopyWith<$Res> {
  _$ClientDocumentCopyWithImpl(this._self, this._then);

  final ClientDocument _self;
  final $Res Function(ClientDocument) _then;

/// Create a copy of ClientDocument
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? documentNumber = null,Object? documentName = null,Object? category = null,Object? issueDate = null,Object? expiryDate = freezed,Object? version = null,Object? status = null,Object? attachmentPath = null,}) {
  return _then(ClientDocument(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,documentNumber: null == documentNumber ? _self.documentNumber : documentNumber // ignore: cast_nullable_to_non_nullable
as String,documentName: null == documentName ? _self.documentName : documentName // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,issueDate: null == issueDate ? _self.issueDate : issueDate // ignore: cast_nullable_to_non_nullable
as DateTime,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,attachmentPath: null == attachmentPath ? _self.attachmentPath : attachmentPath // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ClientDocument].
extension ClientDocumentPatterns on ClientDocument {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClientDocument value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClientDocument() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClientDocument value)  $default,){
final _that = this;
switch (_that) {
case _ClientDocument():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClientDocument value)?  $default,){
final _that = this;
switch (_that) {
case _ClientDocument() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String documentNumber,  String documentName,  String category,  DateTime issueDate,  DateTime? expiryDate,  String version,  String status,  String attachmentPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClientDocument() when $default != null:
return $default(_that.id,_that.documentNumber,_that.documentName,_that.category,_that.issueDate,_that.expiryDate,_that.version,_that.status,_that.attachmentPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String documentNumber,  String documentName,  String category,  DateTime issueDate,  DateTime? expiryDate,  String version,  String status,  String attachmentPath)  $default,) {final _that = this;
switch (_that) {
case _ClientDocument():
return $default(_that.id,_that.documentNumber,_that.documentName,_that.category,_that.issueDate,_that.expiryDate,_that.version,_that.status,_that.attachmentPath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String documentNumber,  String documentName,  String category,  DateTime issueDate,  DateTime? expiryDate,  String version,  String status,  String attachmentPath)?  $default,) {final _that = this;
switch (_that) {
case _ClientDocument() when $default != null:
return $default(_that.id,_that.documentNumber,_that.documentName,_that.category,_that.issueDate,_that.expiryDate,_that.version,_that.status,_that.attachmentPath);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClientDocument implements ClientDocument {
  const _ClientDocument({required this.id, required this.documentNumber, required this.documentName, required this.category, required this.issueDate, this.expiryDate, required this.version, required this.status, required this.attachmentPath});
  factory _ClientDocument.fromJson(Map<String, dynamic> json) => _$ClientDocumentFromJson(json);

@override final  String id;
@override final  String documentNumber;
@override final  String documentName;
@override final  String category;
@override final  DateTime issueDate;
@override final  DateTime? expiryDate;
@override final  String version;
@override final  String status;
@override final  String attachmentPath;

/// Create a copy of ClientDocument
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClientDocumentCopyWith<_ClientDocument> get copyWith => __$ClientDocumentCopyWithImpl<_ClientDocument>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClientDocumentToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClientDocument&&(identical(other.id, id) || other.id == id)&&(identical(other.documentNumber, documentNumber) || other.documentNumber == documentNumber)&&(identical(other.documentName, documentName) || other.documentName == documentName)&&(identical(other.category, category) || other.category == category)&&(identical(other.issueDate, issueDate) || other.issueDate == issueDate)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.version, version) || other.version == version)&&(identical(other.status, status) || other.status == status)&&(identical(other.attachmentPath, attachmentPath) || other.attachmentPath == attachmentPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,documentNumber,documentName,category,issueDate,expiryDate,version,status,attachmentPath);

@override
String toString() {
  return 'ClientDocument(id: $id, documentNumber: $documentNumber, documentName: $documentName, category: $category, issueDate: $issueDate, expiryDate: $expiryDate, version: $version, status: $status, attachmentPath: $attachmentPath)';
}


}

/// @nodoc
abstract mixin class _$ClientDocumentCopyWith<$Res> implements $ClientDocumentCopyWith<$Res> {
  factory _$ClientDocumentCopyWith(_ClientDocument value, $Res Function(_ClientDocument) _then) = __$ClientDocumentCopyWithImpl;
@override @useResult
$Res call({
 String id, String documentNumber, String documentName, String category, DateTime issueDate, DateTime? expiryDate, String version, String status, String attachmentPath
});




}
/// @nodoc
class __$ClientDocumentCopyWithImpl<$Res>
    implements _$ClientDocumentCopyWith<$Res> {
  __$ClientDocumentCopyWithImpl(this._self, this._then);

  final _ClientDocument _self;
  final $Res Function(_ClientDocument) _then;

/// Create a copy of ClientDocument
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? documentNumber = null,Object? documentName = null,Object? category = null,Object? issueDate = null,Object? expiryDate = freezed,Object? version = null,Object? status = null,Object? attachmentPath = null,}) {
  return _then(_ClientDocument(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,documentNumber: null == documentNumber ? _self.documentNumber : documentNumber // ignore: cast_nullable_to_non_nullable
as String,documentName: null == documentName ? _self.documentName : documentName // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,issueDate: null == issueDate ? _self.issueDate : issueDate // ignore: cast_nullable_to_non_nullable
as DateTime,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,attachmentPath: null == attachmentPath ? _self.attachmentPath : attachmentPath // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
