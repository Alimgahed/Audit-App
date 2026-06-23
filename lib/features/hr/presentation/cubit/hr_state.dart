import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/models/hr_models.dart';

part 'hr_state.freezed.dart';

@freezed
abstract class HrState with _$HrState {
  const factory HrState.initial() = _Initial;
  const factory HrState.loading() = _Loading;
  const factory HrState.loaded(List<EmployeeModel> employees) = _Loaded;
  const factory HrState.error(String message) = _Error;
}
