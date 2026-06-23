import 'package:freezed_annotation/freezed_annotation.dart';

part 'client_sub_models.freezed.dart';
part 'client_sub_models.g.dart';

@freezed
abstract class ClientLegalInfo with _$ClientLegalInfo {
  const factory ClientLegalInfo({
    required String commercialRegistrationNumber,
    required DateTime commercialRegistrationIssueDate,
    required DateTime commercialRegistrationExpiryDate,
    required String taxRegistrationNumber,
    DateTime? taxRegistrationExpiryDate,
    required String vatRegistrationNumber,
    DateTime? vatRegistrationExpiryDate,
    required String legalForm,
    double? capital,
    DateTime? establishmentDate,
    String? chamberOfCommerceNumber,
  }) = _ClientLegalInfo;
  factory ClientLegalInfo.fromJson(Map<String, dynamic> json) => _$ClientLegalInfoFromJson(json);
}

@freezed
abstract class ClientContactPerson with _$ClientContactPerson {
  const factory ClientContactPerson({
    required String id,
    required String fullName,
    required String position,
    required String email,
    required String phone,
    String? mobile,
    String? notes,
  }) = _ClientContactPerson;
  factory ClientContactPerson.fromJson(Map<String, dynamic> json) => _$ClientContactPersonFromJson(json);
}

@freezed
abstract class ClientBranch with _$ClientBranch {
  const factory ClientBranch({
    required String id,
    required String branchName,
    required String country,
    required String city,
    required String address,
    String? postalCode,
    String? branchManager,
  }) = _ClientBranch;
  factory ClientBranch.fromJson(Map<String, dynamic> json) => _$ClientBranchFromJson(json);
}

@freezed
abstract class ClientBankAccount with _$ClientBankAccount {
  const factory ClientBankAccount({
    required String id,
    required String bankName,
    required String branchName,
    required String accountNumber,
    required String iban,
    required String swiftCode,
    required String currency,
  }) = _ClientBankAccount;
  factory ClientBankAccount.fromJson(Map<String, dynamic> json) => _$ClientBankAccountFromJson(json);
}

@freezed
abstract class ClientAuditInfo with _$ClientAuditInfo {
  const factory ClientAuditInfo({
    required String fiscalYearStart, // e.g., '01-01'
    required String fiscalYearEnd,   // e.g., '12-31'
    required String currentAuditor,
    String? previousAuditor,
    DateTime? lastAuditDate,
    required String riskLevel,
  }) = _ClientAuditInfo;
  factory ClientAuditInfo.fromJson(Map<String, dynamic> json) => _$ClientAuditInfoFromJson(json);
}

@freezed
abstract class ServiceStep with _$ServiceStep {
  const factory ServiceStep({
    required String id,
    required String stepName,
    required String assignedTo, // e.g., 'أ/ محمود - مدير ضرائب'
    required String status, // Pending, In Progress, Completed
    DateTime? dueDate,
    DateTime? completionDate,
    String? notes,
  }) = _ServiceStep;
  factory ServiceStep.fromJson(Map<String, dynamic> json) => _$ServiceStepFromJson(json);
}

@freezed
abstract class ClientService with _$ClientService {
  const factory ClientService({
    required String id,
    required String serviceNumber,
    required String serviceName,
    required String status,
    required DateTime startDate,
    required DateTime endDate,
    String? attachmentPath,
    @Default([]) List<ServiceStep> steps,
  }) = _ClientService;
  factory ClientService.fromJson(Map<String, dynamic> json) => _$ClientServiceFromJson(json);
}

@freezed
abstract class PBCRequestModel with _$PBCRequestModel {
  const factory PBCRequestModel({
    required String id,
    required String documentName,
    required String description,
    required String status, // Requested, Uploaded, Approved, Rejected
    required DateTime requestedDate,
    DateTime? uploadedDate,
    String? attachmentPath,
  }) = _PBCRequestModel;
  factory PBCRequestModel.fromJson(Map<String, dynamic> json) => _$PBCRequestModelFromJson(json);
}

@freezed
abstract class ContractService with _$ContractService {
  const factory ContractService({
    required String id,
    required String serviceId,
    required String serviceName,
    required double basePrice,
    required double discountPercentage,
    required double taxPercentage,
    required bool isTaxIncluded,
    required double finalTotal,
    @Default('') String contractBoilerplate,
    String? notes,
  }) = _ContractService;
  factory ContractService.fromJson(Map<String, dynamic> json) => _$ContractServiceFromJson(json);
}

@freezed
abstract class ClientContract with _$ClientContract {
  const factory ClientContract({
    required String id,
    required String contractNumber,
    required String contractType,
    required String secondPartyName,
    required DateTime startDate,
    required DateTime endDate,
    required DateTime financialPeriodEnd,
    @Default([]) List<ContractService> services,
    required double subtotal,
    required double totalDiscount,
    required double totalTax,
    required double contractValue,
    required String status,
    required String signatureStatus,
    String? generatedDocumentPath,
    String? internalNotes,
  }) = _ClientContract;
  factory ClientContract.fromJson(Map<String, dynamic> json) => _$ClientContractFromJson(json);
}

@freezed
abstract class ClientBillingSettings with _$ClientBillingSettings {
  const factory ClientBillingSettings({
    required String billingType, // Fixed Fee, Hourly, Retainer, Milestone
    required String paymentTerms,
    required double creditLimit,
    required String currency,
  }) = _ClientBillingSettings;
  factory ClientBillingSettings.fromJson(Map<String, dynamic> json) => _$ClientBillingSettingsFromJson(json);
}

@freezed
abstract class ClientFinancialProfile with _$ClientFinancialProfile {
  const factory ClientFinancialProfile({
    required double annualRevenue,
    required int employeeCount,
    required int numberOfBranches,
    required String companySize, // SME, Large, Enterprise
  }) = _ClientFinancialProfile;
  factory ClientFinancialProfile.fromJson(Map<String, dynamic> json) => _$ClientFinancialProfileFromJson(json);
}

@freezed
abstract class ClientRiskProfile with _$ClientRiskProfile {
  const factory ClientRiskProfile({
    required String riskLevel, // High, Medium, Low
    required List<String> riskFactors,
    String? complianceNotes,
    String? legalCases,
  }) = _ClientRiskProfile;
  factory ClientRiskProfile.fromJson(Map<String, dynamic> json) => _$ClientRiskProfileFromJson(json);
}

@freezed
abstract class ClientInternalNote with _$ClientInternalNote {
  const factory ClientInternalNote({
    required String id,
    required String authorId,
    required String note,
    required DateTime createdAt,
  }) = _ClientInternalNote;
  factory ClientInternalNote.fromJson(Map<String, dynamic> json) => _$ClientInternalNoteFromJson(json);
}

@freezed
abstract class ClientDocument with _$ClientDocument {
  const factory ClientDocument({
    required String id,
    required String documentNumber,
    required String documentName,
    required String category, // Commercial Registration, Tax Card, etc.
    required DateTime issueDate,
    DateTime? expiryDate,
    required String version,
    required String status,
    required String attachmentPath, // asset path or URL
  }) = _ClientDocument;
  factory ClientDocument.fromJson(Map<String, dynamic> json) => _$ClientDocumentFromJson(json);
}
