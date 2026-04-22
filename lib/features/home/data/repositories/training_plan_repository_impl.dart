import '../../domain/repositories/training_plan_repository.dart';
import '../models/training_plan_model.dart';

class TrainingPlanRepositoryImpl implements TrainingPlanRepository {
  @override
  Future<TrainingPlanModel> getTrainingPlan() async {
    return TrainingPlanModel(
      title: "Hey Rakesh",
      message: "You need to look into your\nweekend marathon training\nplan",
    );
  }
}
