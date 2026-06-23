import 'package:freezed_annotation/freezed_annotation.dart';

part 'service_template_model.freezed.dart';
part 'service_template_model.g.dart';

@freezed
abstract class ServiceStepTemplate with _$ServiceStepTemplate {
  const factory ServiceStepTemplate({
    required String id,
    required String stepName,
    required String defaultAssignedRole,
    required int estimatedDurationDays,
  }) = _ServiceStepTemplate;

  factory ServiceStepTemplate.fromJson(Map<String, dynamic> json) => _$ServiceStepTemplateFromJson(json);
}

@freezed
abstract class ServiceTemplateModel with _$ServiceTemplateModel {
  const factory ServiceTemplateModel({
    required String id,
    required String serviceName,
    required String description,
    @Default([]) List<ServiceStepTemplate> defaultSteps,
    required String category,
    @Default('') String contractBoilerplate,
  }) = _ServiceTemplateModel;

  factory ServiceTemplateModel.fromJson(Map<String, dynamic> json) => _$ServiceTemplateModelFromJson(json);
}
