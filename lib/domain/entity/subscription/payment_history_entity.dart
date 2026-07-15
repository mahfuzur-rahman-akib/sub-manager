part of '../base/base_entity.dart';

@freezed
sealed class PaymentHistoryEntity with _$PaymentHistoryEntity {
  const factory PaymentHistoryEntity({
    required int id,
    required int subscriptionId,
    required DateTime paymentDate,
    required double amount,
    required String currency,
    required PaymentStatus status,
    required String? note,
    required DateTime createdAt,
  }) = _PaymentHistoryEntity;
}
