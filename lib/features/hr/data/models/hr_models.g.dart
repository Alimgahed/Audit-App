// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hr_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PettyCashModel _$PettyCashModelFromJson(Map<String, dynamic> json) =>
    _PettyCashModel(
      id: json['id'] as String,
      employeeId: json['employeeId'] as String,
      amount: (json['amount'] as num).toDouble(),
      type: json['type'] as String,
      issueDate: DateTime.parse(json['issueDate'] as String),
      status: json['status'] as String,
      description: json['description'] as String,
    );

Map<String, dynamic> _$PettyCashModelToJson(_PettyCashModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employeeId': instance.employeeId,
      'amount': instance.amount,
      'type': instance.type,
      'issueDate': instance.issueDate.toIso8601String(),
      'status': instance.status,
      'description': instance.description,
    };

_SalaryModel _$SalaryModelFromJson(Map<String, dynamic> json) => _SalaryModel(
  id: json['id'] as String,
  payrollElement: json['payrollElement'] as String,
  amount: (json['amount'] as num).toDouble(),
  date: DateTime.parse(json['date'] as String),
);

Map<String, dynamic> _$SalaryModelToJson(_SalaryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'payrollElement': instance.payrollElement,
      'amount': instance.amount,
      'date': instance.date.toIso8601String(),
    };

_EmployeeModel _$EmployeeModelFromJson(Map<String, dynamic> json) =>
    _EmployeeModel(
      id: json['id'] as String,
      fullName: json['fullName'] as String,
      position: json['position'] as String,
      department: json['department'] as String,
      baseSalary: (json['baseSalary'] as num).toDouble(),
      joinDate: DateTime.parse(json['joinDate'] as String),
      status: json['status'] as String,
      pettyCash:
          (json['pettyCash'] as List<dynamic>?)
              ?.map((e) => PettyCashModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      salaries:
          (json['salaries'] as List<dynamic>?)
              ?.map((e) => SalaryModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$EmployeeModelToJson(_EmployeeModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fullName': instance.fullName,
      'position': instance.position,
      'department': instance.department,
      'baseSalary': instance.baseSalary,
      'joinDate': instance.joinDate.toIso8601String(),
      'status': instance.status,
      'pettyCash': instance.pettyCash,
      'salaries': instance.salaries,
    };
