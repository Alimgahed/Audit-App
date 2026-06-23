// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_sub_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClientLegalInfo _$ClientLegalInfoFromJson(Map<String, dynamic> json) =>
    _ClientLegalInfo(
      commercialRegistrationNumber:
          json['commercialRegistrationNumber'] as String,
      commercialRegistrationIssueDate: DateTime.parse(
        json['commercialRegistrationIssueDate'] as String,
      ),
      commercialRegistrationExpiryDate: DateTime.parse(
        json['commercialRegistrationExpiryDate'] as String,
      ),
      taxRegistrationNumber: json['taxRegistrationNumber'] as String,
      taxRegistrationExpiryDate: json['taxRegistrationExpiryDate'] == null
          ? null
          : DateTime.parse(json['taxRegistrationExpiryDate'] as String),
      vatRegistrationNumber: json['vatRegistrationNumber'] as String,
      vatRegistrationExpiryDate: json['vatRegistrationExpiryDate'] == null
          ? null
          : DateTime.parse(json['vatRegistrationExpiryDate'] as String),
      legalForm: json['legalForm'] as String,
      capital: (json['capital'] as num?)?.toDouble(),
      establishmentDate: json['establishmentDate'] == null
          ? null
          : DateTime.parse(json['establishmentDate'] as String),
      chamberOfCommerceNumber: json['chamberOfCommerceNumber'] as String?,
    );

Map<String, dynamic> _$ClientLegalInfoToJson(_ClientLegalInfo instance) =>
    <String, dynamic>{
      'commercialRegistrationNumber': instance.commercialRegistrationNumber,
      'commercialRegistrationIssueDate': instance
          .commercialRegistrationIssueDate
          .toIso8601String(),
      'commercialRegistrationExpiryDate': instance
          .commercialRegistrationExpiryDate
          .toIso8601String(),
      'taxRegistrationNumber': instance.taxRegistrationNumber,
      'taxRegistrationExpiryDate': instance.taxRegistrationExpiryDate
          ?.toIso8601String(),
      'vatRegistrationNumber': instance.vatRegistrationNumber,
      'vatRegistrationExpiryDate': instance.vatRegistrationExpiryDate
          ?.toIso8601String(),
      'legalForm': instance.legalForm,
      'capital': instance.capital,
      'establishmentDate': instance.establishmentDate?.toIso8601String(),
      'chamberOfCommerceNumber': instance.chamberOfCommerceNumber,
    };

_ClientContactPerson _$ClientContactPersonFromJson(Map<String, dynamic> json) =>
    _ClientContactPerson(
      id: json['id'] as String,
      fullName: json['fullName'] as String,
      position: json['position'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      mobile: json['mobile'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$ClientContactPersonToJson(
  _ClientContactPerson instance,
) => <String, dynamic>{
  'id': instance.id,
  'fullName': instance.fullName,
  'position': instance.position,
  'email': instance.email,
  'phone': instance.phone,
  'mobile': instance.mobile,
  'notes': instance.notes,
};

_ClientBranch _$ClientBranchFromJson(Map<String, dynamic> json) =>
    _ClientBranch(
      id: json['id'] as String,
      branchName: json['branchName'] as String,
      country: json['country'] as String,
      city: json['city'] as String,
      address: json['address'] as String,
      postalCode: json['postalCode'] as String?,
      branchManager: json['branchManager'] as String?,
    );

Map<String, dynamic> _$ClientBranchToJson(_ClientBranch instance) =>
    <String, dynamic>{
      'id': instance.id,
      'branchName': instance.branchName,
      'country': instance.country,
      'city': instance.city,
      'address': instance.address,
      'postalCode': instance.postalCode,
      'branchManager': instance.branchManager,
    };

_ClientBankAccount _$ClientBankAccountFromJson(Map<String, dynamic> json) =>
    _ClientBankAccount(
      id: json['id'] as String,
      bankName: json['bankName'] as String,
      branchName: json['branchName'] as String,
      accountNumber: json['accountNumber'] as String,
      iban: json['iban'] as String,
      swiftCode: json['swiftCode'] as String,
      currency: json['currency'] as String,
    );

Map<String, dynamic> _$ClientBankAccountToJson(_ClientBankAccount instance) =>
    <String, dynamic>{
      'id': instance.id,
      'bankName': instance.bankName,
      'branchName': instance.branchName,
      'accountNumber': instance.accountNumber,
      'iban': instance.iban,
      'swiftCode': instance.swiftCode,
      'currency': instance.currency,
    };

_ClientAuditInfo _$ClientAuditInfoFromJson(Map<String, dynamic> json) =>
    _ClientAuditInfo(
      fiscalYearStart: json['fiscalYearStart'] as String,
      fiscalYearEnd: json['fiscalYearEnd'] as String,
      currentAuditor: json['currentAuditor'] as String,
      previousAuditor: json['previousAuditor'] as String?,
      lastAuditDate: json['lastAuditDate'] == null
          ? null
          : DateTime.parse(json['lastAuditDate'] as String),
      riskLevel: json['riskLevel'] as String,
    );

Map<String, dynamic> _$ClientAuditInfoToJson(_ClientAuditInfo instance) =>
    <String, dynamic>{
      'fiscalYearStart': instance.fiscalYearStart,
      'fiscalYearEnd': instance.fiscalYearEnd,
      'currentAuditor': instance.currentAuditor,
      'previousAuditor': instance.previousAuditor,
      'lastAuditDate': instance.lastAuditDate?.toIso8601String(),
      'riskLevel': instance.riskLevel,
    };

_ServiceStep _$ServiceStepFromJson(Map<String, dynamic> json) => _ServiceStep(
  id: json['id'] as String,
  stepName: json['stepName'] as String,
  assignedTo: json['assignedTo'] as String,
  status: json['status'] as String,
  dueDate: json['dueDate'] == null
      ? null
      : DateTime.parse(json['dueDate'] as String),
  completionDate: json['completionDate'] == null
      ? null
      : DateTime.parse(json['completionDate'] as String),
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$ServiceStepToJson(_ServiceStep instance) =>
    <String, dynamic>{
      'id': instance.id,
      'stepName': instance.stepName,
      'assignedTo': instance.assignedTo,
      'status': instance.status,
      'dueDate': instance.dueDate?.toIso8601String(),
      'completionDate': instance.completionDate?.toIso8601String(),
      'notes': instance.notes,
    };

_ClientService _$ClientServiceFromJson(Map<String, dynamic> json) =>
    _ClientService(
      id: json['id'] as String,
      serviceNumber: json['serviceNumber'] as String,
      serviceName: json['serviceName'] as String,
      status: json['status'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      attachmentPath: json['attachmentPath'] as String?,
      steps:
          (json['steps'] as List<dynamic>?)
              ?.map((e) => ServiceStep.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$ClientServiceToJson(_ClientService instance) =>
    <String, dynamic>{
      'id': instance.id,
      'serviceNumber': instance.serviceNumber,
      'serviceName': instance.serviceName,
      'status': instance.status,
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate.toIso8601String(),
      'attachmentPath': instance.attachmentPath,
      'steps': instance.steps,
    };

_PBCRequestModel _$PBCRequestModelFromJson(Map<String, dynamic> json) =>
    _PBCRequestModel(
      id: json['id'] as String,
      documentName: json['documentName'] as String,
      description: json['description'] as String,
      status: json['status'] as String,
      requestedDate: DateTime.parse(json['requestedDate'] as String),
      uploadedDate: json['uploadedDate'] == null
          ? null
          : DateTime.parse(json['uploadedDate'] as String),
      attachmentPath: json['attachmentPath'] as String?,
    );

Map<String, dynamic> _$PBCRequestModelToJson(_PBCRequestModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'documentName': instance.documentName,
      'description': instance.description,
      'status': instance.status,
      'requestedDate': instance.requestedDate.toIso8601String(),
      'uploadedDate': instance.uploadedDate?.toIso8601String(),
      'attachmentPath': instance.attachmentPath,
    };

_ContractService _$ContractServiceFromJson(Map<String, dynamic> json) =>
    _ContractService(
      id: json['id'] as String,
      serviceId: json['serviceId'] as String,
      serviceName: json['serviceName'] as String,
      basePrice: (json['basePrice'] as num).toDouble(),
      discountPercentage: (json['discountPercentage'] as num).toDouble(),
      taxPercentage: (json['taxPercentage'] as num).toDouble(),
      isTaxIncluded: json['isTaxIncluded'] as bool,
      finalTotal: (json['finalTotal'] as num).toDouble(),
      contractBoilerplate: json['contractBoilerplate'] as String? ?? '',
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$ContractServiceToJson(_ContractService instance) =>
    <String, dynamic>{
      'id': instance.id,
      'serviceId': instance.serviceId,
      'serviceName': instance.serviceName,
      'basePrice': instance.basePrice,
      'discountPercentage': instance.discountPercentage,
      'taxPercentage': instance.taxPercentage,
      'isTaxIncluded': instance.isTaxIncluded,
      'finalTotal': instance.finalTotal,
      'contractBoilerplate': instance.contractBoilerplate,
      'notes': instance.notes,
    };

_ClientContract _$ClientContractFromJson(Map<String, dynamic> json) =>
    _ClientContract(
      id: json['id'] as String,
      contractNumber: json['contractNumber'] as String,
      contractType: json['contractType'] as String,
      secondPartyName: json['secondPartyName'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      financialPeriodEnd: DateTime.parse(json['financialPeriodEnd'] as String),
      services:
          (json['services'] as List<dynamic>?)
              ?.map((e) => ContractService.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      subtotal: (json['subtotal'] as num).toDouble(),
      totalDiscount: (json['totalDiscount'] as num).toDouble(),
      totalTax: (json['totalTax'] as num).toDouble(),
      contractValue: (json['contractValue'] as num).toDouble(),
      status: json['status'] as String,
      signatureStatus: json['signatureStatus'] as String,
      generatedDocumentPath: json['generatedDocumentPath'] as String?,
      internalNotes: json['internalNotes'] as String?,
    );

Map<String, dynamic> _$ClientContractToJson(_ClientContract instance) =>
    <String, dynamic>{
      'id': instance.id,
      'contractNumber': instance.contractNumber,
      'contractType': instance.contractType,
      'secondPartyName': instance.secondPartyName,
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate.toIso8601String(),
      'financialPeriodEnd': instance.financialPeriodEnd.toIso8601String(),
      'services': instance.services,
      'subtotal': instance.subtotal,
      'totalDiscount': instance.totalDiscount,
      'totalTax': instance.totalTax,
      'contractValue': instance.contractValue,
      'status': instance.status,
      'signatureStatus': instance.signatureStatus,
      'generatedDocumentPath': instance.generatedDocumentPath,
      'internalNotes': instance.internalNotes,
    };

_ClientBillingSettings _$ClientBillingSettingsFromJson(
  Map<String, dynamic> json,
) => _ClientBillingSettings(
  billingType: json['billingType'] as String,
  paymentTerms: json['paymentTerms'] as String,
  creditLimit: (json['creditLimit'] as num).toDouble(),
  currency: json['currency'] as String,
);

Map<String, dynamic> _$ClientBillingSettingsToJson(
  _ClientBillingSettings instance,
) => <String, dynamic>{
  'billingType': instance.billingType,
  'paymentTerms': instance.paymentTerms,
  'creditLimit': instance.creditLimit,
  'currency': instance.currency,
};

_ClientFinancialProfile _$ClientFinancialProfileFromJson(
  Map<String, dynamic> json,
) => _ClientFinancialProfile(
  annualRevenue: (json['annualRevenue'] as num).toDouble(),
  employeeCount: (json['employeeCount'] as num).toInt(),
  numberOfBranches: (json['numberOfBranches'] as num).toInt(),
  companySize: json['companySize'] as String,
);

Map<String, dynamic> _$ClientFinancialProfileToJson(
  _ClientFinancialProfile instance,
) => <String, dynamic>{
  'annualRevenue': instance.annualRevenue,
  'employeeCount': instance.employeeCount,
  'numberOfBranches': instance.numberOfBranches,
  'companySize': instance.companySize,
};

_ClientRiskProfile _$ClientRiskProfileFromJson(Map<String, dynamic> json) =>
    _ClientRiskProfile(
      riskLevel: json['riskLevel'] as String,
      riskFactors: (json['riskFactors'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      complianceNotes: json['complianceNotes'] as String?,
      legalCases: json['legalCases'] as String?,
    );

Map<String, dynamic> _$ClientRiskProfileToJson(_ClientRiskProfile instance) =>
    <String, dynamic>{
      'riskLevel': instance.riskLevel,
      'riskFactors': instance.riskFactors,
      'complianceNotes': instance.complianceNotes,
      'legalCases': instance.legalCases,
    };

_ClientInternalNote _$ClientInternalNoteFromJson(Map<String, dynamic> json) =>
    _ClientInternalNote(
      id: json['id'] as String,
      authorId: json['authorId'] as String,
      note: json['note'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$ClientInternalNoteToJson(_ClientInternalNote instance) =>
    <String, dynamic>{
      'id': instance.id,
      'authorId': instance.authorId,
      'note': instance.note,
      'createdAt': instance.createdAt.toIso8601String(),
    };

_ClientDocument _$ClientDocumentFromJson(Map<String, dynamic> json) =>
    _ClientDocument(
      id: json['id'] as String,
      documentNumber: json['documentNumber'] as String,
      documentName: json['documentName'] as String,
      category: json['category'] as String,
      issueDate: DateTime.parse(json['issueDate'] as String),
      expiryDate: json['expiryDate'] == null
          ? null
          : DateTime.parse(json['expiryDate'] as String),
      version: json['version'] as String,
      status: json['status'] as String,
      attachmentPath: json['attachmentPath'] as String,
    );

Map<String, dynamic> _$ClientDocumentToJson(_ClientDocument instance) =>
    <String, dynamic>{
      'id': instance.id,
      'documentNumber': instance.documentNumber,
      'documentName': instance.documentName,
      'category': instance.category,
      'issueDate': instance.issueDate.toIso8601String(),
      'expiryDate': instance.expiryDate?.toIso8601String(),
      'version': instance.version,
      'status': instance.status,
      'attachmentPath': instance.attachmentPath,
    };
