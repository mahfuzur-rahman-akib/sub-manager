import 'package:injectable/injectable.dart';
import '../../entity/base/base_entity.dart';
import '../../repository/subscription/subscription_repository.dart';

@singleton
class GetSubscriptionsUseCase {
  GetSubscriptionsUseCase(this._repository);
  final SubscriptionRepository _repository;

  Future<List<SubscriptionEntity>> execute() {
    return _repository.getSubscriptions();
  }

  Stream<List<SubscriptionEntity>> watch() {
    return _repository.watchSubscriptions();
  }
}
