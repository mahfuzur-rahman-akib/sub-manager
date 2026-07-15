import '../../entity/base/base_entity.dart';

abstract class SubscriptionRepository {
  Future<List<SubscriptionEntity>> getSubscriptions();
  Stream<List<SubscriptionEntity>> watchSubscriptions();
  Future<SubscriptionEntity?> getSubscriptionById(int id);
  Stream<SubscriptionEntity?> watchSubscriptionById(int id);
  Future<void> saveSubscription(SubscriptionEntity subscription);
  Future<void> deleteSubscription(int id);
  Future<List<PaymentHistoryEntity>> getPaymentHistory(int subscriptionId);
  Future<void> addPaymentHistory(PaymentHistoryEntity history);
  Future<List<SubscriptionEntity>> getUpcomingSubscriptions(DateTime within);
}
