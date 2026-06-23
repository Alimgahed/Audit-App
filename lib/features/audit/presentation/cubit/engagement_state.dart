part of 'engagement_cubit.dart';

@freezed
class EngagementState with _$EngagementState {
  const factory EngagementState.initial() = _Initial;
  const factory EngagementState.loading() = _Loading;
  const factory EngagementState.loaded(List<EngagementModel> engagements) =
      _Loaded;
  const factory EngagementState.error(String message) = _Error;
}
