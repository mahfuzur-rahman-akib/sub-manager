part of 'subscription_cubit.dart';

@freezed
sealed class SubscriptionState with _$SubscriptionState {
  const SubscriptionState._();

  const factory SubscriptionState({
    @Default(BaseStatus.initial()) BaseStatus status,
    @Default([]) List<SubscriptionEntity> subscriptions,
    @Default('') String searchQuery,
    @Default(null) SubscriptionStatus? selectedStatus,
    @Default('USD') String baseCurrency,
    @Default({}) Map<String, double> exchangeRates,
  }) = _SubscriptionState;

  double convertAmount(double amount, String fromCurrency) {
    if (fromCurrency.toUpperCase() == baseCurrency.toUpperCase()) return amount;

    // The rates we fetch are relative to baseCurrency.
    // 1 baseCurrency = X fromCurrency.
    // To get baseCurrency amount: fromCurrencyAmount / rate.
    final rate = exchangeRates[fromCurrency.toUpperCase()];
    if (rate == null || rate == 0) return amount;

    return amount / rate;
  }

  String getAmountWithSymbol(double amount, String currency) {
    double converted = convertAmount(amount, currency);
    return "${baseCurrency.currencySymbol}${converted.toStringAsFixed(2)}";
  }

  List<SubscriptionEntity> get filteredSubscriptions {
    return subscriptions.where((s) {
      final matchesSearch = s.name.toLowerCase().contains(
        searchQuery.toLowerCase(),
      );
      final matchesStatus =
          selectedStatus == null || s.status == selectedStatus;
      return matchesSearch && matchesStatus;
    }).toList();
  }

  double get totalMonthlyCost {
    return subscriptions
        .where((s) => s.status == SubscriptionStatus.active)
        .fold(0.0, (sum, s) {
          double amount = convertAmount(s.amount, s.currency);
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

  double get totalYearlyCost => totalMonthlyCost * 12;

  int get activeCount =>
      subscriptions.where((s) => s.status == SubscriptionStatus.active).length;

  int get dueSoonCount {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final threeDaysFromNow = today.add(const Duration(days: 3));
    return subscriptions
        .where(
          (s) =>
              s.status == SubscriptionStatus.active &&
              (s.nextRenewalDate.isAfter(today) ||
                  s.nextRenewalDate.isAtSameMomentAs(today)) &&
              s.nextRenewalDate.isBefore(threeDaysFromNow),
        )
        .length;
  }

  int get pausedCount =>
      subscriptions.where((s) => s.status == SubscriptionStatus.paused).length;

  double get thisMonthAddedCost {
    final now = DateTime.now();
    return subscriptions
        .where(
          (s) => s.createdAt.year == now.year && s.createdAt.month == now.month,
        )
        .fold(0.0, (sum, s) => sum + convertAmount(s.amount, s.currency));
  }

  List<SubscriptionEntity> get upcomingSubscriptions {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final list = subscriptions
        .where(
          (s) =>
              s.status == SubscriptionStatus.active &&
              (s.nextRenewalDate.isAfter(today) ||
                  s.nextRenewalDate.isAtSameMomentAs(today)),
        )
        .toList();
    list.sort((a, b) => a.nextRenewalDate.compareTo(b.nextRenewalDate));
    return list;
  }
}
