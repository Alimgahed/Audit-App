import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/repositories/engagement_repository.dart';
import '../../data/models/engagement_models.dart';

part 'engagement_cubit.freezed.dart';
part 'engagement_state.dart';

class EngagementCubit extends Cubit<EngagementState> {
  final EngagementRepository repository;

  EngagementCubit({required this.repository})
    : super(const EngagementState.initial());

  Future<void> fetchEngagements() async {
    emit(const EngagementState.loading());
    try {
      final engagements = await repository.getEngagements();
      emit(EngagementState.loaded(engagements));
    } catch (e) {
      emit(EngagementState.error(e.toString()));
    }
  }

  Future<void> addEngagement(EngagementModel engagement) async {
    emit(const EngagementState.loading());
    try {
      await repository.addEngagement(engagement);
      final engagements = await repository.getEngagements();
      emit(EngagementState.loaded(engagements));
    } catch (e) {
      emit(EngagementState.error(e.toString()));
    }
  }
}
