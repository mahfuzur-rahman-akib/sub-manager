import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/core/constants/app_constant.dart';
import 'package:flutter_clean_architecture/domain/entity/base/base_entity.dart';
import 'package:flutter_clean_architecture/l10n/l10n.dart';
import 'package:flutter_clean_architecture/domain/enum/currency.dart';
import 'package:flutter_clean_architecture/presentation/route/app_router.gr.dart'
    show SubscriptionDetailsRoute, AddSubscriptionRoute;
import 'package:flutter_clean_architecture/presentation/screen/subscription_list/cubits/subscription_list_cubit.dart';
import 'package:flutter_clean_architecture/presentation/theme/base/theme_extension.dart';
import 'package:flutter_clean_architecture/presentation/theme/text/app_text.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';

class SubscriptionListItem extends StatelessWidget {
  const SubscriptionListItem({super.key, required this.subscription});

  final SubscriptionEntity subscription;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: AppConstant.verticalGap12),
      child: Slidable(
        key: ValueKey(subscription.id),
        endActionPane: ActionPane(
          motion: const ScrollMotion(),
          extentRatio: 0.5,
          children: [
            SlidableAction(
              onPressed: (actionContext) async {
                await context.pushRoute(
                  AddSubscriptionRoute(subscription: subscription),
                );
                if (context.mounted) {
                  context.read<SubscriptionListCubit>().load();
                }
              },
              backgroundColor: context.colors.info,
              foregroundColor: context.colors.onPrimary,
              icon: Icons.edit_outlined,
              label: context.l10n.editSubscription,
              borderRadius: BorderRadius.horizontal(
                left: Radius.circular(AppConstant.borderRadius16),
              ),
            ),
            SlidableAction(
              onPressed: (actionContext) async {
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (dialogContext) => AlertDialog(
                    title: AppText.titleMediumBold(
                      context.l10n.deleteSubscription,
                    ),
                    content: AppText.bodyMedium(context.l10n.confirmDelete),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(dialogContext, false),
                        child: AppText.bodyMedium(context.l10n.cancel),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(dialogContext, true),
                        child: AppText.bodyMedium(
                          context.l10n.delete,
                          color: context.colors.error,
                        ),
                      ),
                    ],
                  ),
                );

                if (confirmed == true) {
                  if (context.mounted) {
                    context.read<SubscriptionListCubit>().deleteSubscription(
                      subscription.id,
                    );
                  }
                }
              },
              backgroundColor: context.colors.error,
              foregroundColor: context.colors.onPrimary,
              icon: Icons.delete_outline,
              label: context.l10n.delete,
              borderRadius: BorderRadius.horizontal(
                right: Radius.circular(AppConstant.borderRadius16),
              ),
            ),
          ],
        ),
        child: Container(
          decoration: BoxDecoration(
            color: context.colors.surface,
            borderRadius: BorderRadius.circular(AppConstant.borderRadius16),
            border: Border.all(color: context.colors.border),
          ),
          child: ListTile(
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppConstant.horizontalGap12,
              vertical: AppConstant.verticalGap4,
            ),
            leading: Container(
              width: AppConstant.borderRadius40,
              height: AppConstant.borderRadius40,
              decoration: BoxDecoration(
                color: Color(subscription.colorValue).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppConstant.borderRadius12),
              ),
              child: Center(
                child: AppText.titleLargeBold(
                  subscription.name.isNotEmpty ? subscription.name[0] : '?',
                  color: Color(subscription.colorValue),
                ),
              ),
            ),
            title: Row(
              children: [
                AppText.bodyLargeBold(
                  subscription.name,
                  color: context.colors.onSurface,
                ),
                if (DateTime.now()
                        .difference(subscription.nextRenewalDate)
                        .inDays
                        .abs() <=
                    3) ...[
                  Gap(AppConstant.horizontalGap8),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppConstant.horizontalGap8,
                      vertical: AppConstant.verticalGap4,
                    ),
                    decoration: BoxDecoration(
                      color: context.colors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(
                        AppConstant.borderRadius4,
                      ),
                    ),
                    child: AppText.labelSmall(
                      context.l10n.soon,
                      color: context.colors.primary,
                    ),
                  ),
                ],
              ],
            ),
            subtitle: AppText.bodySmall(
              subscription.category.label,
              color: context.colors.onSurface.withValues(alpha: 0.6),
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                AppText.bodyMediumBold(
                  '${subscription.currency.currencySymbol}${subscription.amount.toStringAsFixed(2)}${context.l10n.perMonth}',
                  color: context.colors.onSurface,
                ),
                AppText.labelSmall(
                  '${context.l10n.renewal} ${DateFormat('MMM dd').format(subscription.nextRenewalDate)}',
                  color: context.colors.onSurface.withValues(alpha: 0.5),
                ),
              ],
            ),
            onTap: () => context.pushRoute(
              SubscriptionDetailsRoute(id: subscription.id),
            ),
          ),
        ),
      ),
    );
  }
}
