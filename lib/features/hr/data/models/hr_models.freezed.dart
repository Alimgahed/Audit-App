// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hr_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PettyCashModel {

 String get id; String get employeeId; double get amount; String get type; DateTime get issueDate; String get status; String get description;
/// Create a copy of PettyCashModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PettyCashModelCopyWith<PettyCashModel> get copyWith => _$PettyCashModelCopyWithImpl<PettyCashModel>(this as PettyCashModel, _$identity);

  /// Serializes this PettyCashModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PettyCashModel&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.type, type) || other.type == type)&&(identical(other.issueDate, issueDate) || other.issueDate == issueDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,employeeId,amount,type,issueDate,status,description);

@override
String toString() {
  return 'PettyCashModel(id: $id, employeeId: $employeeId, amount: $amount, type: $type, issueDate: $issueDate, status: $status, description: $description)';
}


}

/// @nodoc
abstract mixin class $PettyCashModelCopyWith<$Res>  {
  factory $PettyCashModelCopyWith(PettyCashModel value, $Res Function(PettyCashModel) _then) = _$PettyCashModelCopyWithImpl;
@useResult
$Res call({
 String id, String employeeId, double amount, String type, DateTime issueDate, String status, String description
});




}
/// @nodoc
class _$PettyCashModelCopyWithImpl<$Res>
    implements $PettyCashModelCopyWith<$Res> {
  _$PettyCashModelCopyWithImpl(this._self, this._then);

  final PettyCashModel _self;
  final $Res Function(PettyCashModel) _then;

/// Create a copy of PettyCashModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? amount = null,Object? type = null,Object? issueDate = null,Object? status = null,Object? description = null,}) {
  return _then(PettyCashModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,issueDate: null == issueDate ? _self.issueDate : issueDate // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PettyCashModel].
extension PettyCashModelPatterns on PettyCashModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PettyCashModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PettyCashModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PettyCashModel value)  $default,){
final _that = this;
switch (_that) {
case _PettyCashModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PettyCashModel value)?  $default,){
final _that = this;
switch (_that) {
case _PettyCashModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String employeeId,  double amount,  String type,  DateTime issueDate,  String status,  String description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PettyCashModel() when $default != null:
return $default(_that.id,_that.employeeId,_that.amount,_that.type,_that.issueDate,_that.status,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String employeeId,  double amount,  String type,  DateTime issueDate,  String status,  String description)  $default,) {final _that = this;
switch (_that) {
case _PettyCashModel():
return $default(_that.id,_that.employeeId,_that.amount,_that.type,_that.issueDate,_that.status,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String employeeId,  double amount,  String type,  DateTime issueDate,  String status,  String description)?  $default,) {final _that = this;
switch (_that) {
case _PettyCashModel() when $default != null:
return $default(_that.id,_that.employeeId,_that.amount,_that.type,_that.issueDate,_that.status,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PettyCashModel implements PettyCashModel {
  const _PettyCashModel({required this.id, required this.employeeId, required this.amount, required this.type, required this.issueDate, required this.status, required this.description});
  factory _PettyCashModel.fromJson(Map<String, dynamic> json) => _$PettyCashModelFromJson(json);

@override final  String id;
@override final  String employeeId;
@override final  double amount;
@override final  String type;
@override final  DateTime issueDate;
@override final  String status;
@override final  String description;

/// Create a copy of PettyCashModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PettyCashModelCopyWith<_PettyCashModel> get copyWith => __$PettyCashModelCopyWithImpl<_PettyCashModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PettyCashModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PettyCashModel&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.type, type) || other.type == type)&&(identical(other.issueDate, issueDate) || other.issueDate == issueDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,employeeId,amount,type,issueDate,status,description);

@override
String toString() {
  return 'PettyCashModel(id: $id, employeeId: $employeeId, amount: $amount, type: $type, issueDate: $issueDate, status: $status, description: $description)';
}


}

/// @nodoc
abstract mixin class _$PettyCashModelCopyWith<$Res> implements $PettyCashModelCopyWith<$Res> {
  factory _$PettyCashModelCopyWith(_PettyCashModel value, $Res Function(_PettyCashModel) _then) = __$PettyCashModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String employeeId, double amount, String type, DateTime issueDate, String status, String description
});




}
/// @nodoc
class __$PettyCashModelCopyWithImpl<$Res>
    implements _$PettyCashModelCopyWith<$Res> {
  __$PettyCashModelCopyWithImpl(this._self, this._then);

  final _PettyCashModel _self;
  final $Res Function(_PettyCashModel) _then;

/// Create a copy of PettyCashModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? amount = null,Object? type = null,Object? issueDate = null,Object? status = null,Object? description = null,}) {
  return _then(_PettyCashModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,issueDate: null == issueDate ? _self.issueDate : issueDate // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SalaryModel {

 String get id; String get payrollElement; double get amount; DateTime get date;
/// Create a copy of SalaryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SalaryModelCopyWith<SalaryModel> get copyWith => _$SalaryModelCopyWithImpl<SalaryModel>(this as SalaryModel, _$identity);

  /// Serializes this SalaryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SalaryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.payrollElement, payrollElement) || other.payrollElement == payrollElement)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.date, date) || other.date == date));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,payrollElement,amount,date);

@override
String toString() {
  return 'SalaryModel(id: $id, payrollElement: $payrollElement, amount: $amount, date: $date)';
}


}

/// @nodoc
abstract mixin class $SalaryModelCopyWith<$Res>  {
  factory $SalaryModelCopyWith(SalaryModel value, $Res Function(SalaryModel) _then) = _$SalaryModelCopyWithImpl;
@useResult
$Res call({
 String id, String payrollElement, double amount, DateTime date
});




}
/// @nodoc
class _$SalaryModelCopyWithImpl<$Res>
    implements $SalaryModelCopyWith<$Res> {
  _$SalaryModelCopyWithImpl(this._self, this._then);

  final SalaryModel _self;
  final $Res Function(SalaryModel) _then;

/// Create a copy of SalaryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? payrollElement = null,Object? amount = null,Object? date = null,}) {
  return _then(SalaryModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,payrollElement: null == payrollElement ? _self.payrollElement : payrollElement // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SalaryModel].
extension SalaryModelPatterns on SalaryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SalaryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SalaryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SalaryModel value)  $default,){
final _that = this;
switch (_that) {
case _SalaryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SalaryModel value)?  $default,){
final _that = this;
switch (_that) {
case _SalaryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String payrollElement,  double amount,  DateTime date)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SalaryModel() when $default != null:
return $default(_that.id,_that.payrollElement,_that.amount,_that.date);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String payrollElement,  double amount,  DateTime date)  $default,) {final _that = this;
switch (_that) {
case _SalaryModel():
return $default(_that.id,_that.payrollElement,_that.amount,_that.date);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String payrollElement,  double amount,  DateTime date)?  $default,) {final _that = this;
switch (_that) {
case _SalaryModel() when $default != null:
return $default(_that.id,_that.payrollElement,_that.amount,_that.date);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SalaryModel implements SalaryModel {
  const _SalaryModel({required this.id, required this.payrollElement, required this.amount, required this.date});
  factory _SalaryModel.fromJson(Map<String, dynamic> json) => _$SalaryModelFromJson(json);

@override final  String id;
@override final  String payrollElement;
@override final  double amount;
@override final  DateTime date;

/// Create a copy of SalaryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SalaryModelCopyWith<_SalaryModel> get copyWith => __$SalaryModelCopyWithImpl<_SalaryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SalaryModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SalaryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.payrollElement, payrollElement) || other.payrollElement == payrollElement)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.date, date) || other.date == date));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,payrollElement,amount,date);

@override
String toString() {
  return 'SalaryModel(id: $id, payrollElement: $payrollElement, amount: $amount, date: $date)';
}


}

/// @nodoc
abstract mixin class _$SalaryModelCopyWith<$Res> implements $SalaryModelCopyWith<$Res> {
  factory _$SalaryModelCopyWith(_SalaryModel value, $Res Function(_SalaryModel) _then) = __$SalaryModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String payrollElement, double amount, DateTime date
});




}
/// @nodoc
class __$SalaryModelCopyWithImpl<$Res>
    implements _$SalaryModelCopyWith<$Res> {
  __$SalaryModelCopyWithImpl(this._self, this._then);

  final _SalaryModel _self;
  final $Res Function(_SalaryModel) _then;

/// Create a copy of SalaryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? payrollElement = null,Object? amount = null,Object? date = null,}) {
  return _then(_SalaryModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,payrollElement: null == payrollElement ? _self.payrollElement : payrollElement // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$EmployeeModel {

 String get id; String get fullName; String get position; String get department; double get baseSalary; DateTime get joinDate; String get status; List<PettyCashModel> get pettyCash; List<SalaryModel> get salaries;
/// Create a copy of EmployeeModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmployeeModelCopyWith<EmployeeModel> get copyWith => _$EmployeeModelCopyWithImpl<EmployeeModel>(this as EmployeeModel, _$identity);

  /// Serializes this EmployeeModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployeeModel&&(identical(other.id, id) || other.id == id)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.position, position) || other.position == position)&&(identical(other.department, department) || other.department == department)&&(identical(other.baseSalary, baseSalary) || other.baseSalary == baseSalary)&&(identical(other.joinDate, joinDate) || other.joinDate == joinDate)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.pettyCash, pettyCash)&&const DeepCollectionEquality().equals(other.salaries, salaries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,fullName,position,department,baseSalary,joinDate,status,const DeepCollectionEquality().hash(pettyCash),const DeepCollectionEquality().hash(salaries));

@override
String toString() {
  return 'EmployeeModel(id: $id, fullName: $fullName, position: $position, department: $department, baseSalary: $baseSalary, joinDate: $joinDate, status: $status, pettyCash: $pettyCash, salaries: $salaries)';
}


}

/// @nodoc
abstract mixin class $EmployeeModelCopyWith<$Res>  {
  factory $EmployeeModelCopyWith(EmployeeModel value, $Res Function(EmployeeModel) _then) = _$EmployeeModelCopyWithImpl;
@useResult
$Res call({
 String id, String fullName, String position, String department, double baseSalary, DateTime joinDate, String status, List<PettyCashModel> pettyCash, List<SalaryModel> salaries
});




}
/// @nodoc
class _$EmployeeModelCopyWithImpl<$Res>
    implements $EmployeeModelCopyWith<$Res> {
  _$EmployeeModelCopyWithImpl(this._self, this._then);

  final EmployeeModel _self;
  final $Res Function(EmployeeModel) _then;

/// Create a copy of EmployeeModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fullName = null,Object? position = null,Object? department = null,Object? baseSalary = null,Object? joinDate = null,Object? status = null,Object? pettyCash = null,Object? salaries = null,}) {
  return _then(EmployeeModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as String,department: null == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String,baseSalary: null == baseSalary ? _self.baseSalary : baseSalary // ignore: cast_nullable_to_non_nullable
as double,joinDate: null == joinDate ? _self.joinDate : joinDate // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,pettyCash: null == pettyCash ? _self.pettyCash : pettyCash // ignore: cast_nullable_to_non_nullable
as List<PettyCashModel>,salaries: null == salaries ? _self.salaries : salaries // ignore: cast_nullable_to_non_nullable
as List<SalaryModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [EmployeeModel].
extension EmployeeModelPatterns on EmployeeModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EmployeeModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EmployeeModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EmployeeModel value)  $default,){
final _that = this;
switch (_that) {
case _EmployeeModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EmployeeModel value)?  $default,){
final _that = this;
switch (_that) {
case _EmployeeModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String fullName,  String position,  String department,  double baseSalary,  DateTime joinDate,  String status,  List<PettyCashModel> pettyCash,  List<SalaryModel> salaries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EmployeeModel() when $default != null:
return $default(_that.id,_that.fullName,_that.position,_that.department,_that.baseSalary,_that.joinDate,_that.status,_that.pettyCash,_that.salaries);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String fullName,  String position,  String department,  double baseSalary,  DateTime joinDate,  String status,  List<PettyCashModel> pettyCash,  List<SalaryModel> salaries)  $default,) {final _that = this;
switch (_that) {
case _EmployeeModel():
return $default(_that.id,_that.fullName,_that.position,_that.department,_that.baseSalary,_that.joinDate,_that.status,_that.pettyCash,_that.salaries);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String fullName,  String position,  String department,  double baseSalary,  DateTime joinDate,  String status,  List<PettyCashModel> pettyCash,  List<SalaryModel> salaries)?  $default,) {final _that = this;
switch (_that) {
case _EmployeeModel() when $default != null:
return $default(_that.id,_that.fullName,_that.position,_that.department,_that.baseSalary,_that.joinDate,_that.status,_that.pettyCash,_that.salaries);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EmployeeModel extends EmployeeModel {
  const _EmployeeModel({required this.id, required this.fullName, required this.position, required this.department, required this.baseSalary, required this.joinDate, required this.status,  List<PettyCashModel> pettyCash = const [],  List<SalaryModel> salaries = const []}): _pettyCash = pettyCash,_salaries = salaries,super._();
  factory _EmployeeModel.fromJson(Map<String, dynamic> json) => _$EmployeeModelFromJson(json);

@override final  String id;
@override final  String fullName;
@override final  String position;
@override final  String department;
@override final  double baseSalary;
@override final  DateTime joinDate;
@override final  String status;
 final  List<PettyCashModel> _pettyCash;
@override@JsonKey() List<PettyCashModel> get pettyCash {
  if (_pettyCash is EqualUnmodifiableListView) return _pettyCash;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pettyCash);
}

 final  List<SalaryModel> _salaries;
@override@JsonKey() List<SalaryModel> get salaries {
  if (_salaries is EqualUnmodifiableListView) return _salaries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_salaries);
}


/// Create a copy of EmployeeModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmployeeModelCopyWith<_EmployeeModel> get copyWith => __$EmployeeModelCopyWithImpl<_EmployeeModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EmployeeModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EmployeeModel&&(identical(other.id, id) || other.id == id)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.position, position) || other.position == position)&&(identical(other.department, department) || other.department == department)&&(identical(other.baseSalary, baseSalary) || other.baseSalary == baseSalary)&&(identical(other.joinDate, joinDate) || other.joinDate == joinDate)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._pettyCash, _pettyCash)&&const DeepCollectionEquality().equals(other._salaries, _salaries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,fullName,position,department,baseSalary,joinDate,status,const DeepCollectionEquality().hash(_pettyCash),const DeepCollectionEquality().hash(_salaries));

@override
String toString() {
  return 'EmployeeModel(id: $id, fullName: $fullName, position: $position, department: $department, baseSalary: $baseSalary, joinDate: $joinDate, status: $status, pettyCash: $pettyCash, salaries: $salaries)';
}


}

/// @nodoc
abstract mixin class _$EmployeeModelCopyWith<$Res> implements $EmployeeModelCopyWith<$Res> {
  factory _$EmployeeModelCopyWith(_EmployeeModel value, $Res Function(_EmployeeModel) _then) = __$EmployeeModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String fullName, String position, String department, double baseSalary, DateTime joinDate, String status, List<PettyCashModel> pettyCash, List<SalaryModel> salaries
});




}
/// @nodoc
class __$EmployeeModelCopyWithImpl<$Res>
    implements _$EmployeeModelCopyWith<$Res> {
  __$EmployeeModelCopyWithImpl(this._self, this._then);

  final _EmployeeModel _self;
  final $Res Function(_EmployeeModel) _then;

/// Create a copy of EmployeeModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fullName = null,Object? position = null,Object? department = null,Object? baseSalary = null,Object? joinDate = null,Object? status = null,Object? pettyCash = null,Object? salaries = null,}) {
  return _then(_EmployeeModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as String,department: null == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String,baseSalary: null == baseSalary ? _self.baseSalary : baseSalary // ignore: cast_nullable_to_non_nullable
as double,joinDate: null == joinDate ? _self.joinDate : joinDate // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,pettyCash: null == pettyCash ? _self._pettyCash : pettyCash // ignore: cast_nullable_to_non_nullable
as List<PettyCashModel>,salaries: null == salaries ? _self._salaries : salaries // ignore: cast_nullable_to_non_nullable
as List<SalaryModel>,
  ));
}


}

// dart format on
