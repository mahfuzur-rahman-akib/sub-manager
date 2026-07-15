import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:flutter_clean_architecture/domain/enum/currency.dart';
import '../../../../core/constants/app_constant.dart';
import '../../../../l10n/l10n.dart';
import '../../../theme/base/theme_extension.dart';
import '../../../theme/text/app_text.dart';

class UpcomingSubscriptionCard extends StatelessWidget {
  const UpcomingSubscriptionCard({super.key, required this.subscription});
  final dynamic subscription;

  @override
  Widget build(BuildContext context) {
    final remainingDays = subscription.nextRenewalDate.difference(DateTime.now()).inDays;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstant.borderRadius16),
        side: BorderSide(color: context.colors.border),
      ),
      child: Padding(
        padding: EdgeInsets.all(AppConstant.horizontalGap16),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Color(subscription.colorValue).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppConstant.borderRadius12),
              ),
              child: Icon(
                Icons.notification_important_outlined,
                color: Color(subscription.colorValue),
              ),
            ),
            Gap(AppConstant.horizontalGap16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.bodyLargeBold(subscription.name, color: context.colors.onSurface),
                  AppText.bodySmall(
                    "${context.l10n.nextRenewal}: ${DateFormat.yMMMd().format(subscription.nextRenewalDate)}",
                    color: context.colors.onSurface.withValues(alpha: 0.6),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                AppText.bodyLargeBold(
                  "${(subscription.currency as String).currencySymbol}${subscription.amount.toStringAsFixed(2)}",
                  color: context.colors.primary,
                ),
                AppText.labelSmall(
                  "$remainingDays ${context.l10n.daysRemaining}",
                  color: remainingDays <= 3 ? context.colors.error : context.colors.primary,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
