// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'service_template_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ServiceStepTemplate {

 String get id; String get stepName; String get defaultAssignedRole; int get estimatedDurationDays;
/// Create a copy of ServiceStepTemplate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServiceStepTemplateCopyWith<ServiceStepTemplate> get copyWith => _$ServiceStepTemplateCopyWithImpl<ServiceStepTemplate>(this as ServiceStepTemplate, _$identity);

  /// Serializes this ServiceStepTemplate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServiceStepTemplate&&(identical(other.id, id) || other.id == id)&&(identical(other.stepName, stepName) || other.stepName == stepName)&&(identical(other.defaultAssignedRole, defaultAssignedRole) || other.defaultAssignedRole == defaultAssignedRole)&&(identical(other.estimatedDurationDays, estimatedDurationDays) || other.estimatedDurationDays == estimatedDurationDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,stepName,defaultAssignedRole,estimatedDurationDays);

@override
String toString() {
  return 'ServiceStepTemplate(id: $id, stepName: $stepName, defaultAssignedRole: $defaultAssignedRole, estimatedDurationDays: $estimatedDurationDays)';
}


}

/// @nodoc
abstract mixin class $ServiceStepTemplateCopyWith<$Res>  {
  factory $ServiceStepTemplateCopyWith(ServiceStepTemplate value, $Res Function(ServiceStepTemplate) _then) = _$ServiceStepTemplateCopyWithImpl;
@useResult
$Res call({
 String id, String stepName, String defaultAssignedRole, int estimatedDurationDays
});




}
/// @nodoc
class _$ServiceStepTemplateCopyWithImpl<$Res>
    implements $ServiceStepTemplateCopyWith<$Res> {
  _$ServiceStepTemplateCopyWithImpl(this._self, this._then);

  final ServiceStepTemplate _self;
  final $Res Function(ServiceStepTemplate) _then;

/// Create a copy of ServiceStepTemplate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? stepName = null,Object? defaultAssignedRole = null,Object? estimatedDurationDays = null,}) {
  return _then(ServiceStepTemplate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,stepName: null == stepName ? _self.stepName : stepName // ignore: cast_nullable_to_non_nullable
as String,defaultAssignedRole: null == defaultAssignedRole ? _self.defaultAssignedRole : defaultAssignedRole // ignore: cast_nullable_to_non_nullable
as String,estimatedDurationDays: null == estimatedDurationDays ? _self.estimatedDurationDays : estimatedDurationDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ServiceStepTemplate].
extension ServiceStepTemplatePatterns on ServiceStepTemplate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServiceStepTemplate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServiceStepTemplate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServiceStepTemplate value)  $default,){
final _that = this;
switch (_that) {
case _ServiceStepTemplate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServiceStepTemplate value)?  $default,){
final _that = this;
switch (_that) {
case _ServiceStepTemplate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String stepName,  String defaultAssignedRole,  int estimatedDurationDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServiceStepTemplate() when $default != null:
return $default(_that.id,_that.stepName,_that.defaultAssignedRole,_that.estimatedDurationDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String stepName,  String defaultAssignedRole,  int estimatedDurationDays)  $default,) {final _that = this;
switch (_that) {
case _ServiceStepTemplate():
return $default(_that.id,_that.stepName,_that.defaultAssignedRole,_that.estimatedDurationDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String stepName,  String defaultAssignedRole,  int estimatedDurationDays)?  $default,) {final _that = this;
switch (_that) {
case _ServiceStepTemplate() when $default != null:
return $default(_that.id,_that.stepName,_that.defaultAssignedRole,_that.estimatedDurationDays);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServiceStepTemplate implements ServiceStepTemplate {
  const _ServiceStepTemplate({required this.id, required this.stepName, required this.defaultAssignedRole, required this.estimatedDurationDays});
  factory _ServiceStepTemplate.fromJson(Map<String, dynamic> json) => _$ServiceStepTemplateFromJson(json);

@override final  String id;
@override final  String stepName;
@override final  String defaultAssignedRole;
@override final  int estimatedDurationDays;

/// Create a copy of ServiceStepTemplate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServiceStepTemplateCopyWith<_ServiceStepTemplate> get copyWith => __$ServiceStepTemplateCopyWithImpl<_ServiceStepTemplate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServiceStepTemplateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServiceStepTemplate&&(identical(other.id, id) || other.id == id)&&(identical(other.stepName, stepName) || other.stepName == stepName)&&(identical(other.defaultAssignedRole, defaultAssignedRole) || other.defaultAssignedRole == defaultAssignedRole)&&(identical(other.estimatedDurationDays, estimatedDurationDays) || other.estimatedDurationDays == estimatedDurationDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,stepName,defaultAssignedRole,estimatedDurationDays);

@override
String toString() {
  return 'ServiceStepTemplate(id: $id, stepName: $stepName, defaultAssignedRole: $defaultAssignedRole, estimatedDurationDays: $estimatedDurationDays)';
}


}

/// @nodoc
abstract mixin class _$ServiceStepTemplateCopyWith<$Res> implements $ServiceStepTemplateCopyWith<$Res> {
  factory _$ServiceStepTemplateCopyWith(_ServiceStepTemplate value, $Res Function(_ServiceStepTemplate) _then) = __$ServiceStepTemplateCopyWithImpl;
@override @useResult
$Res call({
 String id, String stepName, String defaultAssignedRole, int estimatedDurationDays
});




}
/// @nodoc
class __$ServiceStepTemplateCopyWithImpl<$Res>
    implements _$ServiceStepTemplateCopyWith<$Res> {
  __$ServiceStepTemplateCopyWithImpl(this._self, this._then);

  final _ServiceStepTemplate _self;
  final $Res Function(_ServiceStepTemplate) _then;

/// Create a copy of ServiceStepTemplate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? stepName = null,Object? defaultAssignedRole = null,Object? estimatedDurationDays = null,}) {
  return _then(_ServiceStepTemplate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,stepName: null == stepName ? _self.stepName : stepName // ignore: cast_nullable_to_non_nullable
as String,defaultAssignedRole: null == defaultAssignedRole ? _self.defaultAssignedRole : defaultAssignedRole // ignore: cast_nullable_to_non_nullable
as String,estimatedDurationDays: null == estimatedDurationDays ? _self.estimatedDurationDays : estimatedDurationDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ServiceTemplateModel {

 String get id; String get serviceName; String get description; List<ServiceStepTemplate> get defaultSteps; String get category; String get contractBoilerplate;
/// Create a copy of ServiceTemplateModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServiceTemplateModelCopyWith<ServiceTemplateModel> get copyWith => _$ServiceTemplateModelCopyWithImpl<ServiceTemplateModel>(this as ServiceTemplateModel, _$identity);

  /// Serializes this ServiceTemplateModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServiceTemplateModel&&(identical(other.id, id) || other.id == id)&&(identical(other.serviceName, serviceName) || other.serviceName == serviceName)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.defaultSteps, defaultSteps)&&(identical(other.category, category) || other.category == category)&&(identical(other.contractBoilerplate, contractBoilerplate) || other.contractBoilerplate == contractBoilerplate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,serviceName,description,const DeepCollectionEquality().hash(defaultSteps),category,contractBoilerplate);

@override
String toString() {
  return 'ServiceTemplateModel(id: $id, serviceName: $serviceName, description: $description, defaultSteps: $defaultSteps, category: $category, contractBoilerplate: $contractBoilerplate)';
}


}

/// @nodoc
abstract mixin class $ServiceTemplateModelCopyWith<$Res>  {
  factory $ServiceTemplateModelCopyWith(ServiceTemplateModel value, $Res Function(ServiceTemplateModel) _then) = _$ServiceTemplateModelCopyWithImpl;
@useResult
$Res call({
 String id, String serviceName, String description, List<ServiceStepTemplate> defaultSteps, String category, String contractBoilerplate
});




}
/// @nodoc
class _$ServiceTemplateModelCopyWithImpl<$Res>
    implements $ServiceTemplateModelCopyWith<$Res> {
  _$ServiceTemplateModelCopyWithImpl(this._self, this._then);

  final ServiceTemplateModel _self;
  final $Res Function(ServiceTemplateModel) _then;

/// Create a copy of ServiceTemplateModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? serviceName = null,Object? description = null,Object? defaultSteps = null,Object? category = null,Object? contractBoilerplate = null,}) {
  return _then(ServiceTemplateModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,serviceName: null == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,defaultSteps: null == defaultSteps ? _self.defaultSteps : defaultSteps // ignore: cast_nullable_to_non_nullable
as List<ServiceStepTemplate>,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,contractBoilerplate: null == contractBoilerplate ? _self.contractBoilerplate : contractBoilerplate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ServiceTemplateModel].
extension ServiceTemplateModelPatterns on ServiceTemplateModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServiceTemplateModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServiceTemplateModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServiceTemplateModel value)  $default,){
final _that = this;
switch (_that) {
case _ServiceTemplateModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServiceTemplateModel value)?  $default,){
final _that = this;
switch (_that) {
case _ServiceTemplateModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String serviceName,  String description,  List<ServiceStepTemplate> defaultSteps,  String category,  String contractBoilerplate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServiceTemplateModel() when $default != null:
return $default(_that.id,_that.serviceName,_that.description,_that.defaultSteps,_that.category,_that.contractBoilerplate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String serviceName,  String description,  List<ServiceStepTemplate> defaultSteps,  String category,  String contractBoilerplate)  $default,) {final _that = this;
switch (_that) {
case _ServiceTemplateModel():
return $default(_that.id,_that.serviceName,_that.description,_that.defaultSteps,_that.category,_that.contractBoilerplate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String serviceName,  String description,  List<ServiceStepTemplate> defaultSteps,  String category,  String contractBoilerplate)?  $default,) {final _that = this;
switch (_that) {
case _ServiceTemplateModel() when $default != null:
return $default(_that.id,_that.serviceName,_that.description,_that.defaultSteps,_that.category,_that.contractBoilerplate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServiceTemplateModel implements ServiceTemplateModel {
  const _ServiceTemplateModel({required this.id, required this.serviceName, required this.description,  List<ServiceStepTemplate> defaultSteps = const [], required this.category, this.contractBoilerplate = ''}): _defaultSteps = defaultSteps;
  factory _ServiceTemplateModel.fromJson(Map<String, dynamic> json) => _$ServiceTemplateModelFromJson(json);

@override final  String id;
@override final  String serviceName;
@override final  String description;
 final  List<ServiceStepTemplate> _defaultSteps;
@override@JsonKey() List<ServiceStepTemplate> get defaultSteps {
  if (_defaultSteps is EqualUnmodifiableListView) return _defaultSteps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_defaultSteps);
}

@override final  String category;
@override@JsonKey() final  String contractBoilerplate;

/// Create a copy of ServiceTemplateModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServiceTemplateModelCopyWith<_ServiceTemplateModel> get copyWith => __$ServiceTemplateModelCopyWithImpl<_ServiceTemplateModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServiceTemplateModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServiceTemplateModel&&(identical(other.id, id) || other.id == id)&&(identical(other.serviceName, serviceName) || other.serviceName == serviceName)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other._defaultSteps, _defaultSteps)&&(identical(other.category, category) || other.category == category)&&(identical(other.contractBoilerplate, contractBoilerplate) || other.contractBoilerplate == contractBoilerplate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,serviceName,description,const DeepCollectionEquality().hash(_defaultSteps),category,contractBoilerplate);

@override
String toString() {
  return 'ServiceTemplateModel(id: $id, serviceName: $serviceName, description: $description, defaultSteps: $defaultSteps, category: $category, contractBoilerplate: $contractBoilerplate)';
}


}

/// @nodoc
abstract mixin class _$ServiceTemplateModelCopyWith<$Res> implements $ServiceTemplateModelCopyWith<$Res> {
  factory _$ServiceTemplateModelCopyWith(_ServiceTemplateModel value, $Res Function(_ServiceTemplateModel) _then) = __$ServiceTemplateModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String serviceName, String description, List<ServiceStepTemplate> defaultSteps, String category, String contractBoilerplate
});




}
/// @nodoc
class __$ServiceTemplateModelCopyWithImpl<$Res>
    implements _$ServiceTemplateModelCopyWith<$Res> {
  __$ServiceTemplateModelCopyWithImpl(this._self, this._then);

  final _ServiceTemplateModel _self;
  final $Res Function(_ServiceTemplateModel) _then;

/// Create a copy of ServiceTemplateModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? serviceName = null,Object? description = null,Object? defaultSteps = null,Object? category = null,Object? contractBoilerplate = null,}) {
  return _then(_ServiceTemplateModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,serviceName: null == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,defaultSteps: null == defaultSteps ? _self._defaultSteps : defaultSteps // ignore: cast_nullable_to_non_nullable
as List<ServiceStepTemplate>,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,contractBoilerplate: null == contractBoilerplate ? _self.contractBoilerplate : contractBoilerplate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
