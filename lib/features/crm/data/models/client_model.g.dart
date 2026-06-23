// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClientModel _$ClientModelFromJson(Map<String, dynamic> json) => _ClientModel(
  id: json['id'] as String,
  clientCode: json['clientCode'] as String,
  nameAr: json['nameAr'] as String,
  nameEn: json['nameEn'] as String,
  clientType: json['clientType'] as String,
  industry: json['industry'] as String,
  status: json['status'] as String,
  logoUrl: json['logoUrl'] as String?,
  website: json['website'] as String?,
  description: json['description'] as String?,
  legalInfo: json['legalInfo'] == null
      ? null
      : ClientLegalInfo.fromJson(json['legalInfo'] as Map<String, dynamic>),
  mainEmail: json['mainEmail'] as String,
  mainPhone: json['mainPhone'] as String,
  secondaryEmail: json['secondaryEmail'] as String?,
  mobile: json['mobile'] as String?,
  fax: json['fax'] as String?,
  contactPersons:
      (json['contactPersons'] as List<dynamic>?)
          ?.map((e) => ClientContactPerson.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  branches:
      (json['branches'] as List<dynamic>?)
          ?.map((e) => ClientBranch.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  bankAccounts:
      (json['bankAccounts'] as List<dynamic>?)
          ?.map((e) => ClientBankAccount.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  auditInfo: json['auditInfo'] == null
      ? null
      : ClientAuditInfo.fromJson(json['auditInfo'] as Map<String, dynamic>),
  services:
      (json['services'] as List<dynamic>?)
          ?.map((e) => ClientService.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  contracts:
      (json['contracts'] as List<dynamic>?)
          ?.map((e) => ClientContract.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  billingSettings: json['billingSettings'] == null
      ? null
      : ClientBillingSettings.fromJson(
          json['billingSettings'] as Map<String, dynamic>,
        ),
  financialProfile: json['financialProfile'] == null
      ? null
      : ClientFinancialProfile.fromJson(
          json['financialProfile'] as Map<String, dynamic>,
        ),
  riskProfile: json['riskProfile'] == null
      ? null
      : ClientRiskProfile.fromJson(json['riskProfile'] as Map<String, dynamic>),
  internalNotes:
      (json['internalNotes'] as List<dynamic>?)
          ?.map((e) => ClientInternalNote.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  documents:
      (json['documents'] as List<dynamic>?)
          ?.map((e) => ClientDocument.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  pbcRequests:
      (json['pbcRequests'] as List<dynamic>?)
          ?.map((e) => PBCRequestModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$ClientModelToJson(_ClientModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'clientCode': instance.clientCode,
      'nameAr': instance.nameAr,
      'nameEn': instance.nameEn,
      'clientType': instance.clientType,
      'industry': instance.industry,
      'status': instance.status,
      'logoUrl': instance.logoUrl,
      'website': instance.website,
      'description': instance.description,
      'legalInfo': instance.legalInfo,
      'mainEmail': instance.mainEmail,
      'mainPhone': instance.mainPhone,
      'secondaryEmail': instance.secondaryEmail,
      'mobile': instance.mobile,
      'fax': instance.fax,
      'contactPersons': instance.contactPersons,
      'branches': instance.branches,
      'bankAccounts': instance.bankAccounts,
      'auditInfo': instance.auditInfo,
      'services': instance.services,
      'contracts': instance.contracts,
      'billingSettings': instance.billingSettings,
      'financialProfile': instance.financialProfile,
      'riskProfile': instance.riskProfile,
      'internalNotes': instance.internalNotes,
      'documents': instance.documents,
      'pbcRequests': instance.pbcRequests,
    };
