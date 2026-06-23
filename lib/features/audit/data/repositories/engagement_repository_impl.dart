import '../../domain/repositories/engagement_repository.dart';
import '../../data/models/engagement_models.dart';
import '../../../../core/utils/dummy_data_generator.dart';

class EngagementRepositoryImpl implements EngagementRepository {
  List<EngagementModel> get _engagements => DummyDataGenerator.engagements;

  @override
  Future<List<EngagementModel>> getEngagements() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _engagements;
  }

  @override
  Future<void> addEngagement(EngagementModel engagement) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _engagements.add(engagement);
  }
}
