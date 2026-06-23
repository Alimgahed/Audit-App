// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'document_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DocumentModel {

 String get id; String get documentCode; String? get documentNumber; String get name; String get category; String get uploaderId; DateTime get uploadDate; DateTime? get startDate; DateTime? get expiryDate; String get status; String? get clientId; String? get clientName; String? get engagementId; String? get attachmentUrl; List<DocumentVersionModel> get versions;
/// Create a copy of DocumentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DocumentModelCopyWith<DocumentModel> get copyWith => _$DocumentModelCopyWithImpl<DocumentModel>(this as DocumentModel, _$identity);

  /// Serializes this DocumentModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DocumentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.documentCode, documentCode) || other.documentCode == documentCode)&&(identical(other.documentNumber, documentNumber) || other.documentNumber == documentNumber)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.uploaderId, uploaderId) || other.uploaderId == uploaderId)&&(identical(other.uploadDate, uploadDate) || other.uploadDate == uploadDate)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.clientName, clientName) || other.clientName == clientName)&&(identical(other.engagementId, engagementId) || other.engagementId == engagementId)&&(identical(other.attachmentUrl, attachmentUrl) || other.attachmentUrl == attachmentUrl)&&const DeepCollectionEquality().equals(other.versions, versions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,documentCode,documentNumber,name,category,uploaderId,uploadDate,startDate,expiryDate,status,clientId,clientName,engagementId,attachmentUrl,const DeepCollectionEquality().hash(versions));

@override
String toString() {
  return 'DocumentModel(id: $id, documentCode: $documentCode, documentNumber: $documentNumber, name: $name, category: $category, uploaderId: $uploaderId, uploadDate: $uploadDate, startDate: $startDate, expiryDate: $expiryDate, status: $status, clientId: $clientId, clientName: $clientName, engagementId: $engagementId, attachmentUrl: $attachmentUrl, versions: $versions)';
}


}

/// @nodoc
abstract mixin class $DocumentModelCopyWith<$Res>  {
  factory $DocumentModelCopyWith(DocumentModel value, $Res Function(DocumentModel) _then) = _$DocumentModelCopyWithImpl;
@useResult
$Res call({
 String id, String documentCode, String? documentNumber, String name, String category, String uploaderId, DateTime uploadDate, DateTime? startDate, DateTime? expiryDate, String status, String? clientId, String? clientName, String? engagementId, String? attachmentUrl, List<DocumentVersionModel> versions
});




}
/// @nodoc
class _$DocumentModelCopyWithImpl<$Res>
    implements $DocumentModelCopyWith<$Res> {
  _$DocumentModelCopyWithImpl(this._self, this._then);

  final DocumentModel _self;
  final $Res Function(DocumentModel) _then;

/// Create a copy of DocumentModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? documentCode = null,Object? documentNumber = freezed,Object? name = null,Object? category = null,Object? uploaderId = null,Object? uploadDate = null,Object? startDate = freezed,Object? expiryDate = freezed,Object? status = null,Object? clientId = freezed,Object? clientName = freezed,Object? engagementId = freezed,Object? attachmentUrl = freezed,Object? versions = null,}) {
  return _then(DocumentModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,documentCode: null == documentCode ? _self.documentCode : documentCode // ignore: cast_nullable_to_non_nullable
as String,documentNumber: freezed == documentNumber ? _self.documentNumber : documentNumber // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,uploaderId: null == uploaderId ? _self.uploaderId : uploaderId // ignore: cast_nullable_to_non_nullable
as String,uploadDate: null == uploadDate ? _self.uploadDate : uploadDate // ignore: cast_nullable_to_non_nullable
as DateTime,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String?,clientName: freezed == clientName ? _self.clientName : clientName // ignore: cast_nullable_to_non_nullable
as String?,engagementId: freezed == engagementId ? _self.engagementId : engagementId // ignore: cast_nullable_to_non_nullable
as String?,attachmentUrl: freezed == attachmentUrl ? _self.attachmentUrl : attachmentUrl // ignore: cast_nullable_to_non_nullable
as String?,versions: null == versions ? _self.versions : versions // ignore: cast_nullable_to_non_nullable
as List<DocumentVersionModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [DocumentModel].
extension DocumentModelPatterns on DocumentModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DocumentModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DocumentModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DocumentModel value)  $default,){
final _that = this;
switch (_that) {
case _DocumentModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DocumentModel value)?  $default,){
final _that = this;
switch (_that) {
case _DocumentModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String documentCode,  String? documentNumber,  String name,  String category,  String uploaderId,  DateTime uploadDate,  DateTime? startDate,  DateTime? expiryDate,  String status,  String? clientId,  String? clientName,  String? engagementId,  String? attachmentUrl,  List<DocumentVersionModel> versions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DocumentModel() when $default != null:
return $default(_that.id,_that.documentCode,_that.documentNumber,_that.name,_that.category,_that.uploaderId,_that.uploadDate,_that.startDate,_that.expiryDate,_that.status,_that.clientId,_that.clientName,_that.engagementId,_that.attachmentUrl,_that.versions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String documentCode,  String? documentNumber,  String name,  String category,  String uploaderId,  DateTime uploadDate,  DateTime? startDate,  DateTime? expiryDate,  String status,  String? clientId,  String? clientName,  String? engagementId,  String? attachmentUrl,  List<DocumentVersionModel> versions)  $default,) {final _that = this;
switch (_that) {
case _DocumentModel():
return $default(_that.id,_that.documentCode,_that.documentNumber,_that.name,_that.category,_that.uploaderId,_that.uploadDate,_that.startDate,_that.expiryDate,_that.status,_that.clientId,_that.clientName,_that.engagementId,_that.attachmentUrl,_that.versions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String documentCode,  String? documentNumber,  String name,  String category,  String uploaderId,  DateTime uploadDate,  DateTime? startDate,  DateTime? expiryDate,  String status,  String? clientId,  String? clientName,  String? engagementId,  String? attachmentUrl,  List<DocumentVersionModel> versions)?  $default,) {final _that = this;
switch (_that) {
case _DocumentModel() when $default != null:
return $default(_that.id,_that.documentCode,_that.documentNumber,_that.name,_that.category,_that.uploaderId,_that.uploadDate,_that.startDate,_that.expiryDate,_that.status,_that.clientId,_that.clientName,_that.engagementId,_that.attachmentUrl,_that.versions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DocumentModel extends DocumentModel {
  const _DocumentModel({required this.id, required this.documentCode, this.documentNumber, required this.name, required this.category, required this.uploaderId, required this.uploadDate, this.startDate, this.expiryDate, required this.status, this.clientId, this.clientName, this.engagementId, this.attachmentUrl,  List<DocumentVersionModel> versions = const []}): _versions = versions,super._();
  factory _DocumentModel.fromJson(Map<String, dynamic> json) => _$DocumentModelFromJson(json);

@override final  String id;
@override final  String documentCode;
@override final  String? documentNumber;
@override final  String name;
@override final  String category;
@override final  String uploaderId;
@override final  DateTime uploadDate;
@override final  DateTime? startDate;
@override final  DateTime? expiryDate;
@override final  String status;
@override final  String? clientId;
@override final  String? clientName;
@override final  String? engagementId;
@override final  String? attachmentUrl;
 final  List<DocumentVersionModel> _versions;
@override@JsonKey() List<DocumentVersionModel> get versions {
  if (_versions is EqualUnmodifiableListView) return _versions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_versions);
}


/// Create a copy of DocumentModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DocumentModelCopyWith<_DocumentModel> get copyWith => __$DocumentModelCopyWithImpl<_DocumentModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DocumentModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DocumentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.documentCode, documentCode) || other.documentCode == documentCode)&&(identical(other.documentNumber, documentNumber) || other.documentNumber == documentNumber)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.uploaderId, uploaderId) || other.uploaderId == uploaderId)&&(identical(other.uploadDate, uploadDate) || other.uploadDate == uploadDate)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.clientName, clientName) || other.clientName == clientName)&&(identical(other.engagementId, engagementId) || other.engagementId == engagementId)&&(identical(other.attachmentUrl, attachmentUrl) || other.attachmentUrl == attachmentUrl)&&const DeepCollectionEquality().equals(other._versions, _versions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,documentCode,documentNumber,name,category,uploaderId,uploadDate,startDate,expiryDate,status,clientId,clientName,engagementId,attachmentUrl,const DeepCollectionEquality().hash(_versions));

@override
String toString() {
  return 'DocumentModel(id: $id, documentCode: $documentCode, documentNumber: $documentNumber, name: $name, category: $category, uploaderId: $uploaderId, uploadDate: $uploadDate, startDate: $startDate, expiryDate: $expiryDate, status: $status, clientId: $clientId, clientName: $clientName, engagementId: $engagementId, attachmentUrl: $attachmentUrl, versions: $versions)';
}


}

/// @nodoc
abstract mixin class _$DocumentModelCopyWith<$Res> implements $DocumentModelCopyWith<$Res> {
  factory _$DocumentModelCopyWith(_DocumentModel value, $Res Function(_DocumentModel) _then) = __$DocumentModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String documentCode, String? documentNumber, String name, String category, String uploaderId, DateTime uploadDate, DateTime? startDate, DateTime? expiryDate, String status, String? clientId, String? clientName, String? engagementId, String? attachmentUrl, List<DocumentVersionModel> versions
});




}
/// @nodoc
class __$DocumentModelCopyWithImpl<$Res>
    implements _$DocumentModelCopyWith<$Res> {
  __$DocumentModelCopyWithImpl(this._self, this._then);

  final _DocumentModel _self;
  final $Res Function(_DocumentModel) _then;

/// Create a copy of DocumentModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? documentCode = null,Object? documentNumber = freezed,Object? name = null,Object? category = null,Object? uploaderId = null,Object? uploadDate = null,Object? startDate = freezed,Object? expiryDate = freezed,Object? status = null,Object? clientId = freezed,Object? clientName = freezed,Object? engagementId = freezed,Object? attachmentUrl = freezed,Object? versions = null,}) {
  return _then(_DocumentModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,documentCode: null == documentCode ? _self.documentCode : documentCode // ignore: cast_nullable_to_non_nullable
as String,documentNumber: freezed == documentNumber ? _self.documentNumber : documentNumber // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,uploaderId: null == uploaderId ? _self.uploaderId : uploaderId // ignore: cast_nullable_to_non_nullable
as String,uploadDate: null == uploadDate ? _self.uploadDate : uploadDate // ignore: cast_nullable_to_non_nullable
as DateTime,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String?,clientName: freezed == clientName ? _self.clientName : clientName // ignore: cast_nullable_to_non_nullable
as String?,engagementId: freezed == engagementId ? _self.engagementId : engagementId // ignore: cast_nullable_to_non_nullable
as String?,attachmentUrl: freezed == attachmentUrl ? _self.attachmentUrl : attachmentUrl // ignore: cast_nullable_to_non_nullable
as String?,versions: null == versions ? _self._versions : versions // ignore: cast_nullable_to_non_nullable
as List<DocumentVersionModel>,
  ));
}


}


/// @nodoc
mixin _$DocumentVersionModel {

 String get id; String get versionNumber; String get fileUrl; String get uploadedById; DateTime get timestamp; String? get comments;
/// Create a copy of DocumentVersionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DocumentVersionModelCopyWith<DocumentVersionModel> get copyWith => _$DocumentVersionModelCopyWithImpl<DocumentVersionModel>(this as DocumentVersionModel, _$identity);

  /// Serializes this DocumentVersionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DocumentVersionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.versionNumber, versionNumber) || other.versionNumber == versionNumber)&&(identical(other.fileUrl, fileUrl) || other.fileUrl == fileUrl)&&(identical(other.uploadedById, uploadedById) || other.uploadedById == uploadedById)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.comments, comments) || other.comments == comments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,versionNumber,fileUrl,uploadedById,timestamp,comments);

@override
String toString() {
  return 'DocumentVersionModel(id: $id, versionNumber: $versionNumber, fileUrl: $fileUrl, uploadedById: $uploadedById, timestamp: $timestamp, comments: $comments)';
}


}

/// @nodoc
abstract mixin class $DocumentVersionModelCopyWith<$Res>  {
  factory $DocumentVersionModelCopyWith(DocumentVersionModel value, $Res Function(DocumentVersionModel) _then) = _$DocumentVersionModelCopyWithImpl;
@useResult
$Res call({
 String id, String versionNumber, String fileUrl, String uploadedById, DateTime timestamp, String? comments
});




}
/// @nodoc
class _$DocumentVersionModelCopyWithImpl<$Res>
    implements $DocumentVersionModelCopyWith<$Res> {
  _$DocumentVersionModelCopyWithImpl(this._self, this._then);

  final DocumentVersionModel _self;
  final $Res Function(DocumentVersionModel) _then;

/// Create a copy of DocumentVersionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? versionNumber = null,Object? fileUrl = null,Object? uploadedById = null,Object? timestamp = null,Object? comments = freezed,}) {
  return _then(DocumentVersionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,versionNumber: null == versionNumber ? _self.versionNumber : versionNumber // ignore: cast_nullable_to_non_nullable
as String,fileUrl: null == fileUrl ? _self.fileUrl : fileUrl // ignore: cast_nullable_to_non_nullable
as String,uploadedById: null == uploadedById ? _self.uploadedById : uploadedById // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,comments: freezed == comments ? _self.comments : comments // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DocumentVersionModel].
extension DocumentVersionModelPatterns on DocumentVersionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DocumentVersionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DocumentVersionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DocumentVersionModel value)  $default,){
final _that = this;
switch (_that) {
case _DocumentVersionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DocumentVersionModel value)?  $default,){
final _that = this;
switch (_that) {
case _DocumentVersionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String versionNumber,  String fileUrl,  String uploadedById,  DateTime timestamp,  String? comments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DocumentVersionModel() when $default != null:
return $default(_that.id,_that.versionNumber,_that.fileUrl,_that.uploadedById,_that.timestamp,_that.comments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String versionNumber,  String fileUrl,  String uploadedById,  DateTime timestamp,  String? comments)  $default,) {final _that = this;
switch (_that) {
case _DocumentVersionModel():
return $default(_that.id,_that.versionNumber,_that.fileUrl,_that.uploadedById,_that.timestamp,_that.comments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String versionNumber,  String fileUrl,  String uploadedById,  DateTime timestamp,  String? comments)?  $default,) {final _that = this;
switch (_that) {
case _DocumentVersionModel() when $default != null:
return $default(_that.id,_that.versionNumber,_that.fileUrl,_that.uploadedById,_that.timestamp,_that.comments);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DocumentVersionModel extends DocumentVersionModel {
  const _DocumentVersionModel({required this.id, required this.versionNumber, required this.fileUrl, required this.uploadedById, required this.timestamp, this.comments}): super._();
  factory _DocumentVersionModel.fromJson(Map<String, dynamic> json) => _$DocumentVersionModelFromJson(json);

@override final  String id;
@override final  String versionNumber;
@override final  String fileUrl;
@override final  String uploadedById;
@override final  DateTime timestamp;
@override final  String? comments;

/// Create a copy of DocumentVersionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DocumentVersionModelCopyWith<_DocumentVersionModel> get copyWith => __$DocumentVersionModelCopyWithImpl<_DocumentVersionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DocumentVersionModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DocumentVersionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.versionNumber, versionNumber) || other.versionNumber == versionNumber)&&(identical(other.fileUrl, fileUrl) || other.fileUrl == fileUrl)&&(identical(other.uploadedById, uploadedById) || other.uploadedById == uploadedById)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.comments, comments) || other.comments == comments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,versionNumber,fileUrl,uploadedById,timestamp,comments);

@override
String toString() {
  return 'DocumentVersionModel(id: $id, versionNumber: $versionNumber, fileUrl: $fileUrl, uploadedById: $uploadedById, timestamp: $timestamp, comments: $comments)';
}


}

/// @nodoc
abstract mixin class _$DocumentVersionModelCopyWith<$Res> implements $DocumentVersionModelCopyWith<$Res> {
  factory _$DocumentVersionModelCopyWith(_DocumentVersionModel value, $Res Function(_DocumentVersionModel) _then) = __$DocumentVersionModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String versionNumber, String fileUrl, String uploadedById, DateTime timestamp, String? comments
});




}
/// @nodoc
class __$DocumentVersionModelCopyWithImpl<$Res>
    implements _$DocumentVersionModelCopyWith<$Res> {
  __$DocumentVersionModelCopyWithImpl(this._self, this._then);

  final _DocumentVersionModel _self;
  final $Res Function(_DocumentVersionModel) _then;

/// Create a copy of DocumentVersionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? versionNumber = null,Object? fileUrl = null,Object? uploadedById = null,Object? timestamp = null,Object? comments = freezed,}) {
  return _then(_DocumentVersionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,versionNumber: null == versionNumber ? _self.versionNumber : versionNumber // ignore: cast_nullable_to_non_nullable
as String,fileUrl: null == fileUrl ? _self.fileUrl : fileUrl // ignore: cast_nullable_to_non_nullable
as String,uploadedById: null == uploadedById ? _self.uploadedById : uploadedById // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,comments: freezed == comments ? _self.comments : comments // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
