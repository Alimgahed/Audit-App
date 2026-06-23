// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timesheet_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TimesheetModel {

 String get id; String get employeeId; String get engagementId; DateTime get date; double get hours; bool get isBillable; String get status; String? get description;
/// Create a copy of TimesheetModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimesheetModelCopyWith<TimesheetModel> get copyWith => _$TimesheetModelCopyWithImpl<TimesheetModel>(this as TimesheetModel, _$identity);

  /// Serializes this TimesheetModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimesheetModel&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.engagementId, engagementId) || other.engagementId == engagementId)&&(identical(other.date, date) || other.date == date)&&(identical(other.hours, hours) || other.hours == hours)&&(identical(other.isBillable, isBillable) || other.isBillable == isBillable)&&(identical(other.status, status) || other.status == status)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,employeeId,engagementId,date,hours,isBillable,status,description);

@override
String toString() {
  return 'TimesheetModel(id: $id, employeeId: $employeeId, engagementId: $engagementId, date: $date, hours: $hours, isBillable: $isBillable, status: $status, description: $description)';
}


}

/// @nodoc
abstract mixin class $TimesheetModelCopyWith<$Res>  {
  factory $TimesheetModelCopyWith(TimesheetModel value, $Res Function(TimesheetModel) _then) = _$TimesheetModelCopyWithImpl;
@useResult
$Res call({
 String id, String employeeId, String engagementId, DateTime date, double hours, bool isBillable, String status, String? description
});




}
/// @nodoc
class _$TimesheetModelCopyWithImpl<$Res>
    implements $TimesheetModelCopyWith<$Res> {
  _$TimesheetModelCopyWithImpl(this._self, this._then);

  final TimesheetModel _self;
  final $Res Function(TimesheetModel) _then;

/// Create a copy of TimesheetModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? engagementId = null,Object? date = null,Object? hours = null,Object? isBillable = null,Object? status = null,Object? description = freezed,}) {
  return _then(TimesheetModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,engagementId: null == engagementId ? _self.engagementId : engagementId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,hours: null == hours ? _self.hours : hours // ignore: cast_nullable_to_non_nullable
as double,isBillable: null == isBillable ? _self.isBillable : isBillable // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TimesheetModel].
extension TimesheetModelPatterns on TimesheetModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimesheetModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimesheetModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimesheetModel value)  $default,){
final _that = this;
switch (_that) {
case _TimesheetModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimesheetModel value)?  $default,){
final _that = this;
switch (_that) {
case _TimesheetModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String employeeId,  String engagementId,  DateTime date,  double hours,  bool isBillable,  String status,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimesheetModel() when $default != null:
return $default(_that.id,_that.employeeId,_that.engagementId,_that.date,_that.hours,_that.isBillable,_that.status,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String employeeId,  String engagementId,  DateTime date,  double hours,  bool isBillable,  String status,  String? description)  $default,) {final _that = this;
switch (_that) {
case _TimesheetModel():
return $default(_that.id,_that.employeeId,_that.engagementId,_that.date,_that.hours,_that.isBillable,_that.status,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String employeeId,  String engagementId,  DateTime date,  double hours,  bool isBillable,  String status,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _TimesheetModel() when $default != null:
return $default(_that.id,_that.employeeId,_that.engagementId,_that.date,_that.hours,_that.isBillable,_that.status,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TimesheetModel extends TimesheetModel {
  const _TimesheetModel({required this.id, required this.employeeId, required this.engagementId, required this.date, required this.hours, required this.isBillable, required this.status, this.description}): super._();
  factory _TimesheetModel.fromJson(Map<String, dynamic> json) => _$TimesheetModelFromJson(json);

@override final  String id;
@override final  String employeeId;
@override final  String engagementId;
@override final  DateTime date;
@override final  double hours;
@override final  bool isBillable;
@override final  String status;
@override final  String? description;

/// Create a copy of TimesheetModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimesheetModelCopyWith<_TimesheetModel> get copyWith => __$TimesheetModelCopyWithImpl<_TimesheetModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TimesheetModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimesheetModel&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.engagementId, engagementId) || other.engagementId == engagementId)&&(identical(other.date, date) || other.date == date)&&(identical(other.hours, hours) || other.hours == hours)&&(identical(other.isBillable, isBillable) || other.isBillable == isBillable)&&(identical(other.status, status) || other.status == status)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,employeeId,engagementId,date,hours,isBillable,status,description);

@override
String toString() {
  return 'TimesheetModel(id: $id, employeeId: $employeeId, engagementId: $engagementId, date: $date, hours: $hours, isBillable: $isBillable, status: $status, description: $description)';
}


}

/// @nodoc
abstract mixin class _$TimesheetModelCopyWith<$Res> implements $TimesheetModelCopyWith<$Res> {
  factory _$TimesheetModelCopyWith(_TimesheetModel value, $Res Function(_TimesheetModel) _then) = __$TimesheetModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String employeeId, String engagementId, DateTime date, double hours, bool isBillable, String status, String? description
});




}
/// @nodoc
class __$TimesheetModelCopyWithImpl<$Res>
    implements _$TimesheetModelCopyWith<$Res> {
  __$TimesheetModelCopyWithImpl(this._self, this._then);

  final _TimesheetModel _self;
  final $Res Function(_TimesheetModel) _then;

/// Create a copy of TimesheetModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? engagementId = null,Object? date = null,Object? hours = null,Object? isBillable = null,Object? status = null,Object? description = freezed,}) {
  return _then(_TimesheetModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,engagementId: null == engagementId ? _self.engagementId : engagementId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,hours: null == hours ? _self.hours : hours // ignore: cast_nullable_to_non_nullable
as double,isBillable: null == isBillable ? _self.isBillable : isBillable // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
