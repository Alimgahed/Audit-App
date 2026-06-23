import 'package:freezed_annotation/freezed_annotation.dart';
import 'sub_models/client_sub_models.dart';

part 'client_model.freezed.dart';
part 'client_model.g.dart';

@freezed
abstract class ClientModel with _$ClientModel {
  const ClientModel._();
  
  const factory ClientModel({
    required String id,
    // 1. Basic Information
    required String clientCode,
    required String nameAr,
    required String nameEn,
    required String clientType, // Listed, Private, Government
    required String industry,
    required String status,
    String? logoUrl,
    String? website,
    String? description,

    // Nested Sections
    ClientLegalInfo? legalInfo, // 2. Legal Info
    
    // 3. Contact Info (Main)
    required String mainEmail,
    required String mainPhone,
    String? secondaryEmail,
    String? mobile,
    String? fax,

    // Lists
    @Default([]) List<ClientContactPerson> contactPersons, // 4. Contacts
    @Default([]) List<ClientBranch> branches, // 5. Branches
    @Default([]) List<ClientBankAccount> bankAccounts, // 6. Banking
    
    ClientAuditInfo? auditInfo, // 7. Audit Info
    
    @Default([]) List<ClientService> services, // 8. Services
    @Default([]) List<ClientContract> contracts, // 9. Contracts
    
    ClientBillingSettings? billingSettings, // 10. Billing Settings
    ClientFinancialProfile? financialProfile, // 11. Financial Profile
    ClientRiskProfile? riskProfile, // 12. Risk Profile
    
    @Default([]) List<ClientInternalNote> internalNotes, // 13. Internal Notes
    @Default([]) List<ClientDocument> documents, // Client Document Management
    @Default([]) List<PBCRequestModel> pbcRequests, // PBC Requests

  }) = _ClientModel;

  bool get isCurrentClient {
    if (contracts.isEmpty) return false;
    return contracts.any((c) => c.status == 'ساري' && c.endDate.isAfter(DateTime.now()));
  }

  ClientRiskProfile get calculatedRiskProfile {
    List<String> riskFactors = [];
    List<String> complianceNotes = [];
    int riskScore = 0; // 0: low, 1: medium, 2: high
    
    void checkExpiry(String docName, DateTime? expiry) {
      if (expiry == null) return;
      final now = DateTime.now();
      final daysDiff = expiry.difference(now).inDays;
      if (daysDiff < 0) {
        riskScore = 2; // High
        complianceNotes.add('$docName منتهية منذ ${-daysDiff} يوم');
        riskFactors.add('انتهاء مستندات هامة ($docName)');
      } else if (daysDiff <= 30) {
        if (riskScore < 1) riskScore = 1; // Medium
        complianceNotes.add('$docName تنتهي قريباً (متبقي $daysDiff يوم)');
        riskFactors.add('مستندات تنتهي قريباً ($docName)');
      }
    }

    checkExpiry('السجل التجاري', legalInfo?.commercialRegistrationExpiryDate);
    checkExpiry('البطاقة الضريبية', legalInfo?.taxRegistrationExpiryDate);
    checkExpiry('شهادة القيمة المضافة', legalInfo?.vatRegistrationExpiryDate);

    String riskLevel = 'منخفض';
    if (riskScore == 2) riskLevel = 'عالي';
    else if (riskScore == 1) riskLevel = 'متوسط';

    if (riskScore == 0) {
      complianceNotes.add('جميع المستندات سارية ومستوفاة');
    }

    return ClientRiskProfile(
      riskLevel: riskLevel,
      riskFactors: riskFactors.toSet().toList(), // unique
      complianceNotes: complianceNotes.join(' | '),
    );
  }

  factory ClientModel.fromJson(Map<String, dynamic> json) => _$ClientModelFromJson(json);
}
