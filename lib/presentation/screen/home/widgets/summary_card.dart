import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/domain/enum/currency.dart';
import 'package:gap/gap.dart';

import '../../../../core/constants/app_constant.dart';
import '../../../../l10n/l10n.dart';
import '../../../theme/base/theme_extension.dart';
import '../../../theme/text/app_text.dart';

class SummaryCard extends StatelessWidget {
  const SummaryCard({
    super.key,
    required this.monthlyCost,
    required this.yearlyCost,
    required this.count,
    required this.addedThisMonth,
    this.currencyCode = 'USD',
  });

  final double monthlyCost;
  final double yearlyCost;
  final int count;
  final double addedThisMonth;
  final String currencyCode;

  @override
  Widget build(BuildContext context) {
    final symbol = currencyCode.currencySymbol;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppConstant.horizontalGap24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            context.colors.primary,
            context.colors.primary.withValues(alpha: 0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppConstant.borderRadius24),
        boxShadow: [
          BoxShadow(
            color: context.colors.primary.withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.bodyMedium(
                context.l10n.totalSpending,
                color: context.colors.onPrimary.withValues(alpha: 0.8),
              ),
              Gap(AppConstant.verticalGap8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  AppText.headlineLargeBold(
                    "$symbol${monthlyCost.toStringAsFixed(2)}",
                    color: context.colors.onPrimary,
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: AppConstant.verticalGap8),
                    child: AppText.bodyMedium(
                      context.l10n.perMonth,
                      color: context.colors.onPrimary.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
              Gap(AppConstant.verticalGap24),
              AppText.bodySmall(
                context.l10n.yearlyEstimate,
                color: context.colors.onPrimary.withValues(alpha: 0.8),
              ),
              Gap(AppConstant.verticalGap4),
              AppText.titleLargeBold(
                "$symbol${yearlyCost.toStringAsFixed(2)}",
                color: context.colors.onPrimary,
              ),
            ],
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppConstant.horizontalGap12,
                vertical: AppConstant.verticalGap8,
              ),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(
                  AppConstant.borderRadius100,
                ),
              ),
              child: AppText.labelMediumBold(
                context.l10n.thisMonthBadge(
                  "$symbol${addedThisMonth.toStringAsFixed(2)}",
                ),
                color: context.colors.onPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
