// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExpenseModel _$ExpenseModelFromJson(Map<String, dynamic> json) =>
    _ExpenseModel(
      id: json['id'] as String,
      employeeId: json['employeeId'] as String?,
      type: json['type'] as String,
      category: json['category'] as String,
      description: json['description'] as String,
      amount: (json['amount'] as num).toDouble(),
      date: DateTime.parse(json['date'] as String),
      isRecoverable: json['isRecoverable'] as bool,
      engagementId: json['engagementId'] as String?,
      clientId: json['clientId'] as String?,
      clientName: json['clientName'] as String?,
      status: json['status'] as String,
      receiptUrl: json['receiptUrl'] as String?,
    );

Map<String, dynamic> _$ExpenseModelToJson(_ExpenseModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employeeId': instance.employeeId,
      'type': instance.type,
      'category': instance.category,
      'description': instance.description,
      'amount': instance.amount,
      'date': instance.date.toIso8601String(),
      'isRecoverable': instance.isRecoverable,
      'engagementId': instance.engagementId,
      'clientId': instance.clientId,
      'clientName': instance.clientName,
      'status': instance.status,
      'receiptUrl': instance.receiptUrl,
    };
