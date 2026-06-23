// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'client_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClientModel {

 String get id; String get clientCode; String get nameAr; String get nameEn; String get clientType; String get industry; String get status; String? get logoUrl; String? get website; String? get description; ClientLegalInfo? get legalInfo; String get mainEmail; String get mainPhone; String? get secondaryEmail; String? get mobile; String? get fax; List<ClientContactPerson> get contactPersons; List<ClientBranch> get branches; List<ClientBankAccount> get bankAccounts; ClientAuditInfo? get auditInfo; List<ClientService> get services; List<ClientContract> get contracts; ClientBillingSettings? get billingSettings; ClientFinancialProfile? get financialProfile; ClientRiskProfile? get riskProfile; List<ClientInternalNote> get internalNotes; List<ClientDocument> get documents; List<PBCRequestModel> get pbcRequests;
/// Create a copy of ClientModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClientModelCopyWith<ClientModel> get copyWith => _$ClientModelCopyWithImpl<ClientModel>(this as ClientModel, _$identity);

  /// Serializes this ClientModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClientModel&&(identical(other.id, id) || other.id == id)&&(identical(other.clientCode, clientCode) || other.clientCode == clientCode)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.clientType, clientType) || other.clientType == clientType)&&(identical(other.industry, industry) || other.industry == industry)&&(identical(other.status, status) || other.status == status)&&(identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl)&&(identical(other.website, website) || other.website == website)&&(identical(other.description, description) || other.description == description)&&(identical(other.legalInfo, legalInfo) || other.legalInfo == legalInfo)&&(identical(other.mainEmail, mainEmail) || other.mainEmail == mainEmail)&&(identical(other.mainPhone, mainPhone) || other.mainPhone == mainPhone)&&(identical(other.secondaryEmail, secondaryEmail) || other.secondaryEmail == secondaryEmail)&&(identical(other.mobile, mobile) || other.mobile == mobile)&&(identical(other.fax, fax) || other.fax == fax)&&const DeepCollectionEquality().equals(other.contactPersons, contactPersons)&&const DeepCollectionEquality().equals(other.branches, branches)&&const DeepCollectionEquality().equals(other.bankAccounts, bankAccounts)&&(identical(other.auditInfo, auditInfo) || other.auditInfo == auditInfo)&&const DeepCollectionEquality().equals(other.services, services)&&const DeepCollectionEquality().equals(other.contracts, contracts)&&(identical(other.billingSettings, billingSettings) || other.billingSettings == billingSettings)&&(identical(other.financialProfile, financialProfile) || other.financialProfile == financialProfile)&&(identical(other.riskProfile, riskProfile) || other.riskProfile == riskProfile)&&const DeepCollectionEquality().equals(other.internalNotes, internalNotes)&&const DeepCollectionEquality().equals(other.documents, documents)&&const DeepCollectionEquality().equals(other.pbcRequests, pbcRequests));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,clientCode,nameAr,nameEn,clientType,industry,status,logoUrl,website,description,legalInfo,mainEmail,mainPhone,secondaryEmail,mobile,fax,const DeepCollectionEquality().hash(contactPersons),const DeepCollectionEquality().hash(branches),const DeepCollectionEquality().hash(bankAccounts),auditInfo,const DeepCollectionEquality().hash(services),const DeepCollectionEquality().hash(contracts),billingSettings,financialProfile,riskProfile,const DeepCollectionEquality().hash(internalNotes),const DeepCollectionEquality().hash(documents),const DeepCollectionEquality().hash(pbcRequests)]);

@override
String toString() {
  return 'ClientModel(id: $id, clientCode: $clientCode, nameAr: $nameAr, nameEn: $nameEn, clientType: $clientType, industry: $industry, status: $status, logoUrl: $logoUrl, website: $website, description: $description, legalInfo: $legalInfo, mainEmail: $mainEmail, mainPhone: $mainPhone, secondaryEmail: $secondaryEmail, mobile: $mobile, fax: $fax, contactPersons: $contactPersons, branches: $branches, bankAccounts: $bankAccounts, auditInfo: $auditInfo, services: $services, contracts: $contracts, billingSettings: $billingSettings, financialProfile: $financialProfile, riskProfile: $riskProfile, internalNotes: $internalNotes, documents: $documents, pbcRequests: $pbcRequests)';
}


}

/// @nodoc
abstract mixin class $ClientModelCopyWith<$Res>  {
  factory $ClientModelCopyWith(ClientModel value, $Res Function(ClientModel) _then) = _$ClientModelCopyWithImpl;
@useResult
$Res call({
 String id, String clientCode, String nameAr, String nameEn, String clientType, String industry, String status, String? logoUrl, String? website, String? description, ClientLegalInfo? legalInfo, String mainEmail, String mainPhone, String? secondaryEmail, String? mobile, String? fax, List<ClientContactPerson> contactPersons, List<ClientBranch> branches, List<ClientBankAccount> bankAccounts, ClientAuditInfo? auditInfo, List<ClientService> services, List<ClientContract> contracts, ClientBillingSettings? billingSettings, ClientFinancialProfile? financialProfile, ClientRiskProfile? riskProfile, List<ClientInternalNote> internalNotes, List<ClientDocument> documents, List<PBCRequestModel> pbcRequests
});


$ClientLegalInfoCopyWith<$Res>? get legalInfo;$ClientAuditInfoCopyWith<$Res>? get auditInfo;$ClientBillingSettingsCopyWith<$Res>? get billingSettings;$ClientFinancialProfileCopyWith<$Res>? get financialProfile;$ClientRiskProfileCopyWith<$Res>? get riskProfile;

}
/// @nodoc
class _$ClientModelCopyWithImpl<$Res>
    implements $ClientModelCopyWith<$Res> {
  _$ClientModelCopyWithImpl(this._self, this._then);

  final ClientModel _self;
  final $Res Function(ClientModel) _then;

/// Create a copy of ClientModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? clientCode = null,Object? nameAr = null,Object? nameEn = null,Object? clientType = null,Object? industry = null,Object? status = null,Object? logoUrl = freezed,Object? website = freezed,Object? description = freezed,Object? legalInfo = freezed,Object? mainEmail = null,Object? mainPhone = null,Object? secondaryEmail = freezed,Object? mobile = freezed,Object? fax = freezed,Object? contactPersons = null,Object? branches = null,Object? bankAccounts = null,Object? auditInfo = freezed,Object? services = null,Object? contracts = null,Object? billingSettings = freezed,Object? financialProfile = freezed,Object? riskProfile = freezed,Object? internalNotes = null,Object? documents = null,Object? pbcRequests = null,}) {
  return _then(ClientModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,clientCode: null == clientCode ? _self.clientCode : clientCode // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,clientType: null == clientType ? _self.clientType : clientType // ignore: cast_nullable_to_non_nullable
as String,industry: null == industry ? _self.industry : industry // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,logoUrl: freezed == logoUrl ? _self.logoUrl : logoUrl // ignore: cast_nullable_to_non_nullable
as String?,website: freezed == website ? _self.website : website // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,legalInfo: freezed == legalInfo ? _self.legalInfo : legalInfo // ignore: cast_nullable_to_non_nullable
as ClientLegalInfo?,mainEmail: null == mainEmail ? _self.mainEmail : mainEmail // ignore: cast_nullable_to_non_nullable
as String,mainPhone: null == mainPhone ? _self.mainPhone : mainPhone // ignore: cast_nullable_to_non_nullable
as String,secondaryEmail: freezed == secondaryEmail ? _self.secondaryEmail : secondaryEmail // ignore: cast_nullable_to_non_nullable
as String?,mobile: freezed == mobile ? _self.mobile : mobile // ignore: cast_nullable_to_non_nullable
as String?,fax: freezed == fax ? _self.fax : fax // ignore: cast_nullable_to_non_nullable
as String?,contactPersons: null == contactPersons ? _self.contactPersons : contactPersons // ignore: cast_nullable_to_non_nullable
as List<ClientContactPerson>,branches: null == branches ? _self.branches : branches // ignore: cast_nullable_to_non_nullable
as List<ClientBranch>,bankAccounts: null == bankAccounts ? _self.bankAccounts : bankAccounts // ignore: cast_nullable_to_non_nullable
as List<ClientBankAccount>,auditInfo: freezed == auditInfo ? _self.auditInfo : auditInfo // ignore: cast_nullable_to_non_nullable
as ClientAuditInfo?,services: null == services ? _self.services : services // ignore: cast_nullable_to_non_nullable
as List<ClientService>,contracts: null == contracts ? _self.contracts : contracts // ignore: cast_nullable_to_non_nullable
as List<ClientContract>,billingSettings: freezed == billingSettings ? _self.billingSettings : billingSettings // ignore: cast_nullable_to_non_nullable
as ClientBillingSettings?,financialProfile: freezed == financialProfile ? _self.financialProfile : financialProfile // ignore: cast_nullable_to_non_nullable
as ClientFinancialProfile?,riskProfile: freezed == riskProfile ? _self.riskProfile : riskProfile // ignore: cast_nullable_to_non_nullable
as ClientRiskProfile?,internalNotes: null == internalNotes ? _self.internalNotes : internalNotes // ignore: cast_nullable_to_non_nullable
as List<ClientInternalNote>,documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as List<ClientDocument>,pbcRequests: null == pbcRequests ? _self.pbcRequests : pbcRequests // ignore: cast_nullable_to_non_nullable
as List<PBCRequestModel>,
  ));
}
/// Create a copy of ClientModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientLegalInfoCopyWith<$Res>? get legalInfo {
    if (_self.legalInfo == null) {
    return null;
  }

  return $ClientLegalInfoCopyWith<$Res>(_self.legalInfo!, (value) {
    return _then(_self.copyWith(legalInfo: value));
  });
}/// Create a copy of ClientModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientAuditInfoCopyWith<$Res>? get auditInfo {
    if (_self.auditInfo == null) {
    return null;
  }

  return $ClientAuditInfoCopyWith<$Res>(_self.auditInfo!, (value) {
    return _then(_self.copyWith(auditInfo: value));
  });
}/// Create a copy of ClientModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientBillingSettingsCopyWith<$Res>? get billingSettings {
    if (_self.billingSettings == null) {
    return null;
  }

  return $ClientBillingSettingsCopyWith<$Res>(_self.billingSettings!, (value) {
    return _then(_self.copyWith(billingSettings: value));
  });
}/// Create a copy of ClientModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientFinancialProfileCopyWith<$Res>? get financialProfile {
    if (_self.financialProfile == null) {
    return null;
  }

  return $ClientFinancialProfileCopyWith<$Res>(_self.financialProfile!, (value) {
    return _then(_self.copyWith(financialProfile: value));
  });
}/// Create a copy of ClientModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientRiskProfileCopyWith<$Res>? get riskProfile {
    if (_self.riskProfile == null) {
    return null;
  }

  return $ClientRiskProfileCopyWith<$Res>(_self.riskProfile!, (value) {
    return _then(_self.copyWith(riskProfile: value));
  });
}
}


/// Adds pattern-matching-related methods to [ClientModel].
extension ClientModelPatterns on ClientModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClientModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClientModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClientModel value)  $default,){
final _that = this;
switch (_that) {
case _ClientModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClientModel value)?  $default,){
final _that = this;
switch (_that) {
case _ClientModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String clientCode,  String nameAr,  String nameEn,  String clientType,  String industry,  String status,  String? logoUrl,  String? website,  String? description,  ClientLegalInfo? legalInfo,  String mainEmail,  String mainPhone,  String? secondaryEmail,  String? mobile,  String? fax,  List<ClientContactPerson> contactPersons,  List<ClientBranch> branches,  List<ClientBankAccount> bankAccounts,  ClientAuditInfo? auditInfo,  List<ClientService> services,  List<ClientContract> contracts,  ClientBillingSettings? billingSettings,  ClientFinancialProfile? financialProfile,  ClientRiskProfile? riskProfile,  List<ClientInternalNote> internalNotes,  List<ClientDocument> documents,  List<PBCRequestModel> pbcRequests)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClientModel() when $default != null:
return $default(_that.id,_that.clientCode,_that.nameAr,_that.nameEn,_that.clientType,_that.industry,_that.status,_that.logoUrl,_that.website,_that.description,_that.legalInfo,_that.mainEmail,_that.mainPhone,_that.secondaryEmail,_that.mobile,_that.fax,_that.contactPersons,_that.branches,_that.bankAccounts,_that.auditInfo,_that.services,_that.contracts,_that.billingSettings,_that.financialProfile,_that.riskProfile,_that.internalNotes,_that.documents,_that.pbcRequests);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String clientCode,  String nameAr,  String nameEn,  String clientType,  String industry,  String status,  String? logoUrl,  String? website,  String? description,  ClientLegalInfo? legalInfo,  String mainEmail,  String mainPhone,  String? secondaryEmail,  String? mobile,  String? fax,  List<ClientContactPerson> contactPersons,  List<ClientBranch> branches,  List<ClientBankAccount> bankAccounts,  ClientAuditInfo? auditInfo,  List<ClientService> services,  List<ClientContract> contracts,  ClientBillingSettings? billingSettings,  ClientFinancialProfile? financialProfile,  ClientRiskProfile? riskProfile,  List<ClientInternalNote> internalNotes,  List<ClientDocument> documents,  List<PBCRequestModel> pbcRequests)  $default,) {final _that = this;
switch (_that) {
case _ClientModel():
return $default(_that.id,_that.clientCode,_that.nameAr,_that.nameEn,_that.clientType,_that.industry,_that.status,_that.logoUrl,_that.website,_that.description,_that.legalInfo,_that.mainEmail,_that.mainPhone,_that.secondaryEmail,_that.mobile,_that.fax,_that.contactPersons,_that.branches,_that.bankAccounts,_that.auditInfo,_that.services,_that.contracts,_that.billingSettings,_that.financialProfile,_that.riskProfile,_that.internalNotes,_that.documents,_that.pbcRequests);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String clientCode,  String nameAr,  String nameEn,  String clientType,  String industry,  String status,  String? logoUrl,  String? website,  String? description,  ClientLegalInfo? legalInfo,  String mainEmail,  String mainPhone,  String? secondaryEmail,  String? mobile,  String? fax,  List<ClientContactPerson> contactPersons,  List<ClientBranch> branches,  List<ClientBankAccount> bankAccounts,  ClientAuditInfo? auditInfo,  List<ClientService> services,  List<ClientContract> contracts,  ClientBillingSettings? billingSettings,  ClientFinancialProfile? financialProfile,  ClientRiskProfile? riskProfile,  List<ClientInternalNote> internalNotes,  List<ClientDocument> documents,  List<PBCRequestModel> pbcRequests)?  $default,) {final _that = this;
switch (_that) {
case _ClientModel() when $default != null:
return $default(_that.id,_that.clientCode,_that.nameAr,_that.nameEn,_that.clientType,_that.industry,_that.status,_that.logoUrl,_that.website,_that.description,_that.legalInfo,_that.mainEmail,_that.mainPhone,_that.secondaryEmail,_that.mobile,_that.fax,_that.contactPersons,_that.branches,_that.bankAccounts,_that.auditInfo,_that.services,_that.contracts,_that.billingSettings,_that.financialProfile,_that.riskProfile,_that.internalNotes,_that.documents,_that.pbcRequests);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClientModel extends ClientModel {
  const _ClientModel({required this.id, required this.clientCode, required this.nameAr, required this.nameEn, required this.clientType, required this.industry, required this.status, this.logoUrl, this.website, this.description, this.legalInfo, required this.mainEmail, required this.mainPhone, this.secondaryEmail, this.mobile, this.fax,  List<ClientContactPerson> contactPersons = const [],  List<ClientBranch> branches = const [],  List<ClientBankAccount> bankAccounts = const [], this.auditInfo,  List<ClientService> services = const [],  List<ClientContract> contracts = const [], this.billingSettings, this.financialProfile, this.riskProfile,  List<ClientInternalNote> internalNotes = const [],  List<ClientDocument> documents = const [],  List<PBCRequestModel> pbcRequests = const []}): _contactPersons = contactPersons,_branches = branches,_bankAccounts = bankAccounts,_services = services,_contracts = contracts,_internalNotes = internalNotes,_documents = documents,_pbcRequests = pbcRequests,super._();
  factory _ClientModel.fromJson(Map<String, dynamic> json) => _$ClientModelFromJson(json);

@override final  String id;
@override final  String clientCode;
@override final  String nameAr;
@override final  String nameEn;
@override final  String clientType;
@override final  String industry;
@override final  String status;
@override final  String? logoUrl;
@override final  String? website;
@override final  String? description;
@override final  ClientLegalInfo? legalInfo;
@override final  String mainEmail;
@override final  String mainPhone;
@override final  String? secondaryEmail;
@override final  String? mobile;
@override final  String? fax;
 final  List<ClientContactPerson> _contactPersons;
@override@JsonKey() List<ClientContactPerson> get contactPersons {
  if (_contactPersons is EqualUnmodifiableListView) return _contactPersons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_contactPersons);
}

 final  List<ClientBranch> _branches;
@override@JsonKey() List<ClientBranch> get branches {
  if (_branches is EqualUnmodifiableListView) return _branches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_branches);
}

 final  List<ClientBankAccount> _bankAccounts;
@override@JsonKey() List<ClientBankAccount> get bankAccounts {
  if (_bankAccounts is EqualUnmodifiableListView) return _bankAccounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bankAccounts);
}

@override final  ClientAuditInfo? auditInfo;
 final  List<ClientService> _services;
@override@JsonKey() List<ClientService> get services {
  if (_services is EqualUnmodifiableListView) return _services;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_services);
}

 final  List<ClientContract> _contracts;
@override@JsonKey() List<ClientContract> get contracts {
  if (_contracts is EqualUnmodifiableListView) return _contracts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_contracts);
}

@override final  ClientBillingSettings? billingSettings;
@override final  ClientFinancialProfile? financialProfile;
@override final  ClientRiskProfile? riskProfile;
 final  List<ClientInternalNote> _internalNotes;
@override@JsonKey() List<ClientInternalNote> get internalNotes {
  if (_internalNotes is EqualUnmodifiableListView) return _internalNotes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_internalNotes);
}

 final  List<ClientDocument> _documents;
@override@JsonKey() List<ClientDocument> get documents {
  if (_documents is EqualUnmodifiableListView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_documents);
}

 final  List<PBCRequestModel> _pbcRequests;
@override@JsonKey() List<PBCRequestModel> get pbcRequests {
  if (_pbcRequests is EqualUnmodifiableListView) return _pbcRequests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pbcRequests);
}


/// Create a copy of ClientModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClientModelCopyWith<_ClientModel> get copyWith => __$ClientModelCopyWithImpl<_ClientModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClientModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClientModel&&(identical(other.id, id) || other.id == id)&&(identical(other.clientCode, clientCode) || other.clientCode == clientCode)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.clientType, clientType) || other.clientType == clientType)&&(identical(other.industry, industry) || other.industry == industry)&&(identical(other.status, status) || other.status == status)&&(identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl)&&(identical(other.website, website) || other.website == website)&&(identical(other.description, description) || other.description == description)&&(identical(other.legalInfo, legalInfo) || other.legalInfo == legalInfo)&&(identical(other.mainEmail, mainEmail) || other.mainEmail == mainEmail)&&(identical(other.mainPhone, mainPhone) || other.mainPhone == mainPhone)&&(identical(other.secondaryEmail, secondaryEmail) || other.secondaryEmail == secondaryEmail)&&(identical(other.mobile, mobile) || other.mobile == mobile)&&(identical(other.fax, fax) || other.fax == fax)&&const DeepCollectionEquality().equals(other._contactPersons, _contactPersons)&&const DeepCollectionEquality().equals(other._branches, _branches)&&const DeepCollectionEquality().equals(other._bankAccounts, _bankAccounts)&&(identical(other.auditInfo, auditInfo) || other.auditInfo == auditInfo)&&const DeepCollectionEquality().equals(other._services, _services)&&const DeepCollectionEquality().equals(other._contracts, _contracts)&&(identical(other.billingSettings, billingSettings) || other.billingSettings == billingSettings)&&(identical(other.financialProfile, financialProfile) || other.financialProfile == financialProfile)&&(identical(other.riskProfile, riskProfile) || other.riskProfile == riskProfile)&&const DeepCollectionEquality().equals(other._internalNotes, _internalNotes)&&const DeepCollectionEquality().equals(other._documents, _documents)&&const DeepCollectionEquality().equals(other._pbcRequests, _pbcRequests));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,clientCode,nameAr,nameEn,clientType,industry,status,logoUrl,website,description,legalInfo,mainEmail,mainPhone,secondaryEmail,mobile,fax,const DeepCollectionEquality().hash(_contactPersons),const DeepCollectionEquality().hash(_branches),const DeepCollectionEquality().hash(_bankAccounts),auditInfo,const DeepCollectionEquality().hash(_services),const DeepCollectionEquality().hash(_contracts),billingSettings,financialProfile,riskProfile,const DeepCollectionEquality().hash(_internalNotes),const DeepCollectionEquality().hash(_documents),const DeepCollectionEquality().hash(_pbcRequests)]);

@override
String toString() {
  return 'ClientModel(id: $id, clientCode: $clientCode, nameAr: $nameAr, nameEn: $nameEn, clientType: $clientType, industry: $industry, status: $status, logoUrl: $logoUrl, website: $website, description: $description, legalInfo: $legalInfo, mainEmail: $mainEmail, mainPhone: $mainPhone, secondaryEmail: $secondaryEmail, mobile: $mobile, fax: $fax, contactPersons: $contactPersons, branches: $branches, bankAccounts: $bankAccounts, auditInfo: $auditInfo, services: $services, contracts: $contracts, billingSettings: $billingSettings, financialProfile: $financialProfile, riskProfile: $riskProfile, internalNotes: $internalNotes, documents: $documents, pbcRequests: $pbcRequests)';
}


}

/// @nodoc
abstract mixin class _$ClientModelCopyWith<$Res> implements $ClientModelCopyWith<$Res> {
  factory _$ClientModelCopyWith(_ClientModel value, $Res Function(_ClientModel) _then) = __$ClientModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String clientCode, String nameAr, String nameEn, String clientType, String industry, String status, String? logoUrl, String? website, String? description, ClientLegalInfo? legalInfo, String mainEmail, String mainPhone, String? secondaryEmail, String? mobile, String? fax, List<ClientContactPerson> contactPersons, List<ClientBranch> branches, List<ClientBankAccount> bankAccounts, ClientAuditInfo? auditInfo, List<ClientService> services, List<ClientContract> contracts, ClientBillingSettings? billingSettings, ClientFinancialProfile? financialProfile, ClientRiskProfile? riskProfile, List<ClientInternalNote> internalNotes, List<ClientDocument> documents, List<PBCRequestModel> pbcRequests
});


@override $ClientLegalInfoCopyWith<$Res>? get legalInfo;@override $ClientAuditInfoCopyWith<$Res>? get auditInfo;@override $ClientBillingSettingsCopyWith<$Res>? get billingSettings;@override $ClientFinancialProfileCopyWith<$Res>? get financialProfile;@override $ClientRiskProfileCopyWith<$Res>? get riskProfile;

}
/// @nodoc
class __$ClientModelCopyWithImpl<$Res>
    implements _$ClientModelCopyWith<$Res> {
  __$ClientModelCopyWithImpl(this._self, this._then);

  final _ClientModel _self;
  final $Res Function(_ClientModel) _then;

/// Create a copy of ClientModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? clientCode = null,Object? nameAr = null,Object? nameEn = null,Object? clientType = null,Object? industry = null,Object? status = null,Object? logoUrl = freezed,Object? website = freezed,Object? description = freezed,Object? legalInfo = freezed,Object? mainEmail = null,Object? mainPhone = null,Object? secondaryEmail = freezed,Object? mobile = freezed,Object? fax = freezed,Object? contactPersons = null,Object? branches = null,Object? bankAccounts = null,Object? auditInfo = freezed,Object? services = null,Object? contracts = null,Object? billingSettings = freezed,Object? financialProfile = freezed,Object? riskProfile = freezed,Object? internalNotes = null,Object? documents = null,Object? pbcRequests = null,}) {
  return _then(_ClientModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,clientCode: null == clientCode ? _self.clientCode : clientCode // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,clientType: null == clientType ? _self.clientType : clientType // ignore: cast_nullable_to_non_nullable
as String,industry: null == industry ? _self.industry : industry // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,logoUrl: freezed == logoUrl ? _self.logoUrl : logoUrl // ignore: cast_nullable_to_non_nullable
as String?,website: freezed == website ? _self.website : website // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,legalInfo: freezed == legalInfo ? _self.legalInfo : legalInfo // ignore: cast_nullable_to_non_nullable
as ClientLegalInfo?,mainEmail: null == mainEmail ? _self.mainEmail : mainEmail // ignore: cast_nullable_to_non_nullable
as String,mainPhone: null == mainPhone ? _self.mainPhone : mainPhone // ignore: cast_nullable_to_non_nullable
as String,secondaryEmail: freezed == secondaryEmail ? _self.secondaryEmail : secondaryEmail // ignore: cast_nullable_to_non_nullable
as String?,mobile: freezed == mobile ? _self.mobile : mobile // ignore: cast_nullable_to_non_nullable
as String?,fax: freezed == fax ? _self.fax : fax // ignore: cast_nullable_to_non_nullable
as String?,contactPersons: null == contactPersons ? _self._contactPersons : contactPersons // ignore: cast_nullable_to_non_nullable
as List<ClientContactPerson>,branches: null == branches ? _self._branches : branches // ignore: cast_nullable_to_non_nullable
as List<ClientBranch>,bankAccounts: null == bankAccounts ? _self._bankAccounts : bankAccounts // ignore: cast_nullable_to_non_nullable
as List<ClientBankAccount>,auditInfo: freezed == auditInfo ? _self.auditInfo : auditInfo // ignore: cast_nullable_to_non_nullable
as ClientAuditInfo?,services: null == services ? _self._services : services // ignore: cast_nullable_to_non_nullable
as List<ClientService>,contracts: null == contracts ? _self._contracts : contracts // ignore: cast_nullable_to_non_nullable
as List<ClientContract>,billingSettings: freezed == billingSettings ? _self.billingSettings : billingSettings // ignore: cast_nullable_to_non_nullable
as ClientBillingSettings?,financialProfile: freezed == financialProfile ? _self.financialProfile : financialProfile // ignore: cast_nullable_to_non_nullable
as ClientFinancialProfile?,riskProfile: freezed == riskProfile ? _self.riskProfile : riskProfile // ignore: cast_nullable_to_non_nullable
as ClientRiskProfile?,internalNotes: null == internalNotes ? _self._internalNotes : internalNotes // ignore: cast_nullable_to_non_nullable
as List<ClientInternalNote>,documents: null == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as List<ClientDocument>,pbcRequests: null == pbcRequests ? _self._pbcRequests : pbcRequests // ignore: cast_nullable_to_non_nullable
as List<PBCRequestModel>,
  ));
}

/// Create a copy of ClientModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientLegalInfoCopyWith<$Res>? get legalInfo {
    if (_self.legalInfo == null) {
    return null;
  }

  return $ClientLegalInfoCopyWith<$Res>(_self.legalInfo!, (value) {
    return _then(_self.copyWith(legalInfo: value));
  });
}/// Create a copy of ClientModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientAuditInfoCopyWith<$Res>? get auditInfo {
    if (_self.auditInfo == null) {
    return null;
  }

  return $ClientAuditInfoCopyWith<$Res>(_self.auditInfo!, (value) {
    return _then(_self.copyWith(auditInfo: value));
  });
}/// Create a copy of ClientModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientBillingSettingsCopyWith<$Res>? get billingSettings {
    if (_self.billingSettings == null) {
    return null;
  }

  return $ClientBillingSettingsCopyWith<$Res>(_self.billingSettings!, (value) {
    return _then(_self.copyWith(billingSettings: value));
  });
}/// Create a copy of ClientModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientFinancialProfileCopyWith<$Res>? get financialProfile {
    if (_self.financialProfile == null) {
    return null;
  }

  return $ClientFinancialProfileCopyWith<$Res>(_self.financialProfile!, (value) {
    return _then(_self.copyWith(financialProfile: value));
  });
}/// Create a copy of ClientModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientRiskProfileCopyWith<$Res>? get riskProfile {
    if (_self.riskProfile == null) {
    return null;
  }

  return $ClientRiskProfileCopyWith<$Res>(_self.riskProfile!, (value) {
    return _then(_self.copyWith(riskProfile: value));
  });
}
}

// dart format on
