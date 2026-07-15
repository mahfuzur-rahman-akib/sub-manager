import '../../domain/entity/base/base_entity.dart';
import '../models/local/subscription/subscription_model.dart';
import '../models/local/subscription/payment_history_model.dart';
import '../models/local/subscription/app_settings_model.dart';

extension SubscriptionModelX on SubscriptionModel {
  SubscriptionEntity toEntity() {
    return SubscriptionEntity(
      id: id,
      name: name,
      icon: icon,
      category: category,
      amount: amount,
      currency: currency,
      billingCycle: billingCycle,
      customCycleDays: customCycleDays,
      startDate: startDate,
      nextRenewalDate: nextRenewalDate,
      reminderDays: reminderDays,
      paymentMethod: paymentMethod,
      colorValue: colorValue,
      notes: notes,
      status: status,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

extension PaymentHistoryModelX on PaymentHistoryModel {
  PaymentHistoryEntity toEntity() {
    return PaymentHistoryEntity(
      id: id,
      subscriptionId: subscriptionId,
      paymentDate: paymentDate,
      amount: amount,
      currency: currency,
      status: status,
      note: note,
      createdAt: createdAt,
    );
  }
}

extension AppSettingsModelX on AppSettingsModel {
  AppSettingsEntity toEntity() {
    return AppSettingsEntity(
      isOnboardingCompleted: isOnboardingCompleted,
      themeMode: themeMode,
      defaultCurrency: defaultCurrency,
      defaultReminderDays: defaultReminderDays,
      notificationsEnabled: notificationsEnabled,
    );
  }
}
