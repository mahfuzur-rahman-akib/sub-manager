import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/enum/currency.dart';
import '../../../domain/enum/subscription_status.dart';
import '../../route/app_router.gr.dart';
import '../settings/cubits/settings_cubit.dart';
import 'widgets/subscription_list_item.dart';
import 'package:gap/gap.dart';

import '../../../core/constants/app_constant.dart';
import '../../../l10n/l10n.dart';
import '../../theme/base/theme_extension.dart';
import '../../theme/text/app_text.dart';
import '../../widgets/widgets.dart';
import 'cubits/subscription_list_cubit.dart';

class SubscriptionListPortraitView extends StatelessWidget {
  const SubscriptionListPortraitView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: AppBar(
        title: AppText.titleLargeBold(
          context.l10n.subscriptions,
          color: context.colors.onSurface,
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: AppConstant.horizontalGap16),
            child: TextButton.icon(
              onPressed: () async {
                await context.pushRoute(AddSubscriptionRoute());
                if (context.mounted) {
                  context.read<SubscriptionListCubit>().load();
                }
              },
              icon: Icon(
                Icons.add,
                size: AppConstant.iconSize18,
                color: context.colors.onPrimary,
              ),
              label: AppText.labelMediumBold(
                context.l10n.addSubscription,
                color: context.colors.onPrimary,
              ),
              style: TextButton.styleFrom(
                backgroundColor: context.colors.primary,
                padding: EdgeInsets.symmetric(
                  horizontal: AppConstant.horizontalGap12,
                  vertical: 0,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    AppConstant.borderRadius100,
                  ),
                ),
              ),
            ),
          ),
        ],
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: BlocBuilder<SubscriptionListCubit, SubscriptionListState>(
        builder: (context, state) {
          if (state.status.isFailure) {
            return AppEmptyState(
              title: context.l10n.errorUnexpected,
              description: context.l10n.errorUnknown,
              icon: Icons.error_outline_rounded,
            );
          }

          if (state.status.isLoading && state.subscriptions.isEmpty) {
            return Center(
              child: CircularProgressIndicator(color: context.colors.primary),
            );
          }

          return Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppConstant.horizontalGap16,
                ),
                child: TextField(
                  onChanged: (v) =>
                      context.read<SubscriptionListCubit>().onSearchChanged(v),
                  decoration: InputDecoration(
                    hintText: context.l10n.searchSubscriptions,
                    hintStyle: TextStyle(
                      color: context.colors.onSurface.withValues(alpha: 0.3),
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: context.colors.onSurface.withValues(alpha: 0.3),
                    ),
                    filled: true,
                    fillColor: context.colors.surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        AppConstant.borderRadius16,
                      ),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
              Gap(AppConstant.verticalGap16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(
                  horizontal: AppConstant.horizontalGap16,
                ),
                child: Row(
                  children: [
                    _FilterChip(
                      label: 'All',
                      isSelected: state.selectedStatus == null,
                      onTap: () => context
                          .read<SubscriptionListCubit>()
                          .onFilterChanged(null),
                    ),
                    Gap(AppConstant.horizontalGap8),
                    ...SubscriptionStatus.values.map((status) {
                      return Padding(
                        padding: EdgeInsets.only(
                          right: AppConstant.horizontalGap8,
                        ),
                        child: _FilterChip(
                          label: status.label,
                          isSelected: state.selectedStatus == status,
                          onTap: () => context
                              .read<SubscriptionListCubit>()
                              .onFilterChanged(status),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              Gap(AppConstant.verticalGap16),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () => context.read<SubscriptionListCubit>().load(),
                  child: state.filteredSubscriptions.isEmpty
                      ? ListView(
                          children: [
                            Gap(MediaQuery.of(context).size.height * 0.2),
                            AppEmptyState(
                              title: context.l10n.noSubscriptionsYet,
                              description: context.l10n.addFirstSubscription,
                              icon: Icons.list_alt_rounded,
                            ),
                          ],
                        )
                      : ListView.builder(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppConstant.horizontalGap16,
                            vertical: AppConstant.verticalGap8,
                          ),
                          itemCount: state.filteredSubscriptions.length,
                          itemBuilder: (context, index) {
                            final s = state.filteredSubscriptions[index];
                            return SubscriptionListItem(subscription: s);
                          },
                        ),
                ),
              ),
              SafeArea(
                top: false,
                child: Container(
                  padding: EdgeInsets.all(AppConstant.horizontalGap20),
                  decoration: BoxDecoration(
                    color: context.colors.surface,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(AppConstant.borderRadius20),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppText.bodyMedium(
                        context.l10n.totalPerMonth,
                        color: context.colors.onSurface.withValues(alpha: 0.5),
                      ),
                      AppText.titleLargeBold(
                        '${context.watch<SettingsCubit>().state.settings?.defaultCurrency.currencySymbol ?? '\$'}${state.totalMonthlyCost.toStringAsFixed(2)}',
                        color: context.colors.onSurface,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppConstant.horizontalGap16,
          vertical: AppConstant.verticalGap8,
        ),
        decoration: BoxDecoration(
          color: isSelected ? context.colors.primary : context.colors.surface,
          borderRadius: BorderRadius.circular(AppConstant.borderRadius100),
          border: isSelected ? null : Border.all(color: context.colors.border),
        ),
        child: AppText.labelMediumBold(
          label,
          color: isSelected
              ? context.colors.onPrimary
              : context.colors.onSurface.withValues(alpha: 0.6),
        ),
      ),
    );
  }
}
