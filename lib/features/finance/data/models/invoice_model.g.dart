// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InvoiceModel _$InvoiceModelFromJson(Map<String, dynamic> json) =>
    _InvoiceModel(
      id: json['id'] as String,
      invoiceNo: json['invoiceNo'] as String,
      clientId: json['clientId'] as String,
      clientName: json['clientName'] as String?,
      engagementId: json['engagementId'] as String?,
      type: json['type'] as String,
      sellingPrice: (json['sellingPrice'] as num).toDouble(),
      expenses: (json['expenses'] as num).toDouble(),
      amount: (json['amount'] as num).toDouble(),
      vatAmount: (json['vatAmount'] as num).toDouble(),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      issueDate: DateTime.parse(json['issueDate'] as String),
      dueDate: DateTime.parse(json['dueDate'] as String),
      status: json['status'] as String,
    );

Map<String, dynamic> _$InvoiceModelToJson(_InvoiceModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'invoiceNo': instance.invoiceNo,
      'clientId': instance.clientId,
      'clientName': instance.clientName,
      'engagementId': instance.engagementId,
      'type': instance.type,
      'sellingPrice': instance.sellingPrice,
      'expenses': instance.expenses,
      'amount': instance.amount,
      'vatAmount': instance.vatAmount,
      'totalAmount': instance.totalAmount,
      'issueDate': instance.issueDate.toIso8601String(),
      'dueDate': instance.dueDate.toIso8601String(),
      'status': instance.status,
    };
