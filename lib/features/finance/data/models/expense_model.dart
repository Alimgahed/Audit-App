import 'package:freezed_annotation/freezed_annotation.dart';

part 'expense_model.freezed.dart';
part 'expense_model.g.dart';

@freezed
abstract class ExpenseModel with _$ExpenseModel {
  const ExpenseModel._();
  
  const factory ExpenseModel({
    required String id,
    String? employeeId,
    required String type, // Office Operation, Customers
    required String category, // Travel, Meals, Supplies, etc.
    required String description,
    required double amount,
    required DateTime date,
    required bool isRecoverable,
    String? engagementId,
    String? clientId,
    String? clientName,
    required String status, // Submitted, Approved, Reimbursed
    String? receiptUrl,
  }) = _ExpenseModel;

  factory ExpenseModel.fromJson(Map<String, dynamic> json) => _$ExpenseModelFromJson(json);
}
