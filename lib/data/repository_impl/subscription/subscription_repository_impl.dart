
import 'package:injectable/injectable.dart';
import 'package:isar_community/isar.dart';
import '../../../domain/entity/base/base_entity.dart';
import '../../../domain/repository/subscription/subscription_repository.dart';
import '../../data_source/database/database.dart';
import '../../models/local/subscription/subscription_model.dart';
import '../../models/local/subscription/payment_history_model.dart';
import '../../remapper/subscription_remapper.dart';

@Singleton(as: SubscriptionRepository)
class SubscriptionRepositoryImpl implements SubscriptionRepository {
  SubscriptionRepositoryImpl(this._db);
  final Database _db;

  @override
  Future<List<SubscriptionEntity>> getSubscriptions() async {
    final models = await _db.isar.subscriptionModels.where().findAll();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Stream<List<SubscriptionEntity>> watchSubscriptions() {
    return _db.isar.subscriptionModels
        .where()
        .watch()
        .map((models) => models.map((m) => m.toEntity()).toList());
  }

  @override
  Future<SubscriptionEntity?> getSubscriptionById(int id) async {
    final model = await _db.isar.subscriptionModels.get(id);
    return model?.toEntity();
  }

  @override
  Stream<SubscriptionEntity?> watchSubscriptionById(int id) {
    return _db.isar.subscriptionModels
        .watchObject(id, fireImmediately: true)
        .map((model) => model?.toEntity());
  }

  @override
  Future<void> saveSubscription(SubscriptionEntity entity) async {
    final model = SubscriptionModel()
      ..id = entity.id == 0 ? Isar.autoIncrement : entity.id
      ..name = entity.name
      ..icon = entity.icon
      ..category = entity.category
      ..amount = entity.amount
      ..currency = entity.currency
      ..billingCycle = entity.billingCycle
      ..customCycleDays = entity.customCycleDays
      ..startDate = entity.startDate
      ..nextRenewalDate = entity.nextRenewalDate
      ..reminderDays = entity.reminderDays
      ..paymentMethod = entity.paymentMethod
      ..colorValue = entity.colorValue
      ..notes = entity.notes
      ..status = entity.status
      ..createdAt = entity.createdAt
      ..updatedAt = entity.updatedAt;

    await _db.isar.writeTxn(() async {
      await _db.isar.subscriptionModels.put(model);
    });
  }

  @override
  Future<void> deleteSubscription(int id) async {
    await _db.isar.writeTxn(() async {
      await _db.isar.subscriptionModels.delete(id);
      await _db.isar.paymentHistoryModels.filter().subscriptionIdEqualTo(id).deleteAll();
    });
  }

  @override
  Future<List<PaymentHistoryEntity>> getPaymentHistory(int subscriptionId) async {
    final models = await _db.isar.paymentHistoryModels
        .filter()
        .subscriptionIdEqualTo(subscriptionId)
        .sortByPaymentDateDesc()
        .findAll();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<void> addPaymentHistory(PaymentHistoryEntity entity) async {
    final model = PaymentHistoryModel()
      ..id = entity.id == 0 ? Isar.autoIncrement : entity.id
      ..subscriptionId = entity.subscriptionId
      ..paymentDate = entity.paymentDate
      ..amount = entity.amount
      ..currency = entity.currency
      ..status = entity.status
      ..note = entity.note
      ..createdAt = entity.createdAt;

    await _db.isar.writeTxn(() async {
      await _db.isar.paymentHistoryModels.put(model);
    });
  }

  @override
  Future<List<SubscriptionEntity>> getUpcomingSubscriptions(DateTime within) async {
    final models = await _db.isar.subscriptionModels
        .filter()
        .nextRenewalDateLessThan(within)
        .sortByNextRenewalDate()
        .findAll();
    return models.map((m) => m.toEntity()).toList();
  }
}
