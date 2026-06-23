// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'engagement_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EngagementTeamMember _$EngagementTeamMemberFromJson(
  Map<String, dynamic> json,
) => _EngagementTeamMember(
  employeeId: json['employeeId'] as String,
  name: json['name'] as String,
  role: json['role'] as String,
);

Map<String, dynamic> _$EngagementTeamMemberToJson(
  _EngagementTeamMember instance,
) => <String, dynamic>{
  'employeeId': instance.employeeId,
  'name': instance.name,
  'role': instance.role,
};

_EngagementModel _$EngagementModelFromJson(Map<String, dynamic> json) =>
    _EngagementModel(
      id: json['id'] as String,
      clientId: json['clientId'] as String,
      contractId: json['contractId'] as String?,
      serviceId: json['serviceId'] as String?,
      name: json['name'] as String,
      status: json['status'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      teamMembers: (json['teamMembers'] as List<dynamic>)
          .map((e) => EngagementTeamMember.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$EngagementModelToJson(_EngagementModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'clientId': instance.clientId,
      'contractId': instance.contractId,
      'serviceId': instance.serviceId,
      'name': instance.name,
      'status': instance.status,
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate.toIso8601String(),
      'teamMembers': instance.teamMembers,
    };

_AuditFileModel _$AuditFileModelFromJson(Map<String, dynamic> json) =>
    _AuditFileModel(
      id: json['id'] as String,
      engagementId: json['engagementId'] as String,
      sections: (json['sections'] as List<dynamic>)
          .map((e) => AuditSection.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AuditFileModelToJson(_AuditFileModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'engagementId': instance.engagementId,
      'sections': instance.sections,
    };

_AuditSection _$AuditSectionFromJson(Map<String, dynamic> json) =>
    _AuditSection(
      id: json['id'] as String,
      title: json['title'] as String,
      subSections:
          (json['subSections'] as List<dynamic>?)
              ?.map((e) => AuditSection.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      programs:
          (json['programs'] as List<dynamic>?)
              ?.map((e) => AuditProgram.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      workingPapers:
          (json['workingPapers'] as List<dynamic>?)
              ?.map(
                (e) => WorkingPaperModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$AuditSectionToJson(_AuditSection instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'subSections': instance.subSections,
      'programs': instance.programs,
      'workingPapers': instance.workingPapers,
    };

_AuditProgram _$AuditProgramFromJson(Map<String, dynamic> json) =>
    _AuditProgram(
      id: json['id'] as String,
      title: json['title'] as String,
      procedures: (json['procedures'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$AuditProgramToJson(_AuditProgram instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'procedures': instance.procedures,
    };

_AuditTaskModel _$AuditTaskModelFromJson(Map<String, dynamic> json) =>
    _AuditTaskModel(
      id: json['id'] as String,
      engagementId: json['engagementId'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      priority: json['priority'] as String,
      plannedStart: DateTime.parse(json['plannedStart'] as String),
      plannedEnd: DateTime.parse(json['plannedEnd'] as String),
      status: json['status'] as String,
      progress: (json['progress'] as num).toDouble(),
      assignedTo: json['assignedTo'] as String,
      assignedBy: json['assignedBy'] as String,
      requiredRole: json['requiredRole'] as String,
      estimatedHours: (json['estimatedHours'] as num).toDouble(),
      category: json['category'] as String,
      dueDays: (json['dueDays'] as num).toInt(),
      assignmentReason: json['assignmentReason'] as String?,
    );

Map<String, dynamic> _$AuditTaskModelToJson(_AuditTaskModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'engagementId': instance.engagementId,
      'title': instance.title,
      'description': instance.description,
      'priority': instance.priority,
      'plannedStart': instance.plannedStart.toIso8601String(),
      'plannedEnd': instance.plannedEnd.toIso8601String(),
      'status': instance.status,
      'progress': instance.progress,
      'assignedTo': instance.assignedTo,
      'assignedBy': instance.assignedBy,
      'requiredRole': instance.requiredRole,
      'estimatedHours': instance.estimatedHours,
      'category': instance.category,
      'dueDays': instance.dueDays,
      'assignmentReason': instance.assignmentReason,
    };

_RiskModel _$RiskModelFromJson(Map<String, dynamic> json) => _RiskModel(
  id: json['id'] as String,
  title: json['title'] as String,
  category: json['category'] as String,
  probability: json['probability'] as String,
  impact: json['impact'] as String,
  riskLevel: json['riskLevel'] as String,
  description: json['description'] as String,
  recommendation: json['recommendation'] as String,
  source: json['source'] as String? ?? 'manual',
  referenceId: json['referenceId'] as String?,
  status: json['status'] as String? ?? 'Open',
  identifiedAt: json['identifiedAt'] == null
      ? null
      : DateTime.parse(json['identifiedAt'] as String),
);

Map<String, dynamic> _$RiskModelToJson(_RiskModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'category': instance.category,
      'probability': instance.probability,
      'impact': instance.impact,
      'riskLevel': instance.riskLevel,
      'description': instance.description,
      'recommendation': instance.recommendation,
      'source': instance.source,
      'referenceId': instance.referenceId,
      'status': instance.status,
      'identifiedAt': instance.identifiedAt?.toIso8601String(),
    };

_WorkingPaperModel _$WorkingPaperModelFromJson(Map<String, dynamic> json) =>
    _WorkingPaperModel(
      id: json['id'] as String,
      title: json['title'] as String,
      area: json['area'] as String,
      objective: json['objective'] as String,
      procedure: json['procedure'] as String,
      result: json['result'] as String,
      conclusion: json['conclusion'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$WorkingPaperModelToJson(_WorkingPaperModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'area': instance.area,
      'objective': instance.objective,
      'procedure': instance.procedure,
      'result': instance.result,
      'conclusion': instance.conclusion,
      'status': instance.status,
    };

_FindingModel _$FindingModelFromJson(Map<String, dynamic> json) =>
    _FindingModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      severity: json['severity'] as String,
      rootCause: json['rootCause'] as String,
      impact: json['impact'] as String,
      recommendation: json['recommendation'] as String,
      responsibleDepartment: json['responsibleDepartment'] as String,
      targetDate: DateTime.parse(json['targetDate'] as String),
      status: json['status'] as String,
    );

Map<String, dynamic> _$FindingModelToJson(_FindingModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'severity': instance.severity,
      'rootCause': instance.rootCause,
      'impact': instance.impact,
      'recommendation': instance.recommendation,
      'responsibleDepartment': instance.responsibleDepartment,
      'targetDate': instance.targetDate.toIso8601String(),
      'status': instance.status,
    };

_CorrectiveActionModel _$CorrectiveActionModelFromJson(
  Map<String, dynamic> json,
) => _CorrectiveActionModel(
  id: json['id'] as String,
  findingId: json['findingId'] as String,
  status: json['status'] as String,
  description: json['description'] as String,
);

Map<String, dynamic> _$CorrectiveActionModelToJson(
  _CorrectiveActionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'findingId': instance.findingId,
  'status': instance.status,
  'description': instance.description,
};
