import '../repositories/training_plan_repository.dart';
import '../../data/models/training_plan_model.dart';

class GetTrainingPlan {
  final TrainingPlanRepository repository;

  GetTrainingPlan(this.repository);

  Future<TrainingPlanModel> execute() async {
    return await repository.getTrainingPlan();
  }
}
