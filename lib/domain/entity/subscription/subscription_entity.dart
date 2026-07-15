part of '../base/base_entity.dart';

@freezed
sealed class SubscriptionEntity with _$SubscriptionEntity {
  const factory SubscriptionEntity({
    required int id,
    required String name,
    required String? icon,
    required SubscriptionCategory category,
    required double amount,
    required String currency,
    required BillingCycle billingCycle,
    required int? customCycleDays,
    required DateTime startDate,
    required DateTime nextRenewalDate,
    required List<int> reminderDays,
    required PaymentMethod paymentMethod,
    required int colorValue,
    required String? notes,
    required SubscriptionStatus status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _SubscriptionEntity;
}
