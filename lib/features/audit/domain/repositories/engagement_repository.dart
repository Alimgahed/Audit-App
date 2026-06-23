import '../../data/models/engagement_models.dart';

abstract class EngagementRepository {
  Future<List<EngagementModel>> getEngagements();
  Future<void> addEngagement(EngagementModel engagement);
}
