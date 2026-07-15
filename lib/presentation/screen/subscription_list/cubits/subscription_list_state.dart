part of 'subscription_list_cubit.dart';

@freezed
sealed class SubscriptionListState with _$SubscriptionListState {
  const SubscriptionListState._();

  const factory SubscriptionListState({
    @Default(BaseStatus.initial()) BaseStatus status,
    @Default([]) List<SubscriptionEntity> subscriptions,
    @Default('') String searchQuery,
    @Default(null) SubscriptionStatus? selectedStatus,
  }) = _SubscriptionListState;

  List<SubscriptionEntity> get filteredSubscriptions {
    return subscriptions.where((s) {
      final matchesSearch =
          s.name.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesStatus =
          selectedStatus == null || s.status == selectedStatus;
      return matchesSearch && matchesStatus;
    }).toList();
  }

  double get totalMonthlyCost {
    return subscriptions
        .where((s) => s.status == SubscriptionStatus.active)
        .fold(0.0, (sum, s) {
          double amount = s.amount;
          switch (s.billingCycle) {
            case BillingCycle.weekly:
              return sum + (amount * 4);
            case BillingCycle.monthly:
              return sum + amount;
            case BillingCycle.quarterly:
              return sum + (amount / 3);
            case BillingCycle.halfYearly:
              return sum + (amount / 6);
            case BillingCycle.yearly:
              return sum + (amount / 12);
            case BillingCycle.custom:
              return sum + (amount / (s.customCycleDays ?? 30) * 30);
          }
        });
  }
}
