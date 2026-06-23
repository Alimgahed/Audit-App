// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'purchasing_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SupplierMasterModel {

 String get id; String get name; String get category; String get contactPerson; String get phone; String get email; String get status;
/// Create a copy of SupplierMasterModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupplierMasterModelCopyWith<SupplierMasterModel> get copyWith => _$SupplierMasterModelCopyWithImpl<SupplierMasterModel>(this as SupplierMasterModel, _$identity);

  /// Serializes this SupplierMasterModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupplierMasterModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.contactPerson, contactPerson) || other.contactPerson == contactPerson)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,category,contactPerson,phone,email,status);

@override
String toString() {
  return 'SupplierMasterModel(id: $id, name: $name, category: $category, contactPerson: $contactPerson, phone: $phone, email: $email, status: $status)';
}


}

/// @nodoc
abstract mixin class $SupplierMasterModelCopyWith<$Res>  {
  factory $SupplierMasterModelCopyWith(SupplierMasterModel value, $Res Function(SupplierMasterModel) _then) = _$SupplierMasterModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String category, String contactPerson, String phone, String email, String status
});




}
/// @nodoc
class _$SupplierMasterModelCopyWithImpl<$Res>
    implements $SupplierMasterModelCopyWith<$Res> {
  _$SupplierMasterModelCopyWithImpl(this._self, this._then);

  final SupplierMasterModel _self;
  final $Res Function(SupplierMasterModel) _then;

/// Create a copy of SupplierMasterModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? category = null,Object? contactPerson = null,Object? phone = null,Object? email = null,Object? status = null,}) {
  return _then(SupplierMasterModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,contactPerson: null == contactPerson ? _self.contactPerson : contactPerson // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SupplierMasterModel].
extension SupplierMasterModelPatterns on SupplierMasterModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupplierMasterModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupplierMasterModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupplierMasterModel value)  $default,){
final _that = this;
switch (_that) {
case _SupplierMasterModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupplierMasterModel value)?  $default,){
final _that = this;
switch (_that) {
case _SupplierMasterModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String category,  String contactPerson,  String phone,  String email,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupplierMasterModel() when $default != null:
return $default(_that.id,_that.name,_that.category,_that.contactPerson,_that.phone,_that.email,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String category,  String contactPerson,  String phone,  String email,  String status)  $default,) {final _that = this;
switch (_that) {
case _SupplierMasterModel():
return $default(_that.id,_that.name,_that.category,_that.contactPerson,_that.phone,_that.email,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String category,  String contactPerson,  String phone,  String email,  String status)?  $default,) {final _that = this;
switch (_that) {
case _SupplierMasterModel() when $default != null:
return $default(_that.id,_that.name,_that.category,_that.contactPerson,_that.phone,_that.email,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SupplierMasterModel implements SupplierMasterModel {
  const _SupplierMasterModel({required this.id, required this.name, required this.category, required this.contactPerson, required this.phone, required this.email, required this.status});
  factory _SupplierMasterModel.fromJson(Map<String, dynamic> json) => _$SupplierMasterModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  String category;
@override final  String contactPerson;
@override final  String phone;
@override final  String email;
@override final  String status;

/// Create a copy of SupplierMasterModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupplierMasterModelCopyWith<_SupplierMasterModel> get copyWith => __$SupplierMasterModelCopyWithImpl<_SupplierMasterModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupplierMasterModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupplierMasterModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.contactPerson, contactPerson) || other.contactPerson == contactPerson)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,category,contactPerson,phone,email,status);

@override
String toString() {
  return 'SupplierMasterModel(id: $id, name: $name, category: $category, contactPerson: $contactPerson, phone: $phone, email: $email, status: $status)';
}


}

/// @nodoc
abstract mixin class _$SupplierMasterModelCopyWith<$Res> implements $SupplierMasterModelCopyWith<$Res> {
  factory _$SupplierMasterModelCopyWith(_SupplierMasterModel value, $Res Function(_SupplierMasterModel) _then) = __$SupplierMasterModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String category, String contactPerson, String phone, String email, String status
});




}
/// @nodoc
class __$SupplierMasterModelCopyWithImpl<$Res>
    implements _$SupplierMasterModelCopyWith<$Res> {
  __$SupplierMasterModelCopyWithImpl(this._self, this._then);

  final _SupplierMasterModel _self;
  final $Res Function(_SupplierMasterModel) _then;

/// Create a copy of SupplierMasterModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? category = null,Object? contactPerson = null,Object? phone = null,Object? email = null,Object? status = null,}) {
  return _then(_SupplierMasterModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,contactPerson: null == contactPerson ? _self.contactPerson : contactPerson // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AssetItemModel {

 String get id; String get type; String get description; String get supplierId; String get supplierName; double get cost; DateTime get purchaseDate; String get assignedTo; String get status;
/// Create a copy of AssetItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssetItemModelCopyWith<AssetItemModel> get copyWith => _$AssetItemModelCopyWithImpl<AssetItemModel>(this as AssetItemModel, _$identity);

  /// Serializes this AssetItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssetItemModel&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description)&&(identical(other.supplierId, supplierId) || other.supplierId == supplierId)&&(identical(other.supplierName, supplierName) || other.supplierName == supplierName)&&(identical(other.cost, cost) || other.cost == cost)&&(identical(other.purchaseDate, purchaseDate) || other.purchaseDate == purchaseDate)&&(identical(other.assignedTo, assignedTo) || other.assignedTo == assignedTo)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,description,supplierId,supplierName,cost,purchaseDate,assignedTo,status);

@override
String toString() {
  return 'AssetItemModel(id: $id, type: $type, description: $description, supplierId: $supplierId, supplierName: $supplierName, cost: $cost, purchaseDate: $purchaseDate, assignedTo: $assignedTo, status: $status)';
}


}

/// @nodoc
abstract mixin class $AssetItemModelCopyWith<$Res>  {
  factory $AssetItemModelCopyWith(AssetItemModel value, $Res Function(AssetItemModel) _then) = _$AssetItemModelCopyWithImpl;
@useResult
$Res call({
 String id, String type, String description, String supplierId, String supplierName, double cost, DateTime purchaseDate, String assignedTo, String status
});




}
/// @nodoc
class _$AssetItemModelCopyWithImpl<$Res>
    implements $AssetItemModelCopyWith<$Res> {
  _$AssetItemModelCopyWithImpl(this._self, this._then);

  final AssetItemModel _self;
  final $Res Function(AssetItemModel) _then;

/// Create a copy of AssetItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? description = null,Object? supplierId = null,Object? supplierName = null,Object? cost = null,Object? purchaseDate = null,Object? assignedTo = null,Object? status = null,}) {
  return _then(AssetItemModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,supplierId: null == supplierId ? _self.supplierId : supplierId // ignore: cast_nullable_to_non_nullable
as String,supplierName: null == supplierName ? _self.supplierName : supplierName // ignore: cast_nullable_to_non_nullable
as String,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as double,purchaseDate: null == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime,assignedTo: null == assignedTo ? _self.assignedTo : assignedTo // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AssetItemModel].
extension AssetItemModelPatterns on AssetItemModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssetItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssetItemModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssetItemModel value)  $default,){
final _that = this;
switch (_that) {
case _AssetItemModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssetItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _AssetItemModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String type,  String description,  String supplierId,  String supplierName,  double cost,  DateTime purchaseDate,  String assignedTo,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssetItemModel() when $default != null:
return $default(_that.id,_that.type,_that.description,_that.supplierId,_that.supplierName,_that.cost,_that.purchaseDate,_that.assignedTo,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String type,  String description,  String supplierId,  String supplierName,  double cost,  DateTime purchaseDate,  String assignedTo,  String status)  $default,) {final _that = this;
switch (_that) {
case _AssetItemModel():
return $default(_that.id,_that.type,_that.description,_that.supplierId,_that.supplierName,_that.cost,_that.purchaseDate,_that.assignedTo,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String type,  String description,  String supplierId,  String supplierName,  double cost,  DateTime purchaseDate,  String assignedTo,  String status)?  $default,) {final _that = this;
switch (_that) {
case _AssetItemModel() when $default != null:
return $default(_that.id,_that.type,_that.description,_that.supplierId,_that.supplierName,_that.cost,_that.purchaseDate,_that.assignedTo,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AssetItemModel implements AssetItemModel {
  const _AssetItemModel({required this.id, required this.type, required this.description, required this.supplierId, required this.supplierName, required this.cost, required this.purchaseDate, required this.assignedTo, required this.status});
  factory _AssetItemModel.fromJson(Map<String, dynamic> json) => _$AssetItemModelFromJson(json);

@override final  String id;
@override final  String type;
@override final  String description;
@override final  String supplierId;
@override final  String supplierName;
@override final  double cost;
@override final  DateTime purchaseDate;
@override final  String assignedTo;
@override final  String status;

/// Create a copy of AssetItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssetItemModelCopyWith<_AssetItemModel> get copyWith => __$AssetItemModelCopyWithImpl<_AssetItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AssetItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssetItemModel&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description)&&(identical(other.supplierId, supplierId) || other.supplierId == supplierId)&&(identical(other.supplierName, supplierName) || other.supplierName == supplierName)&&(identical(other.cost, cost) || other.cost == cost)&&(identical(other.purchaseDate, purchaseDate) || other.purchaseDate == purchaseDate)&&(identical(other.assignedTo, assignedTo) || other.assignedTo == assignedTo)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,description,supplierId,supplierName,cost,purchaseDate,assignedTo,status);

@override
String toString() {
  return 'AssetItemModel(id: $id, type: $type, description: $description, supplierId: $supplierId, supplierName: $supplierName, cost: $cost, purchaseDate: $purchaseDate, assignedTo: $assignedTo, status: $status)';
}


}

/// @nodoc
abstract mixin class _$AssetItemModelCopyWith<$Res> implements $AssetItemModelCopyWith<$Res> {
  factory _$AssetItemModelCopyWith(_AssetItemModel value, $Res Function(_AssetItemModel) _then) = __$AssetItemModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String type, String description, String supplierId, String supplierName, double cost, DateTime purchaseDate, String assignedTo, String status
});




}
/// @nodoc
class __$AssetItemModelCopyWithImpl<$Res>
    implements _$AssetItemModelCopyWith<$Res> {
  __$AssetItemModelCopyWithImpl(this._self, this._then);

  final _AssetItemModel _self;
  final $Res Function(_AssetItemModel) _then;

/// Create a copy of AssetItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? description = null,Object? supplierId = null,Object? supplierName = null,Object? cost = null,Object? purchaseDate = null,Object? assignedTo = null,Object? status = null,}) {
  return _then(_AssetItemModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,supplierId: null == supplierId ? _self.supplierId : supplierId // ignore: cast_nullable_to_non_nullable
as String,supplierName: null == supplierName ? _self.supplierName : supplierName // ignore: cast_nullable_to_non_nullable
as String,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as double,purchaseDate: null == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime,assignedTo: null == assignedTo ? _self.assignedTo : assignedTo // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
