import '../models/training_plan_model.dart';

abstract class TrainingPlanRepository {
  Future<TrainingPlanModel> getTrainingPlan();
}
