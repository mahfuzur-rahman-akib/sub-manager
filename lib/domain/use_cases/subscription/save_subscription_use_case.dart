import 'package:injectable/injectable.dart';
import '../../entity/base/base_entity.dart';
import '../../repository/subscription/subscription_repository.dart';

@singleton
class SaveSubscriptionUseCase {
  SaveSubscriptionUseCase(this._repository);
  final SubscriptionRepository _repository;

  Future<void> execute(SubscriptionEntity subscription) {
    return _repository.saveSubscription(subscription);
  }
}
