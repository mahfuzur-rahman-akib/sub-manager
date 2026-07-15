import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/domain/enum/currency.dart';
import 'package:flutter_clean_architecture/l10n/l10n.dart';
import 'package:gap/gap.dart';

import '../../../../core/constants/app_constant.dart';
import '../../../../domain/entity/base/base_entity.dart';
import '../../../route/app_router.gr.dart';
import '../../../theme/base/theme_extension.dart';
import '../../../theme/text/app_text.dart';

class SubscriptionTile extends StatelessWidget {
  const SubscriptionTile({required this.subscription, super.key});

  final SubscriptionEntity subscription;

  @override
  Widget build(BuildContext context) {
    final subscriptionColor = Color(subscription.colorValue);

    return Container(
      margin: EdgeInsets.only(bottom: AppConstant.verticalGap12),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(AppConstant.borderRadius16),
        border: Border.all(color: context.colors.border),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(AppConstant.borderRadius16),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppConstant.borderRadius16),
          onTap: () {
            context.pushRoute(SubscriptionDetailsRoute(id: subscription.id));
          },
          child: Padding(
            padding: EdgeInsets.all(AppConstant.horizontalGap12),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: subscriptionColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(
                      AppConstant.borderRadius12,
                    ),
                  ),
                  child: Center(
                    child: AppText.bodyLargeBold(
                      subscription.name.isNotEmpty
                          ? subscription.name[0].toUpperCase()
                          : '?',
                      color: subscriptionColor,
                    ),
                  ),
                ),
                Gap(AppConstant.horizontalGap12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText.bodyLargeBold(
                        subscription.name,
                        color: context.colors.onSurface,
                      ),
                      Gap(AppConstant.verticalGap4),
                      AppText.bodySmall(
                        subscription.category.label,
                        color: context.colors.onSurface.withValues(alpha: 0.6),
                      ),
                    ],
                  ),
                ),
                Gap(AppConstant.horizontalGap8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    AppText.bodyMediumBold(
                      '${subscription.currency.currencySymbol}${subscription.amount.toStringAsFixed(2)}${context.l10n.perMonth}',
                      color: context.colors.onSurface,
                    ),
                    Gap(AppConstant.verticalGap4),
                    AppText.labelSmall(
                      _getDueText(context, subscription.nextRenewalDate),
                      color: context.colors.onSurface.withValues(alpha: 0.6),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _getDueText(BuildContext context, DateTime nextRenewal) {
    final now = DateTime.now();
    final difference = nextRenewal.difference(now).inDays;

    if (difference <= 0) return context.l10n.today;
    return context.l10n.dueInDays(difference);
  }
}
