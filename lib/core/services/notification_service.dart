import 'package:flutter_clean_architecture/domain/enum/subscription_status.dart';
import 'package:injectable/injectable.dart';
import 'package:notification_manager/notification_manager.dart';

import '../../domain/entity/base/base_entity.dart';

@singleton
class AppNotificationService {
  final NotificationService _service = NotificationService.instance;

  Future<void> init() async {
    await _service.init(defaultIcon: 'app_icon');
    await _service.requestPermissions();
  }

  Future<void> scheduleSubscriptionReminders(
    List<SubscriptionEntity> subscriptions,
  ) async {
    await _service.cancelAll();

    for (final sub in subscriptions) {
      if (sub.status != SubscriptionStatus.active) continue;

      // Schedule 2 days before
      final twoDaysBefore = sub.nextRenewalDate.subtract(
        const Duration(days: 2),
      );
      await _service.scheduleNotification(
        id: sub.id * 10 + 2,
        title: 'Subscription Reminder',
        body: '${sub.name} renewal in 2 days',
        scheduledDate: DateTime(
          twoDaysBefore.year,
          twoDaysBefore.month,
          twoDaysBefore.day,
          9,
          0,
        ),
      );

      // Schedule 1 day before
      final oneDayBefore = sub.nextRenewalDate.subtract(
        const Duration(days: 1),
      );
      await _service.scheduleNotification(
        id: sub.id * 10 + 1,
        title: 'Subscription Reminder',
        body: '${sub.name} renewal tomorrow',
        scheduledDate: DateTime(
          oneDayBefore.year,
          oneDayBefore.month,
          oneDayBefore.day,
          9,
          0,
        ),
      );
    }
  }

  Future<void> cancelAll() async {
    await _service.cancelAll();
  }
}
