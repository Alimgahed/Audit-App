import 'package:freezed_annotation/freezed_annotation.dart';

part 'timesheet_model.freezed.dart';
part 'timesheet_model.g.dart';

@freezed
abstract class TimesheetModel with _$TimesheetModel {
  const TimesheetModel._();
  
  const factory TimesheetModel({
    required String id,
    required String employeeId,
    required String engagementId,
    required DateTime date,
    required double hours,
    required bool isBillable,
    required String status, // Pending, Approved, Rejected
    String? description,
  }) = _TimesheetModel;

  factory TimesheetModel.fromJson(Map<String, dynamic> json) => _$TimesheetModelFromJson(json);
}
