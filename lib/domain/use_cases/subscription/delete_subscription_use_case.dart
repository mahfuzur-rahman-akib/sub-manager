import 'package:injectable/injectable.dart';
import '../../repository/subscription/subscription_repository.dart';

@singleton
class DeleteSubscriptionUseCase {
  DeleteSubscriptionUseCase(this._repository);
  final SubscriptionRepository _repository;

  Future<void> execute(int id) {
    return _repository.deleteSubscription(id);
  }
}
