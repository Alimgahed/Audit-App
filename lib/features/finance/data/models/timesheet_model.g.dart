// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timesheet_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TimesheetModel _$TimesheetModelFromJson(Map<String, dynamic> json) =>
    _TimesheetModel(
      id: json['id'] as String,
      employeeId: json['employeeId'] as String,
      engagementId: json['engagementId'] as String,
      date: DateTime.parse(json['date'] as String),
      hours: (json['hours'] as num).toDouble(),
      isBillable: json['isBillable'] as bool,
      status: json['status'] as String,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$TimesheetModelToJson(_TimesheetModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employeeId': instance.employeeId,
      'engagementId': instance.engagementId,
      'date': instance.date.toIso8601String(),
      'hours': instance.hours,
      'isBillable': instance.isBillable,
      'status': instance.status,
      'description': instance.description,
    };
