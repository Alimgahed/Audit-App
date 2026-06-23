import 'package:freezed_annotation/freezed_annotation.dart';

part 'hr_models.freezed.dart';
part 'hr_models.g.dart';

@freezed
abstract class PettyCashModel with _$PettyCashModel {
  const factory PettyCashModel({
    required String id,
    required String employeeId,
    required double amount,
    required String type, // مثلاً: عهدة مؤقتة، عهدة مستديمة
    required DateTime issueDate,
    required String status, // مفتوحة، تمت التسوية
    required String description,
  }) = _PettyCashModel;

  factory PettyCashModel.fromJson(Map<String, dynamic> json) => _$PettyCashModelFromJson(json);
}

@freezed
abstract class SalaryModel with _$SalaryModel {
  const factory SalaryModel({
    required String id,
    required String payrollElement, // e.g. Basic, Allowance, Deduction, Bonus
    required double amount,
    required DateTime date,
  }) = _SalaryModel;

  factory SalaryModel.fromJson(Map<String, dynamic> json) => _$SalaryModelFromJson(json);
}

@freezed
abstract class EmployeeModel with _$EmployeeModel {
  const factory EmployeeModel({
    required String id,
    required String fullName,
    required String position,
    required String department,
    required double baseSalary,
    required DateTime joinDate,
    required String status, // نشط، إجازة، مستقيل
    @Default([]) List<PettyCashModel> pettyCash, // العهد الخاصة بالموظف
    @Default([]) List<SalaryModel> salaries, // تفاصيل الراتب
  }) = _EmployeeModel;

  const EmployeeModel._();

  double get totalOpenPettyCash {
    return pettyCash
        .where((pc) => pc.status == 'مفتوحة')
        .fold(0.0, (sum, pc) => sum + pc.amount);
  }

  factory EmployeeModel.fromJson(Map<String, dynamic> json) => _$EmployeeModelFromJson(json);
}
