// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'engagement_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EngagementTeamMember {

 String get employeeId; String get name; String get role;
/// Create a copy of EngagementTeamMember
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EngagementTeamMemberCopyWith<EngagementTeamMember> get copyWith => _$EngagementTeamMemberCopyWithImpl<EngagementTeamMember>(this as EngagementTeamMember, _$identity);

  /// Serializes this EngagementTeamMember to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EngagementTeamMember&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.name, name) || other.name == name)&&(identical(other.role, role) || other.role == role));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,employeeId,name,role);

@override
String toString() {
  return 'EngagementTeamMember(employeeId: $employeeId, name: $name, role: $role)';
}


}

/// @nodoc
abstract mixin class $EngagementTeamMemberCopyWith<$Res>  {
  factory $EngagementTeamMemberCopyWith(EngagementTeamMember value, $Res Function(EngagementTeamMember) _then) = _$EngagementTeamMemberCopyWithImpl;
@useResult
$Res call({
 String employeeId, String name, String role
});




}
/// @nodoc
class _$EngagementTeamMemberCopyWithImpl<$Res>
    implements $EngagementTeamMemberCopyWith<$Res> {
  _$EngagementTeamMemberCopyWithImpl(this._self, this._then);

  final EngagementTeamMember _self;
  final $Res Function(EngagementTeamMember) _then;

/// Create a copy of EngagementTeamMember
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? employeeId = null,Object? name = null,Object? role = null,}) {
  return _then(EngagementTeamMember(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EngagementTeamMember].
extension EngagementTeamMemberPatterns on EngagementTeamMember {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EngagementTeamMember value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EngagementTeamMember() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EngagementTeamMember value)  $default,){
final _that = this;
switch (_that) {
case _EngagementTeamMember():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EngagementTeamMember value)?  $default,){
final _that = this;
switch (_that) {
case _EngagementTeamMember() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String employeeId,  String name,  String role)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EngagementTeamMember() when $default != null:
return $default(_that.employeeId,_that.name,_that.role);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String employeeId,  String name,  String role)  $default,) {final _that = this;
switch (_that) {
case _EngagementTeamMember():
return $default(_that.employeeId,_that.name,_that.role);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String employeeId,  String name,  String role)?  $default,) {final _that = this;
switch (_that) {
case _EngagementTeamMember() when $default != null:
return $default(_that.employeeId,_that.name,_that.role);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EngagementTeamMember implements EngagementTeamMember {
  const _EngagementTeamMember({required this.employeeId, required this.name, required this.role});
  factory _EngagementTeamMember.fromJson(Map<String, dynamic> json) => _$EngagementTeamMemberFromJson(json);

@override final  String employeeId;
@override final  String name;
@override final  String role;

/// Create a copy of EngagementTeamMember
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EngagementTeamMemberCopyWith<_EngagementTeamMember> get copyWith => __$EngagementTeamMemberCopyWithImpl<_EngagementTeamMember>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EngagementTeamMemberToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EngagementTeamMember&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.name, name) || other.name == name)&&(identical(other.role, role) || other.role == role));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,employeeId,name,role);

@override
String toString() {
  return 'EngagementTeamMember(employeeId: $employeeId, name: $name, role: $role)';
}


}

/// @nodoc
abstract mixin class _$EngagementTeamMemberCopyWith<$Res> implements $EngagementTeamMemberCopyWith<$Res> {
  factory _$EngagementTeamMemberCopyWith(_EngagementTeamMember value, $Res Function(_EngagementTeamMember) _then) = __$EngagementTeamMemberCopyWithImpl;
@override @useResult
$Res call({
 String employeeId, String name, String role
});




}
/// @nodoc
class __$EngagementTeamMemberCopyWithImpl<$Res>
    implements _$EngagementTeamMemberCopyWith<$Res> {
  __$EngagementTeamMemberCopyWithImpl(this._self, this._then);

  final _EngagementTeamMember _self;
  final $Res Function(_EngagementTeamMember) _then;

/// Create a copy of EngagementTeamMember
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employeeId = null,Object? name = null,Object? role = null,}) {
  return _then(_EngagementTeamMember(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$EngagementModel {

 String get id; String get clientId; String? get contractId; String? get serviceId; String get name; String get status; DateTime get startDate; DateTime get endDate; List<EngagementTeamMember> get teamMembers;
/// Create a copy of EngagementModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EngagementModelCopyWith<EngagementModel> get copyWith => _$EngagementModelCopyWithImpl<EngagementModel>(this as EngagementModel, _$identity);

  /// Serializes this EngagementModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EngagementModel&&(identical(other.id, id) || other.id == id)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.contractId, contractId) || other.contractId == contractId)&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&(identical(other.name, name) || other.name == name)&&(identical(other.status, status) || other.status == status)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&const DeepCollectionEquality().equals(other.teamMembers, teamMembers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,clientId,contractId,serviceId,name,status,startDate,endDate,const DeepCollectionEquality().hash(teamMembers));

@override
String toString() {
  return 'EngagementModel(id: $id, clientId: $clientId, contractId: $contractId, serviceId: $serviceId, name: $name, status: $status, startDate: $startDate, endDate: $endDate, teamMembers: $teamMembers)';
}


}

/// @nodoc
abstract mixin class $EngagementModelCopyWith<$Res>  {
  factory $EngagementModelCopyWith(EngagementModel value, $Res Function(EngagementModel) _then) = _$EngagementModelCopyWithImpl;
@useResult
$Res call({
 String id, String clientId, String? contractId, String? serviceId, String name, String status, DateTime startDate, DateTime endDate, List<EngagementTeamMember> teamMembers
});




}
/// @nodoc
class _$EngagementModelCopyWithImpl<$Res>
    implements $EngagementModelCopyWith<$Res> {
  _$EngagementModelCopyWithImpl(this._self, this._then);

  final EngagementModel _self;
  final $Res Function(EngagementModel) _then;

/// Create a copy of EngagementModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? clientId = null,Object? contractId = freezed,Object? serviceId = freezed,Object? name = null,Object? status = null,Object? startDate = null,Object? endDate = null,Object? teamMembers = null,}) {
  return _then(EngagementModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,contractId: freezed == contractId ? _self.contractId : contractId // ignore: cast_nullable_to_non_nullable
as String?,serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,teamMembers: null == teamMembers ? _self.teamMembers : teamMembers // ignore: cast_nullable_to_non_nullable
as List<EngagementTeamMember>,
  ));
}

}


/// Adds pattern-matching-related methods to [EngagementModel].
extension EngagementModelPatterns on EngagementModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EngagementModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EngagementModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EngagementModel value)  $default,){
final _that = this;
switch (_that) {
case _EngagementModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EngagementModel value)?  $default,){
final _that = this;
switch (_that) {
case _EngagementModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String clientId,  String? contractId,  String? serviceId,  String name,  String status,  DateTime startDate,  DateTime endDate,  List<EngagementTeamMember> teamMembers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EngagementModel() when $default != null:
return $default(_that.id,_that.clientId,_that.contractId,_that.serviceId,_that.name,_that.status,_that.startDate,_that.endDate,_that.teamMembers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String clientId,  String? contractId,  String? serviceId,  String name,  String status,  DateTime startDate,  DateTime endDate,  List<EngagementTeamMember> teamMembers)  $default,) {final _that = this;
switch (_that) {
case _EngagementModel():
return $default(_that.id,_that.clientId,_that.contractId,_that.serviceId,_that.name,_that.status,_that.startDate,_that.endDate,_that.teamMembers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String clientId,  String? contractId,  String? serviceId,  String name,  String status,  DateTime startDate,  DateTime endDate,  List<EngagementTeamMember> teamMembers)?  $default,) {final _that = this;
switch (_that) {
case _EngagementModel() when $default != null:
return $default(_that.id,_that.clientId,_that.contractId,_that.serviceId,_that.name,_that.status,_that.startDate,_that.endDate,_that.teamMembers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EngagementModel implements EngagementModel {
  const _EngagementModel({required this.id, required this.clientId, this.contractId, this.serviceId, required this.name, required this.status, required this.startDate, required this.endDate, required  List<EngagementTeamMember> teamMembers}): _teamMembers = teamMembers;
  factory _EngagementModel.fromJson(Map<String, dynamic> json) => _$EngagementModelFromJson(json);

@override final  String id;
@override final  String clientId;
@override final  String? contractId;
@override final  String? serviceId;
@override final  String name;
@override final  String status;
@override final  DateTime startDate;
@override final  DateTime endDate;
 final  List<EngagementTeamMember> _teamMembers;
@override List<EngagementTeamMember> get teamMembers {
  if (_teamMembers is EqualUnmodifiableListView) return _teamMembers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_teamMembers);
}


/// Create a copy of EngagementModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EngagementModelCopyWith<_EngagementModel> get copyWith => __$EngagementModelCopyWithImpl<_EngagementModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EngagementModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EngagementModel&&(identical(other.id, id) || other.id == id)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.contractId, contractId) || other.contractId == contractId)&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&(identical(other.name, name) || other.name == name)&&(identical(other.status, status) || other.status == status)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&const DeepCollectionEquality().equals(other._teamMembers, _teamMembers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,clientId,contractId,serviceId,name,status,startDate,endDate,const DeepCollectionEquality().hash(_teamMembers));

@override
String toString() {
  return 'EngagementModel(id: $id, clientId: $clientId, contractId: $contractId, serviceId: $serviceId, name: $name, status: $status, startDate: $startDate, endDate: $endDate, teamMembers: $teamMembers)';
}


}

/// @nodoc
abstract mixin class _$EngagementModelCopyWith<$Res> implements $EngagementModelCopyWith<$Res> {
  factory _$EngagementModelCopyWith(_EngagementModel value, $Res Function(_EngagementModel) _then) = __$EngagementModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String clientId, String? contractId, String? serviceId, String name, String status, DateTime startDate, DateTime endDate, List<EngagementTeamMember> teamMembers
});




}
/// @nodoc
class __$EngagementModelCopyWithImpl<$Res>
    implements _$EngagementModelCopyWith<$Res> {
  __$EngagementModelCopyWithImpl(this._self, this._then);

  final _EngagementModel _self;
  final $Res Function(_EngagementModel) _then;

/// Create a copy of EngagementModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? clientId = null,Object? contractId = freezed,Object? serviceId = freezed,Object? name = null,Object? status = null,Object? startDate = null,Object? endDate = null,Object? teamMembers = null,}) {
  return _then(_EngagementModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,contractId: freezed == contractId ? _self.contractId : contractId // ignore: cast_nullable_to_non_nullable
as String?,serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,teamMembers: null == teamMembers ? _self._teamMembers : teamMembers // ignore: cast_nullable_to_non_nullable
as List<EngagementTeamMember>,
  ));
}


}


/// @nodoc
mixin _$AuditFileModel {

 String get id; String get engagementId; List<AuditSection> get sections;
/// Create a copy of AuditFileModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuditFileModelCopyWith<AuditFileModel> get copyWith => _$AuditFileModelCopyWithImpl<AuditFileModel>(this as AuditFileModel, _$identity);

  /// Serializes this AuditFileModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuditFileModel&&(identical(other.id, id) || other.id == id)&&(identical(other.engagementId, engagementId) || other.engagementId == engagementId)&&const DeepCollectionEquality().equals(other.sections, sections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,engagementId,const DeepCollectionEquality().hash(sections));

@override
String toString() {
  return 'AuditFileModel(id: $id, engagementId: $engagementId, sections: $sections)';
}


}

/// @nodoc
abstract mixin class $AuditFileModelCopyWith<$Res>  {
  factory $AuditFileModelCopyWith(AuditFileModel value, $Res Function(AuditFileModel) _then) = _$AuditFileModelCopyWithImpl;
@useResult
$Res call({
 String id, String engagementId, List<AuditSection> sections
});




}
/// @nodoc
class _$AuditFileModelCopyWithImpl<$Res>
    implements $AuditFileModelCopyWith<$Res> {
  _$AuditFileModelCopyWithImpl(this._self, this._then);

  final AuditFileModel _self;
  final $Res Function(AuditFileModel) _then;

/// Create a copy of AuditFileModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? engagementId = null,Object? sections = null,}) {
  return _then(AuditFileModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,engagementId: null == engagementId ? _self.engagementId : engagementId // ignore: cast_nullable_to_non_nullable
as String,sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<AuditSection>,
  ));
}

}


/// Adds pattern-matching-related methods to [AuditFileModel].
extension AuditFileModelPatterns on AuditFileModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuditFileModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuditFileModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuditFileModel value)  $default,){
final _that = this;
switch (_that) {
case _AuditFileModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuditFileModel value)?  $default,){
final _that = this;
switch (_that) {
case _AuditFileModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String engagementId,  List<AuditSection> sections)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuditFileModel() when $default != null:
return $default(_that.id,_that.engagementId,_that.sections);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String engagementId,  List<AuditSection> sections)  $default,) {final _that = this;
switch (_that) {
case _AuditFileModel():
return $default(_that.id,_that.engagementId,_that.sections);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String engagementId,  List<AuditSection> sections)?  $default,) {final _that = this;
switch (_that) {
case _AuditFileModel() when $default != null:
return $default(_that.id,_that.engagementId,_that.sections);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuditFileModel implements AuditFileModel {
  const _AuditFileModel({required this.id, required this.engagementId, required  List<AuditSection> sections}): _sections = sections;
  factory _AuditFileModel.fromJson(Map<String, dynamic> json) => _$AuditFileModelFromJson(json);

@override final  String id;
@override final  String engagementId;
 final  List<AuditSection> _sections;
@override List<AuditSection> get sections {
  if (_sections is EqualUnmodifiableListView) return _sections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sections);
}


/// Create a copy of AuditFileModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuditFileModelCopyWith<_AuditFileModel> get copyWith => __$AuditFileModelCopyWithImpl<_AuditFileModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuditFileModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuditFileModel&&(identical(other.id, id) || other.id == id)&&(identical(other.engagementId, engagementId) || other.engagementId == engagementId)&&const DeepCollectionEquality().equals(other._sections, _sections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,engagementId,const DeepCollectionEquality().hash(_sections));

@override
String toString() {
  return 'AuditFileModel(id: $id, engagementId: $engagementId, sections: $sections)';
}


}

/// @nodoc
abstract mixin class _$AuditFileModelCopyWith<$Res> implements $AuditFileModelCopyWith<$Res> {
  factory _$AuditFileModelCopyWith(_AuditFileModel value, $Res Function(_AuditFileModel) _then) = __$AuditFileModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String engagementId, List<AuditSection> sections
});




}
/// @nodoc
class __$AuditFileModelCopyWithImpl<$Res>
    implements _$AuditFileModelCopyWith<$Res> {
  __$AuditFileModelCopyWithImpl(this._self, this._then);

  final _AuditFileModel _self;
  final $Res Function(_AuditFileModel) _then;

/// Create a copy of AuditFileModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? engagementId = null,Object? sections = null,}) {
  return _then(_AuditFileModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,engagementId: null == engagementId ? _self.engagementId : engagementId // ignore: cast_nullable_to_non_nullable
as String,sections: null == sections ? _self._sections : sections // ignore: cast_nullable_to_non_nullable
as List<AuditSection>,
  ));
}


}


/// @nodoc
mixin _$AuditSection {

 String get id; String get title; List<AuditSection> get subSections; List<AuditProgram> get programs; List<WorkingPaperModel> get workingPapers;
/// Create a copy of AuditSection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuditSectionCopyWith<AuditSection> get copyWith => _$AuditSectionCopyWithImpl<AuditSection>(this as AuditSection, _$identity);

  /// Serializes this AuditSection to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuditSection&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.subSections, subSections)&&const DeepCollectionEquality().equals(other.programs, programs)&&const DeepCollectionEquality().equals(other.workingPapers, workingPapers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,const DeepCollectionEquality().hash(subSections),const DeepCollectionEquality().hash(programs),const DeepCollectionEquality().hash(workingPapers));

@override
String toString() {
  return 'AuditSection(id: $id, title: $title, subSections: $subSections, programs: $programs, workingPapers: $workingPapers)';
}


}

/// @nodoc
abstract mixin class $AuditSectionCopyWith<$Res>  {
  factory $AuditSectionCopyWith(AuditSection value, $Res Function(AuditSection) _then) = _$AuditSectionCopyWithImpl;
@useResult
$Res call({
 String id, String title, List<AuditSection> subSections, List<AuditProgram> programs, List<WorkingPaperModel> workingPapers
});




}
/// @nodoc
class _$AuditSectionCopyWithImpl<$Res>
    implements $AuditSectionCopyWith<$Res> {
  _$AuditSectionCopyWithImpl(this._self, this._then);

  final AuditSection _self;
  final $Res Function(AuditSection) _then;

/// Create a copy of AuditSection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? subSections = null,Object? programs = null,Object? workingPapers = null,}) {
  return _then(AuditSection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subSections: null == subSections ? _self.subSections : subSections // ignore: cast_nullable_to_non_nullable
as List<AuditSection>,programs: null == programs ? _self.programs : programs // ignore: cast_nullable_to_non_nullable
as List<AuditProgram>,workingPapers: null == workingPapers ? _self.workingPapers : workingPapers // ignore: cast_nullable_to_non_nullable
as List<WorkingPaperModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [AuditSection].
extension AuditSectionPatterns on AuditSection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuditSection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuditSection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuditSection value)  $default,){
final _that = this;
switch (_that) {
case _AuditSection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuditSection value)?  $default,){
final _that = this;
switch (_that) {
case _AuditSection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  List<AuditSection> subSections,  List<AuditProgram> programs,  List<WorkingPaperModel> workingPapers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuditSection() when $default != null:
return $default(_that.id,_that.title,_that.subSections,_that.programs,_that.workingPapers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  List<AuditSection> subSections,  List<AuditProgram> programs,  List<WorkingPaperModel> workingPapers)  $default,) {final _that = this;
switch (_that) {
case _AuditSection():
return $default(_that.id,_that.title,_that.subSections,_that.programs,_that.workingPapers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  List<AuditSection> subSections,  List<AuditProgram> programs,  List<WorkingPaperModel> workingPapers)?  $default,) {final _that = this;
switch (_that) {
case _AuditSection() when $default != null:
return $default(_that.id,_that.title,_that.subSections,_that.programs,_that.workingPapers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuditSection implements AuditSection {
  const _AuditSection({required this.id, required this.title,  List<AuditSection> subSections = const [],  List<AuditProgram> programs = const [],  List<WorkingPaperModel> workingPapers = const []}): _subSections = subSections,_programs = programs,_workingPapers = workingPapers;
  factory _AuditSection.fromJson(Map<String, dynamic> json) => _$AuditSectionFromJson(json);

@override final  String id;
@override final  String title;
 final  List<AuditSection> _subSections;
@override@JsonKey() List<AuditSection> get subSections {
  if (_subSections is EqualUnmodifiableListView) return _subSections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subSections);
}

 final  List<AuditProgram> _programs;
@override@JsonKey() List<AuditProgram> get programs {
  if (_programs is EqualUnmodifiableListView) return _programs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_programs);
}

 final  List<WorkingPaperModel> _workingPapers;
@override@JsonKey() List<WorkingPaperModel> get workingPapers {
  if (_workingPapers is EqualUnmodifiableListView) return _workingPapers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_workingPapers);
}


/// Create a copy of AuditSection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuditSectionCopyWith<_AuditSection> get copyWith => __$AuditSectionCopyWithImpl<_AuditSection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuditSectionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuditSection&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other._subSections, _subSections)&&const DeepCollectionEquality().equals(other._programs, _programs)&&const DeepCollectionEquality().equals(other._workingPapers, _workingPapers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,const DeepCollectionEquality().hash(_subSections),const DeepCollectionEquality().hash(_programs),const DeepCollectionEquality().hash(_workingPapers));

@override
String toString() {
  return 'AuditSection(id: $id, title: $title, subSections: $subSections, programs: $programs, workingPapers: $workingPapers)';
}


}

/// @nodoc
abstract mixin class _$AuditSectionCopyWith<$Res> implements $AuditSectionCopyWith<$Res> {
  factory _$AuditSectionCopyWith(_AuditSection value, $Res Function(_AuditSection) _then) = __$AuditSectionCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, List<AuditSection> subSections, List<AuditProgram> programs, List<WorkingPaperModel> workingPapers
});




}
/// @nodoc
class __$AuditSectionCopyWithImpl<$Res>
    implements _$AuditSectionCopyWith<$Res> {
  __$AuditSectionCopyWithImpl(this._self, this._then);

  final _AuditSection _self;
  final $Res Function(_AuditSection) _then;

/// Create a copy of AuditSection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? subSections = null,Object? programs = null,Object? workingPapers = null,}) {
  return _then(_AuditSection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subSections: null == subSections ? _self._subSections : subSections // ignore: cast_nullable_to_non_nullable
as List<AuditSection>,programs: null == programs ? _self._programs : programs // ignore: cast_nullable_to_non_nullable
as List<AuditProgram>,workingPapers: null == workingPapers ? _self._workingPapers : workingPapers // ignore: cast_nullable_to_non_nullable
as List<WorkingPaperModel>,
  ));
}


}


/// @nodoc
mixin _$AuditProgram {

 String get id; String get title; List<String> get procedures;
/// Create a copy of AuditProgram
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuditProgramCopyWith<AuditProgram> get copyWith => _$AuditProgramCopyWithImpl<AuditProgram>(this as AuditProgram, _$identity);

  /// Serializes this AuditProgram to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuditProgram&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.procedures, procedures));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,const DeepCollectionEquality().hash(procedures));

@override
String toString() {
  return 'AuditProgram(id: $id, title: $title, procedures: $procedures)';
}


}

/// @nodoc
abstract mixin class $AuditProgramCopyWith<$Res>  {
  factory $AuditProgramCopyWith(AuditProgram value, $Res Function(AuditProgram) _then) = _$AuditProgramCopyWithImpl;
@useResult
$Res call({
 String id, String title, List<String> procedures
});




}
/// @nodoc
class _$AuditProgramCopyWithImpl<$Res>
    implements $AuditProgramCopyWith<$Res> {
  _$AuditProgramCopyWithImpl(this._self, this._then);

  final AuditProgram _self;
  final $Res Function(AuditProgram) _then;

/// Create a copy of AuditProgram
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? procedures = null,}) {
  return _then(AuditProgram(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,procedures: null == procedures ? _self.procedures : procedures // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [AuditProgram].
extension AuditProgramPatterns on AuditProgram {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuditProgram value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuditProgram() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuditProgram value)  $default,){
final _that = this;
switch (_that) {
case _AuditProgram():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuditProgram value)?  $default,){
final _that = this;
switch (_that) {
case _AuditProgram() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  List<String> procedures)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuditProgram() when $default != null:
return $default(_that.id,_that.title,_that.procedures);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  List<String> procedures)  $default,) {final _that = this;
switch (_that) {
case _AuditProgram():
return $default(_that.id,_that.title,_that.procedures);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  List<String> procedures)?  $default,) {final _that = this;
switch (_that) {
case _AuditProgram() when $default != null:
return $default(_that.id,_that.title,_that.procedures);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuditProgram implements AuditProgram {
  const _AuditProgram({required this.id, required this.title, required  List<String> procedures}): _procedures = procedures;
  factory _AuditProgram.fromJson(Map<String, dynamic> json) => _$AuditProgramFromJson(json);

@override final  String id;
@override final  String title;
 final  List<String> _procedures;
@override List<String> get procedures {
  if (_procedures is EqualUnmodifiableListView) return _procedures;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_procedures);
}


/// Create a copy of AuditProgram
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuditProgramCopyWith<_AuditProgram> get copyWith => __$AuditProgramCopyWithImpl<_AuditProgram>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuditProgramToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuditProgram&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other._procedures, _procedures));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,const DeepCollectionEquality().hash(_procedures));

@override
String toString() {
  return 'AuditProgram(id: $id, title: $title, procedures: $procedures)';
}


}

/// @nodoc
abstract mixin class _$AuditProgramCopyWith<$Res> implements $AuditProgramCopyWith<$Res> {
  factory _$AuditProgramCopyWith(_AuditProgram value, $Res Function(_AuditProgram) _then) = __$AuditProgramCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, List<String> procedures
});




}
/// @nodoc
class __$AuditProgramCopyWithImpl<$Res>
    implements _$AuditProgramCopyWith<$Res> {
  __$AuditProgramCopyWithImpl(this._self, this._then);

  final _AuditProgram _self;
  final $Res Function(_AuditProgram) _then;

/// Create a copy of AuditProgram
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? procedures = null,}) {
  return _then(_AuditProgram(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,procedures: null == procedures ? _self._procedures : procedures // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$AuditTaskModel {

 String get id; String get engagementId; String get title; String get description; String get priority; DateTime get plannedStart; DateTime get plannedEnd; String get status; double get progress; String get assignedTo; String get assignedBy; String get requiredRole; double get estimatedHours; String get category; int get dueDays; String? get assignmentReason;
/// Create a copy of AuditTaskModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuditTaskModelCopyWith<AuditTaskModel> get copyWith => _$AuditTaskModelCopyWithImpl<AuditTaskModel>(this as AuditTaskModel, _$identity);

  /// Serializes this AuditTaskModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuditTaskModel&&(identical(other.id, id) || other.id == id)&&(identical(other.engagementId, engagementId) || other.engagementId == engagementId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.plannedStart, plannedStart) || other.plannedStart == plannedStart)&&(identical(other.plannedEnd, plannedEnd) || other.plannedEnd == plannedEnd)&&(identical(other.status, status) || other.status == status)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.assignedTo, assignedTo) || other.assignedTo == assignedTo)&&(identical(other.assignedBy, assignedBy) || other.assignedBy == assignedBy)&&(identical(other.requiredRole, requiredRole) || other.requiredRole == requiredRole)&&(identical(other.estimatedHours, estimatedHours) || other.estimatedHours == estimatedHours)&&(identical(other.category, category) || other.category == category)&&(identical(other.dueDays, dueDays) || other.dueDays == dueDays)&&(identical(other.assignmentReason, assignmentReason) || other.assignmentReason == assignmentReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,engagementId,title,description,priority,plannedStart,plannedEnd,status,progress,assignedTo,assignedBy,requiredRole,estimatedHours,category,dueDays,assignmentReason);

@override
String toString() {
  return 'AuditTaskModel(id: $id, engagementId: $engagementId, title: $title, description: $description, priority: $priority, plannedStart: $plannedStart, plannedEnd: $plannedEnd, status: $status, progress: $progress, assignedTo: $assignedTo, assignedBy: $assignedBy, requiredRole: $requiredRole, estimatedHours: $estimatedHours, category: $category, dueDays: $dueDays, assignmentReason: $assignmentReason)';
}


}

/// @nodoc
abstract mixin class $AuditTaskModelCopyWith<$Res>  {
  factory $AuditTaskModelCopyWith(AuditTaskModel value, $Res Function(AuditTaskModel) _then) = _$AuditTaskModelCopyWithImpl;
@useResult
$Res call({
 String id, String engagementId, String title, String description, String priority, DateTime plannedStart, DateTime plannedEnd, String status, double progress, String assignedTo, String assignedBy, String requiredRole, double estimatedHours, String category, int dueDays, String? assignmentReason
});




}
/// @nodoc
class _$AuditTaskModelCopyWithImpl<$Res>
    implements $AuditTaskModelCopyWith<$Res> {
  _$AuditTaskModelCopyWithImpl(this._self, this._then);

  final AuditTaskModel _self;
  final $Res Function(AuditTaskModel) _then;

/// Create a copy of AuditTaskModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? engagementId = null,Object? title = null,Object? description = null,Object? priority = null,Object? plannedStart = null,Object? plannedEnd = null,Object? status = null,Object? progress = null,Object? assignedTo = null,Object? assignedBy = null,Object? requiredRole = null,Object? estimatedHours = null,Object? category = null,Object? dueDays = null,Object? assignmentReason = freezed,}) {
  return _then(AuditTaskModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,engagementId: null == engagementId ? _self.engagementId : engagementId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String,plannedStart: null == plannedStart ? _self.plannedStart : plannedStart // ignore: cast_nullable_to_non_nullable
as DateTime,plannedEnd: null == plannedEnd ? _self.plannedEnd : plannedEnd // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,assignedTo: null == assignedTo ? _self.assignedTo : assignedTo // ignore: cast_nullable_to_non_nullable
as String,assignedBy: null == assignedBy ? _self.assignedBy : assignedBy // ignore: cast_nullable_to_non_nullable
as String,requiredRole: null == requiredRole ? _self.requiredRole : requiredRole // ignore: cast_nullable_to_non_nullable
as String,estimatedHours: null == estimatedHours ? _self.estimatedHours : estimatedHours // ignore: cast_nullable_to_non_nullable
as double,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,dueDays: null == dueDays ? _self.dueDays : dueDays // ignore: cast_nullable_to_non_nullable
as int,assignmentReason: freezed == assignmentReason ? _self.assignmentReason : assignmentReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuditTaskModel].
extension AuditTaskModelPatterns on AuditTaskModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuditTaskModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuditTaskModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuditTaskModel value)  $default,){
final _that = this;
switch (_that) {
case _AuditTaskModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuditTaskModel value)?  $default,){
final _that = this;
switch (_that) {
case _AuditTaskModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String engagementId,  String title,  String description,  String priority,  DateTime plannedStart,  DateTime plannedEnd,  String status,  double progress,  String assignedTo,  String assignedBy,  String requiredRole,  double estimatedHours,  String category,  int dueDays,  String? assignmentReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuditTaskModel() when $default != null:
return $default(_that.id,_that.engagementId,_that.title,_that.description,_that.priority,_that.plannedStart,_that.plannedEnd,_that.status,_that.progress,_that.assignedTo,_that.assignedBy,_that.requiredRole,_that.estimatedHours,_that.category,_that.dueDays,_that.assignmentReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String engagementId,  String title,  String description,  String priority,  DateTime plannedStart,  DateTime plannedEnd,  String status,  double progress,  String assignedTo,  String assignedBy,  String requiredRole,  double estimatedHours,  String category,  int dueDays,  String? assignmentReason)  $default,) {final _that = this;
switch (_that) {
case _AuditTaskModel():
return $default(_that.id,_that.engagementId,_that.title,_that.description,_that.priority,_that.plannedStart,_that.plannedEnd,_that.status,_that.progress,_that.assignedTo,_that.assignedBy,_that.requiredRole,_that.estimatedHours,_that.category,_that.dueDays,_that.assignmentReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String engagementId,  String title,  String description,  String priority,  DateTime plannedStart,  DateTime plannedEnd,  String status,  double progress,  String assignedTo,  String assignedBy,  String requiredRole,  double estimatedHours,  String category,  int dueDays,  String? assignmentReason)?  $default,) {final _that = this;
switch (_that) {
case _AuditTaskModel() when $default != null:
return $default(_that.id,_that.engagementId,_that.title,_that.description,_that.priority,_that.plannedStart,_that.plannedEnd,_that.status,_that.progress,_that.assignedTo,_that.assignedBy,_that.requiredRole,_that.estimatedHours,_that.category,_that.dueDays,_that.assignmentReason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuditTaskModel implements AuditTaskModel {
  const _AuditTaskModel({required this.id, required this.engagementId, required this.title, required this.description, required this.priority, required this.plannedStart, required this.plannedEnd, required this.status, required this.progress, required this.assignedTo, required this.assignedBy, required this.requiredRole, required this.estimatedHours, required this.category, required this.dueDays, this.assignmentReason});
  factory _AuditTaskModel.fromJson(Map<String, dynamic> json) => _$AuditTaskModelFromJson(json);

@override final  String id;
@override final  String engagementId;
@override final  String title;
@override final  String description;
@override final  String priority;
@override final  DateTime plannedStart;
@override final  DateTime plannedEnd;
@override final  String status;
@override final  double progress;
@override final  String assignedTo;
@override final  String assignedBy;
@override final  String requiredRole;
@override final  double estimatedHours;
@override final  String category;
@override final  int dueDays;
@override final  String? assignmentReason;

/// Create a copy of AuditTaskModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuditTaskModelCopyWith<_AuditTaskModel> get copyWith => __$AuditTaskModelCopyWithImpl<_AuditTaskModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuditTaskModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuditTaskModel&&(identical(other.id, id) || other.id == id)&&(identical(other.engagementId, engagementId) || other.engagementId == engagementId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.plannedStart, plannedStart) || other.plannedStart == plannedStart)&&(identical(other.plannedEnd, plannedEnd) || other.plannedEnd == plannedEnd)&&(identical(other.status, status) || other.status == status)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.assignedTo, assignedTo) || other.assignedTo == assignedTo)&&(identical(other.assignedBy, assignedBy) || other.assignedBy == assignedBy)&&(identical(other.requiredRole, requiredRole) || other.requiredRole == requiredRole)&&(identical(other.estimatedHours, estimatedHours) || other.estimatedHours == estimatedHours)&&(identical(other.category, category) || other.category == category)&&(identical(other.dueDays, dueDays) || other.dueDays == dueDays)&&(identical(other.assignmentReason, assignmentReason) || other.assignmentReason == assignmentReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,engagementId,title,description,priority,plannedStart,plannedEnd,status,progress,assignedTo,assignedBy,requiredRole,estimatedHours,category,dueDays,assignmentReason);

@override
String toString() {
  return 'AuditTaskModel(id: $id, engagementId: $engagementId, title: $title, description: $description, priority: $priority, plannedStart: $plannedStart, plannedEnd: $plannedEnd, status: $status, progress: $progress, assignedTo: $assignedTo, assignedBy: $assignedBy, requiredRole: $requiredRole, estimatedHours: $estimatedHours, category: $category, dueDays: $dueDays, assignmentReason: $assignmentReason)';
}


}

/// @nodoc
abstract mixin class _$AuditTaskModelCopyWith<$Res> implements $AuditTaskModelCopyWith<$Res> {
  factory _$AuditTaskModelCopyWith(_AuditTaskModel value, $Res Function(_AuditTaskModel) _then) = __$AuditTaskModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String engagementId, String title, String description, String priority, DateTime plannedStart, DateTime plannedEnd, String status, double progress, String assignedTo, String assignedBy, String requiredRole, double estimatedHours, String category, int dueDays, String? assignmentReason
});




}
/// @nodoc
class __$AuditTaskModelCopyWithImpl<$Res>
    implements _$AuditTaskModelCopyWith<$Res> {
  __$AuditTaskModelCopyWithImpl(this._self, this._then);

  final _AuditTaskModel _self;
  final $Res Function(_AuditTaskModel) _then;

/// Create a copy of AuditTaskModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? engagementId = null,Object? title = null,Object? description = null,Object? priority = null,Object? plannedStart = null,Object? plannedEnd = null,Object? status = null,Object? progress = null,Object? assignedTo = null,Object? assignedBy = null,Object? requiredRole = null,Object? estimatedHours = null,Object? category = null,Object? dueDays = null,Object? assignmentReason = freezed,}) {
  return _then(_AuditTaskModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,engagementId: null == engagementId ? _self.engagementId : engagementId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String,plannedStart: null == plannedStart ? _self.plannedStart : plannedStart // ignore: cast_nullable_to_non_nullable
as DateTime,plannedEnd: null == plannedEnd ? _self.plannedEnd : plannedEnd // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,assignedTo: null == assignedTo ? _self.assignedTo : assignedTo // ignore: cast_nullable_to_non_nullable
as String,assignedBy: null == assignedBy ? _self.assignedBy : assignedBy // ignore: cast_nullable_to_non_nullable
as String,requiredRole: null == requiredRole ? _self.requiredRole : requiredRole // ignore: cast_nullable_to_non_nullable
as String,estimatedHours: null == estimatedHours ? _self.estimatedHours : estimatedHours // ignore: cast_nullable_to_non_nullable
as double,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,dueDays: null == dueDays ? _self.dueDays : dueDays // ignore: cast_nullable_to_non_nullable
as int,assignmentReason: freezed == assignmentReason ? _self.assignmentReason : assignmentReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$RiskModel {

 String get id; String get title; String get category; String get probability; String get impact; String get riskLevel; String get description; String get recommendation; String get source; String? get referenceId; String get status; DateTime? get identifiedAt;
/// Create a copy of RiskModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RiskModelCopyWith<RiskModel> get copyWith => _$RiskModelCopyWithImpl<RiskModel>(this as RiskModel, _$identity);

  /// Serializes this RiskModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RiskModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.category, category) || other.category == category)&&(identical(other.probability, probability) || other.probability == probability)&&(identical(other.impact, impact) || other.impact == impact)&&(identical(other.riskLevel, riskLevel) || other.riskLevel == riskLevel)&&(identical(other.description, description) || other.description == description)&&(identical(other.recommendation, recommendation) || other.recommendation == recommendation)&&(identical(other.source, source) || other.source == source)&&(identical(other.referenceId, referenceId) || other.referenceId == referenceId)&&(identical(other.status, status) || other.status == status)&&(identical(other.identifiedAt, identifiedAt) || other.identifiedAt == identifiedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,category,probability,impact,riskLevel,description,recommendation,source,referenceId,status,identifiedAt);

@override
String toString() {
  return 'RiskModel(id: $id, title: $title, category: $category, probability: $probability, impact: $impact, riskLevel: $riskLevel, description: $description, recommendation: $recommendation, source: $source, referenceId: $referenceId, status: $status, identifiedAt: $identifiedAt)';
}


}

/// @nodoc
abstract mixin class $RiskModelCopyWith<$Res>  {
  factory $RiskModelCopyWith(RiskModel value, $Res Function(RiskModel) _then) = _$RiskModelCopyWithImpl;
@useResult
$Res call({
 String id, String title, String category, String probability, String impact, String riskLevel, String description, String recommendation, String source, String? referenceId, String status, DateTime? identifiedAt
});




}
/// @nodoc
class _$RiskModelCopyWithImpl<$Res>
    implements $RiskModelCopyWith<$Res> {
  _$RiskModelCopyWithImpl(this._self, this._then);

  final RiskModel _self;
  final $Res Function(RiskModel) _then;

/// Create a copy of RiskModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? category = null,Object? probability = null,Object? impact = null,Object? riskLevel = null,Object? description = null,Object? recommendation = null,Object? source = null,Object? referenceId = freezed,Object? status = null,Object? identifiedAt = freezed,}) {
  return _then(RiskModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,probability: null == probability ? _self.probability : probability // ignore: cast_nullable_to_non_nullable
as String,impact: null == impact ? _self.impact : impact // ignore: cast_nullable_to_non_nullable
as String,riskLevel: null == riskLevel ? _self.riskLevel : riskLevel // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,recommendation: null == recommendation ? _self.recommendation : recommendation // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,referenceId: freezed == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,identifiedAt: freezed == identifiedAt ? _self.identifiedAt : identifiedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [RiskModel].
extension RiskModelPatterns on RiskModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RiskModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RiskModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RiskModel value)  $default,){
final _that = this;
switch (_that) {
case _RiskModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RiskModel value)?  $default,){
final _that = this;
switch (_that) {
case _RiskModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String category,  String probability,  String impact,  String riskLevel,  String description,  String recommendation,  String source,  String? referenceId,  String status,  DateTime? identifiedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RiskModel() when $default != null:
return $default(_that.id,_that.title,_that.category,_that.probability,_that.impact,_that.riskLevel,_that.description,_that.recommendation,_that.source,_that.referenceId,_that.status,_that.identifiedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String category,  String probability,  String impact,  String riskLevel,  String description,  String recommendation,  String source,  String? referenceId,  String status,  DateTime? identifiedAt)  $default,) {final _that = this;
switch (_that) {
case _RiskModel():
return $default(_that.id,_that.title,_that.category,_that.probability,_that.impact,_that.riskLevel,_that.description,_that.recommendation,_that.source,_that.referenceId,_that.status,_that.identifiedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String category,  String probability,  String impact,  String riskLevel,  String description,  String recommendation,  String source,  String? referenceId,  String status,  DateTime? identifiedAt)?  $default,) {final _that = this;
switch (_that) {
case _RiskModel() when $default != null:
return $default(_that.id,_that.title,_that.category,_that.probability,_that.impact,_that.riskLevel,_that.description,_that.recommendation,_that.source,_that.referenceId,_that.status,_that.identifiedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RiskModel implements RiskModel {
  const _RiskModel({required this.id, required this.title, required this.category, required this.probability, required this.impact, required this.riskLevel, required this.description, required this.recommendation, this.source = 'manual', this.referenceId, this.status = 'Open', this.identifiedAt});
  factory _RiskModel.fromJson(Map<String, dynamic> json) => _$RiskModelFromJson(json);

@override final  String id;
@override final  String title;
@override final  String category;
@override final  String probability;
@override final  String impact;
@override final  String riskLevel;
@override final  String description;
@override final  String recommendation;
@override@JsonKey() final  String source;
@override final  String? referenceId;
@override@JsonKey() final  String status;
@override final  DateTime? identifiedAt;

/// Create a copy of RiskModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RiskModelCopyWith<_RiskModel> get copyWith => __$RiskModelCopyWithImpl<_RiskModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RiskModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RiskModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.category, category) || other.category == category)&&(identical(other.probability, probability) || other.probability == probability)&&(identical(other.impact, impact) || other.impact == impact)&&(identical(other.riskLevel, riskLevel) || other.riskLevel == riskLevel)&&(identical(other.description, description) || other.description == description)&&(identical(other.recommendation, recommendation) || other.recommendation == recommendation)&&(identical(other.source, source) || other.source == source)&&(identical(other.referenceId, referenceId) || other.referenceId == referenceId)&&(identical(other.status, status) || other.status == status)&&(identical(other.identifiedAt, identifiedAt) || other.identifiedAt == identifiedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,category,probability,impact,riskLevel,description,recommendation,source,referenceId,status,identifiedAt);

@override
String toString() {
  return 'RiskModel(id: $id, title: $title, category: $category, probability: $probability, impact: $impact, riskLevel: $riskLevel, description: $description, recommendation: $recommendation, source: $source, referenceId: $referenceId, status: $status, identifiedAt: $identifiedAt)';
}


}

/// @nodoc
abstract mixin class _$RiskModelCopyWith<$Res> implements $RiskModelCopyWith<$Res> {
  factory _$RiskModelCopyWith(_RiskModel value, $Res Function(_RiskModel) _then) = __$RiskModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String category, String probability, String impact, String riskLevel, String description, String recommendation, String source, String? referenceId, String status, DateTime? identifiedAt
});




}
/// @nodoc
class __$RiskModelCopyWithImpl<$Res>
    implements _$RiskModelCopyWith<$Res> {
  __$RiskModelCopyWithImpl(this._self, this._then);

  final _RiskModel _self;
  final $Res Function(_RiskModel) _then;

/// Create a copy of RiskModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? category = null,Object? probability = null,Object? impact = null,Object? riskLevel = null,Object? description = null,Object? recommendation = null,Object? source = null,Object? referenceId = freezed,Object? status = null,Object? identifiedAt = freezed,}) {
  return _then(_RiskModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,probability: null == probability ? _self.probability : probability // ignore: cast_nullable_to_non_nullable
as String,impact: null == impact ? _self.impact : impact // ignore: cast_nullable_to_non_nullable
as String,riskLevel: null == riskLevel ? _self.riskLevel : riskLevel // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,recommendation: null == recommendation ? _self.recommendation : recommendation // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,referenceId: freezed == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,identifiedAt: freezed == identifiedAt ? _self.identifiedAt : identifiedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$WorkingPaperModel {

 String get id; String get title; String get area; String get objective; String get procedure; String get result; String get conclusion; String get status;
/// Create a copy of WorkingPaperModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkingPaperModelCopyWith<WorkingPaperModel> get copyWith => _$WorkingPaperModelCopyWithImpl<WorkingPaperModel>(this as WorkingPaperModel, _$identity);

  /// Serializes this WorkingPaperModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkingPaperModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.area, area) || other.area == area)&&(identical(other.objective, objective) || other.objective == objective)&&(identical(other.procedure, procedure) || other.procedure == procedure)&&(identical(other.result, result) || other.result == result)&&(identical(other.conclusion, conclusion) || other.conclusion == conclusion)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,area,objective,procedure,result,conclusion,status);

@override
String toString() {
  return 'WorkingPaperModel(id: $id, title: $title, area: $area, objective: $objective, procedure: $procedure, result: $result, conclusion: $conclusion, status: $status)';
}


}

/// @nodoc
abstract mixin class $WorkingPaperModelCopyWith<$Res>  {
  factory $WorkingPaperModelCopyWith(WorkingPaperModel value, $Res Function(WorkingPaperModel) _then) = _$WorkingPaperModelCopyWithImpl;
@useResult
$Res call({
 String id, String title, String area, String objective, String procedure, String result, String conclusion, String status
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
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? area = null,Object? objective = null,Object? procedure = null,Object? result = null,Object? conclusion = null,Object? status = null,}) {
  return _then(WorkingPaperModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,area: null == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as String,objective: null == objective ? _self.objective : objective // ignore: cast_nullable_to_non_nullable
as String,procedure: null == procedure ? _self.procedure : procedure // ignore: cast_nullable_to_non_nullable
as String,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String,conclusion: null == conclusion ? _self.conclusion : conclusion // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String area,  String objective,  String procedure,  String result,  String conclusion,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkingPaperModel() when $default != null:
return $default(_that.id,_that.title,_that.area,_that.objective,_that.procedure,_that.result,_that.conclusion,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String area,  String objective,  String procedure,  String result,  String conclusion,  String status)  $default,) {final _that = this;
switch (_that) {
case _WorkingPaperModel():
return $default(_that.id,_that.title,_that.area,_that.objective,_that.procedure,_that.result,_that.conclusion,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String area,  String objective,  String procedure,  String result,  String conclusion,  String status)?  $default,) {final _that = this;
switch (_that) {
case _WorkingPaperModel() when $default != null:
return $default(_that.id,_that.title,_that.area,_that.objective,_that.procedure,_that.result,_that.conclusion,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkingPaperModel implements WorkingPaperModel {
  const _WorkingPaperModel({required this.id, required this.title, required this.area, required this.objective, required this.procedure, required this.result, required this.conclusion, required this.status});
  factory _WorkingPaperModel.fromJson(Map<String, dynamic> json) => _$WorkingPaperModelFromJson(json);

@override final  String id;
@override final  String title;
@override final  String area;
@override final  String objective;
@override final  String procedure;
@override final  String result;
@override final  String conclusion;
@override final  String status;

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkingPaperModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.area, area) || other.area == area)&&(identical(other.objective, objective) || other.objective == objective)&&(identical(other.procedure, procedure) || other.procedure == procedure)&&(identical(other.result, result) || other.result == result)&&(identical(other.conclusion, conclusion) || other.conclusion == conclusion)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,area,objective,procedure,result,conclusion,status);

@override
String toString() {
  return 'WorkingPaperModel(id: $id, title: $title, area: $area, objective: $objective, procedure: $procedure, result: $result, conclusion: $conclusion, status: $status)';
}


}

/// @nodoc
abstract mixin class _$WorkingPaperModelCopyWith<$Res> implements $WorkingPaperModelCopyWith<$Res> {
  factory _$WorkingPaperModelCopyWith(_WorkingPaperModel value, $Res Function(_WorkingPaperModel) _then) = __$WorkingPaperModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String area, String objective, String procedure, String result, String conclusion, String status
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
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? area = null,Object? objective = null,Object? procedure = null,Object? result = null,Object? conclusion = null,Object? status = null,}) {
  return _then(_WorkingPaperModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,area: null == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as String,objective: null == objective ? _self.objective : objective // ignore: cast_nullable_to_non_nullable
as String,procedure: null == procedure ? _self.procedure : procedure // ignore: cast_nullable_to_non_nullable
as String,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String,conclusion: null == conclusion ? _self.conclusion : conclusion // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$FindingModel {

 String get id; String get title; String get description; String get severity; String get rootCause; String get impact; String get recommendation; String get responsibleDepartment; DateTime get targetDate; String get status;
/// Create a copy of FindingModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FindingModelCopyWith<FindingModel> get copyWith => _$FindingModelCopyWithImpl<FindingModel>(this as FindingModel, _$identity);

  /// Serializes this FindingModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FindingModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.rootCause, rootCause) || other.rootCause == rootCause)&&(identical(other.impact, impact) || other.impact == impact)&&(identical(other.recommendation, recommendation) || other.recommendation == recommendation)&&(identical(other.responsibleDepartment, responsibleDepartment) || other.responsibleDepartment == responsibleDepartment)&&(identical(other.targetDate, targetDate) || other.targetDate == targetDate)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,severity,rootCause,impact,recommendation,responsibleDepartment,targetDate,status);

@override
String toString() {
  return 'FindingModel(id: $id, title: $title, description: $description, severity: $severity, rootCause: $rootCause, impact: $impact, recommendation: $recommendation, responsibleDepartment: $responsibleDepartment, targetDate: $targetDate, status: $status)';
}


}

/// @nodoc
abstract mixin class $FindingModelCopyWith<$Res>  {
  factory $FindingModelCopyWith(FindingModel value, $Res Function(FindingModel) _then) = _$FindingModelCopyWithImpl;
@useResult
$Res call({
 String id, String title, String description, String severity, String rootCause, String impact, String recommendation, String responsibleDepartment, DateTime targetDate, String status
});




}
/// @nodoc
class _$FindingModelCopyWithImpl<$Res>
    implements $FindingModelCopyWith<$Res> {
  _$FindingModelCopyWithImpl(this._self, this._then);

  final FindingModel _self;
  final $Res Function(FindingModel) _then;

/// Create a copy of FindingModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = null,Object? severity = null,Object? rootCause = null,Object? impact = null,Object? recommendation = null,Object? responsibleDepartment = null,Object? targetDate = null,Object? status = null,}) {
  return _then(FindingModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as String,rootCause: null == rootCause ? _self.rootCause : rootCause // ignore: cast_nullable_to_non_nullable
as String,impact: null == impact ? _self.impact : impact // ignore: cast_nullable_to_non_nullable
as String,recommendation: null == recommendation ? _self.recommendation : recommendation // ignore: cast_nullable_to_non_nullable
as String,responsibleDepartment: null == responsibleDepartment ? _self.responsibleDepartment : responsibleDepartment // ignore: cast_nullable_to_non_nullable
as String,targetDate: null == targetDate ? _self.targetDate : targetDate // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FindingModel].
extension FindingModelPatterns on FindingModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FindingModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FindingModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FindingModel value)  $default,){
final _that = this;
switch (_that) {
case _FindingModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FindingModel value)?  $default,){
final _that = this;
switch (_that) {
case _FindingModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String description,  String severity,  String rootCause,  String impact,  String recommendation,  String responsibleDepartment,  DateTime targetDate,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FindingModel() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.severity,_that.rootCause,_that.impact,_that.recommendation,_that.responsibleDepartment,_that.targetDate,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String description,  String severity,  String rootCause,  String impact,  String recommendation,  String responsibleDepartment,  DateTime targetDate,  String status)  $default,) {final _that = this;
switch (_that) {
case _FindingModel():
return $default(_that.id,_that.title,_that.description,_that.severity,_that.rootCause,_that.impact,_that.recommendation,_that.responsibleDepartment,_that.targetDate,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String description,  String severity,  String rootCause,  String impact,  String recommendation,  String responsibleDepartment,  DateTime targetDate,  String status)?  $default,) {final _that = this;
switch (_that) {
case _FindingModel() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.severity,_that.rootCause,_that.impact,_that.recommendation,_that.responsibleDepartment,_that.targetDate,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FindingModel implements FindingModel {
  const _FindingModel({required this.id, required this.title, required this.description, required this.severity, required this.rootCause, required this.impact, required this.recommendation, required this.responsibleDepartment, required this.targetDate, required this.status});
  factory _FindingModel.fromJson(Map<String, dynamic> json) => _$FindingModelFromJson(json);

@override final  String id;
@override final  String title;
@override final  String description;
@override final  String severity;
@override final  String rootCause;
@override final  String impact;
@override final  String recommendation;
@override final  String responsibleDepartment;
@override final  DateTime targetDate;
@override final  String status;

/// Create a copy of FindingModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FindingModelCopyWith<_FindingModel> get copyWith => __$FindingModelCopyWithImpl<_FindingModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FindingModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FindingModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.rootCause, rootCause) || other.rootCause == rootCause)&&(identical(other.impact, impact) || other.impact == impact)&&(identical(other.recommendation, recommendation) || other.recommendation == recommendation)&&(identical(other.responsibleDepartment, responsibleDepartment) || other.responsibleDepartment == responsibleDepartment)&&(identical(other.targetDate, targetDate) || other.targetDate == targetDate)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,severity,rootCause,impact,recommendation,responsibleDepartment,targetDate,status);

@override
String toString() {
  return 'FindingModel(id: $id, title: $title, description: $description, severity: $severity, rootCause: $rootCause, impact: $impact, recommendation: $recommendation, responsibleDepartment: $responsibleDepartment, targetDate: $targetDate, status: $status)';
}


}

/// @nodoc
abstract mixin class _$FindingModelCopyWith<$Res> implements $FindingModelCopyWith<$Res> {
  factory _$FindingModelCopyWith(_FindingModel value, $Res Function(_FindingModel) _then) = __$FindingModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String description, String severity, String rootCause, String impact, String recommendation, String responsibleDepartment, DateTime targetDate, String status
});




}
/// @nodoc
class __$FindingModelCopyWithImpl<$Res>
    implements _$FindingModelCopyWith<$Res> {
  __$FindingModelCopyWithImpl(this._self, this._then);

  final _FindingModel _self;
  final $Res Function(_FindingModel) _then;

/// Create a copy of FindingModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? severity = null,Object? rootCause = null,Object? impact = null,Object? recommendation = null,Object? responsibleDepartment = null,Object? targetDate = null,Object? status = null,}) {
  return _then(_FindingModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as String,rootCause: null == rootCause ? _self.rootCause : rootCause // ignore: cast_nullable_to_non_nullable
as String,impact: null == impact ? _self.impact : impact // ignore: cast_nullable_to_non_nullable
as String,recommendation: null == recommendation ? _self.recommendation : recommendation // ignore: cast_nullable_to_non_nullable
as String,responsibleDepartment: null == responsibleDepartment ? _self.responsibleDepartment : responsibleDepartment // ignore: cast_nullable_to_non_nullable
as String,targetDate: null == targetDate ? _self.targetDate : targetDate // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CorrectiveActionModel {

 String get id; String get findingId; String get status; String get description;
/// Create a copy of CorrectiveActionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CorrectiveActionModelCopyWith<CorrectiveActionModel> get copyWith => _$CorrectiveActionModelCopyWithImpl<CorrectiveActionModel>(this as CorrectiveActionModel, _$identity);

  /// Serializes this CorrectiveActionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CorrectiveActionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.findingId, findingId) || other.findingId == findingId)&&(identical(other.status, status) || other.status == status)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,findingId,status,description);

@override
String toString() {
  return 'CorrectiveActionModel(id: $id, findingId: $findingId, status: $status, description: $description)';
}


}

/// @nodoc
abstract mixin class $CorrectiveActionModelCopyWith<$Res>  {
  factory $CorrectiveActionModelCopyWith(CorrectiveActionModel value, $Res Function(CorrectiveActionModel) _then) = _$CorrectiveActionModelCopyWithImpl;
@useResult
$Res call({
 String id, String findingId, String status, String description
});




}
/// @nodoc
class _$CorrectiveActionModelCopyWithImpl<$Res>
    implements $CorrectiveActionModelCopyWith<$Res> {
  _$CorrectiveActionModelCopyWithImpl(this._self, this._then);

  final CorrectiveActionModel _self;
  final $Res Function(CorrectiveActionModel) _then;

/// Create a copy of CorrectiveActionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? findingId = null,Object? status = null,Object? description = null,}) {
  return _then(CorrectiveActionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,findingId: null == findingId ? _self.findingId : findingId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CorrectiveActionModel].
extension CorrectiveActionModelPatterns on CorrectiveActionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CorrectiveActionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CorrectiveActionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CorrectiveActionModel value)  $default,){
final _that = this;
switch (_that) {
case _CorrectiveActionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CorrectiveActionModel value)?  $default,){
final _that = this;
switch (_that) {
case _CorrectiveActionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String findingId,  String status,  String description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CorrectiveActionModel() when $default != null:
return $default(_that.id,_that.findingId,_that.status,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String findingId,  String status,  String description)  $default,) {final _that = this;
switch (_that) {
case _CorrectiveActionModel():
return $default(_that.id,_that.findingId,_that.status,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String findingId,  String status,  String description)?  $default,) {final _that = this;
switch (_that) {
case _CorrectiveActionModel() when $default != null:
return $default(_that.id,_that.findingId,_that.status,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CorrectiveActionModel implements CorrectiveActionModel {
  const _CorrectiveActionModel({required this.id, required this.findingId, required this.status, required this.description});
  factory _CorrectiveActionModel.fromJson(Map<String, dynamic> json) => _$CorrectiveActionModelFromJson(json);

@override final  String id;
@override final  String findingId;
@override final  String status;
@override final  String description;

/// Create a copy of CorrectiveActionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CorrectiveActionModelCopyWith<_CorrectiveActionModel> get copyWith => __$CorrectiveActionModelCopyWithImpl<_CorrectiveActionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CorrectiveActionModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CorrectiveActionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.findingId, findingId) || other.findingId == findingId)&&(identical(other.status, status) || other.status == status)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,findingId,status,description);

@override
String toString() {
  return 'CorrectiveActionModel(id: $id, findingId: $findingId, status: $status, description: $description)';
}


}

/// @nodoc
abstract mixin class _$CorrectiveActionModelCopyWith<$Res> implements $CorrectiveActionModelCopyWith<$Res> {
  factory _$CorrectiveActionModelCopyWith(_CorrectiveActionModel value, $Res Function(_CorrectiveActionModel) _then) = __$CorrectiveActionModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String findingId, String status, String description
});




}
/// @nodoc
class __$CorrectiveActionModelCopyWithImpl<$Res>
    implements _$CorrectiveActionModelCopyWith<$Res> {
  __$CorrectiveActionModelCopyWithImpl(this._self, this._then);

  final _CorrectiveActionModel _self;
  final $Res Function(_CorrectiveActionModel) _then;

/// Create a copy of CorrectiveActionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? findingId = null,Object? status = null,Object? description = null,}) {
  return _then(_CorrectiveActionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,findingId: null == findingId ? _self.findingId : findingId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
