import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/core/constants/app_constant.dart';
import 'package:flutter_clean_architecture/l10n/l10n.dart';
import 'package:flutter_clean_architecture/presentation/route/app_router.gr.dart';
import 'package:flutter_clean_architecture/presentation/screen/home/widgets/empty_state.dart';
import 'package:flutter_clean_architecture/presentation/screen/home/widgets/section_header.dart';
import 'package:flutter_clean_architecture/presentation/screen/home/widgets/status_item.dart';
import 'package:flutter_clean_architecture/presentation/screen/home/widgets/subscription_title.dart';
import 'package:gap/gap.dart';

import '../../theme/base/theme_extension.dart';
import '../../theme/text/app_text.dart';
import '../settings/cubits/settings_cubit.dart';
import 'cubits/subscription_cubit.dart';
import 'widgets/summary_card.dart';
import '../../widgets/buttons/_primary_button.dart';

class HomePortraitView extends StatefulWidget {
  const HomePortraitView({super.key});

  @override
  State<HomePortraitView> createState() => _HomePortraitViewState();
}

class _HomePortraitViewState extends State<HomePortraitView> {
  @override
  void initState() {
    super.initState();
    context.read<SubscriptionCubit>().loadSubscriptions();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: AppText.headlineLarge(
          context.l10n.appName,
          color: context.colors.primary,
        ),
        actions: [
          BlocBuilder<SettingsCubit, SettingsState>(
            builder: (context, state) {
              final enabled = state.settings?.notificationsEnabled ?? true;
              return IconButton(
                onPressed: () => context.pushRoute(const NotificationRoute()),
                icon: CircleAvatar(
                  radius: AppConstant.borderRadius16,
                  backgroundColor: context.colors.surface,
                  child: Icon(
                    enabled ? Icons.notifications_active_outlined : Icons.notifications_off_outlined,
                    size: AppConstant.iconSize18,
                    color: enabled ? context.colors.primary : context.colors.onSurface.withValues(alpha: 0.4),
                  ),
                ),
              );
            },
          ),
          IconButton(
            onPressed: () => context.pushRoute(const SettingsRoute()),
            icon: CircleAvatar(
              radius: AppConstant.borderRadius16,
              backgroundColor: context.colors.surface,
              child: Icon(
                Icons.settings,
                size: AppConstant.iconSize20,
                color: context.colors.onSurface,
              ),
            ),
          ),
          Gap(AppConstant.horizontalGap8),
        ],
      ),
      body: BlocBuilder<SubscriptionCubit, SubscriptionState>(
        builder: (context, state) {
          if (state.status.isLoading) {
            return Center(
              child: CircularProgressIndicator(color: context.colors.primary),
            );
          }

          if (state.status.isFailure) {
            return EmptyState(
              onAddSubscription: () =>
                  context.pushRoute(AddSubscriptionRoute()),
            );
          }

          if (state.subscriptions.isEmpty) {
            return EmptyState(
              onAddSubscription: () =>
                  context.pushRoute(AddSubscriptionRoute()),
            );
          }

          final subscriptions = state.upcomingSubscriptions;

          return RefreshIndicator(
            color: context.colors.primary,
            onRefresh: () =>
                context.read<SubscriptionCubit>().loadSubscriptions(),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(
                AppConstant.horizontalGap16,
                AppConstant.verticalGap8,
                AppConstant.horizontalGap16,
                AppConstant.verticalGap120,
              ),
              children: [
                SummaryCard(
                  monthlyCost: state.totalMonthlyCost,
                  yearlyCost: state.totalYearlyCost,
                  count: subscriptions.length,
                  addedThisMonth: state.thisMonthAddedCost,
                  currencyCode:
                      context
                          .watch<SettingsCubit>()
                          .state
                          .settings
                          ?.defaultCurrency ??
                      'USD',
                ),
                Gap(AppConstant.verticalGap24),
                Row(
                  children: [
                    Expanded(
                      child: StatusItem(
                        label: context.l10n.active,
                        value: state.activeCount.toString(),
                        icon: Icons.check_circle_outline,
                      ),
                    ),
                    Gap(AppConstant.horizontalGap12),
                    Expanded(
                      child: StatusItem(
                        label: context.l10n.dueSoon,
                        value: state.dueSoonCount.toString(),
                        icon: Icons.access_time,
                      ),
                    ),
                    Gap(AppConstant.horizontalGap12),
                    Expanded(
                      child: StatusItem(
                        label: context.l10n.paused,
                        value: state.pausedCount.toString(),
                        icon: Icons.pause_circle_outline,
                      ),
                    ),
                  ],
                ),
                Gap(AppConstant.verticalGap24),
                PrimaryButton(
                  onPressed: () => context.pushRoute(AddSubscriptionRoute()),
                  title: context.l10n.addSubscription,
                  backgroundColor: context.colors.primary.withValues(alpha: 0.1),
                  titleColor: context.colors.primary,
                  borderRadius: AppConstant.borderRadius16,
                  size: Size(double.infinity, AppConstant.buttonHeight56),
                ),
                Gap(AppConstant.verticalGap16 * 2),
                SectionHeader(
                  title: context.l10n.upcomingRenewals,
                  actionLabel: context.l10n.seeAll,
                  onActionTap: () =>
                      context.pushRoute(const SubscriptionListRoute()),
                ),
                Gap(AppConstant.verticalGap12),
                ...subscriptions
                    .take(5)
                    .map(
                      (subscription) =>
                          SubscriptionTile(subscription: subscription),
                    ),
              ],
            ),
          );
        },
      ),
    );
  }
}
