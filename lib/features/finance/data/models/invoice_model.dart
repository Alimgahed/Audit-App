import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoice_model.freezed.dart';
part 'invoice_model.g.dart';

@freezed
abstract class InvoiceModel with _$InvoiceModel {
  const InvoiceModel._();
  
  const factory InvoiceModel({
    required String id,
    required String invoiceNo,
    required String clientId,
    String? clientName,
    String? engagementId,
    required String type, // Monthly Agreement, Agreement, مطالبة (Claim), Expenses
    required double sellingPrice,
    required double expenses, // If expenses are billed to client
    required double amount,
    required double vatAmount,
    required double totalAmount,
    required DateTime issueDate,
    required DateTime dueDate,
    required String status, // Draft, Sent, Paid, Overdue
  }) = _InvoiceModel;

  factory InvoiceModel.fromJson(Map<String, dynamic> json) => _$InvoiceModelFromJson(json);
}
