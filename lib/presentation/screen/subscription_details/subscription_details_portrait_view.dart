import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/domain/enum/currency.dart';
import 'package:flutter_clean_architecture/presentation/route/app_router.gr.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_constant.dart';
import '../../../l10n/l10n.dart';
import '../../theme/base/theme_extension.dart';
import '../../theme/text/app_text.dart';
import '../home/cubits/subscription_cubit.dart';
import 'cubits/subscription_details_cubit.dart';

class SubscriptionDetailsPortraitView extends StatelessWidget {
  const SubscriptionDetailsPortraitView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SubscriptionDetailsCubit, SubscriptionDetailsState>(
      listener: (context, state) {
        if (state.status.isSuccess && state.subscription == null) {
          context.read<SubscriptionCubit>().loadSubscriptions();
          context.maybePop();
        }
      },
      builder: (context, state) {
        if (state.status.isLoading && state.subscription == null) {
          return Scaffold(
            backgroundColor: context.colors.background,
            body: Center(
              child: CircularProgressIndicator(color: context.colors.primary),
            ),
          );
        }

        final s = state.subscription;
        if (s == null) {
          return Scaffold(
            backgroundColor: context.colors.background,
            appBar: AppBar(elevation: 0, backgroundColor: Colors.transparent),
            body: Center(child: AppText.bodyMedium(context.l10n.errorNotFound)),
          );
        }

        return Scaffold(
          backgroundColor: context.colors.background,
          appBar: AppBar(
            title: AppText.titleLargeBold(
              context.l10n.subscriptionDetails,
              color: context.colors.onSurface,
            ),
            actions: [
              IconButton(
                onPressed: () async {
                  await context.pushRoute(
                    AddSubscriptionRoute(subscription: s),
                  );
                  if (context.mounted) {
                    context.read<SubscriptionDetailsCubit>().load(s.id);
                  }
                },
                icon: Icon(
                  Icons.edit_outlined,
                  color: context.colors.onSurface,
                ),
              ),
              Gap(AppConstant.horizontalGap8),
            ],
            elevation: 0,
            backgroundColor: Colors.transparent,
          ),
          body: ListView(
            padding: EdgeInsets.all(AppConstant.horizontalGap16),
            children: [
              // Header Card
              Container(
                padding: EdgeInsets.all(AppConstant.horizontalGap24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(s.colorValue).withValues(alpha: 0.8),
                      Color(s.colorValue),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(
                    AppConstant.borderRadius24,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Color(s.colorValue).withValues(alpha: 0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.4),
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: AppText.headlineLargeBold(
                          s.name.isNotEmpty ? s.name[0] : '?',
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Gap(AppConstant.verticalGap16),
                    AppText.headlineMediumBold(s.name, color: Colors.white),
                    AppText.titleMedium(
                      s.category.label,
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                    Gap(AppConstant.verticalGap24),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppConstant.horizontalGap16,
                        vertical: AppConstant.verticalGap8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(
                          AppConstant.borderRadius100,
                        ),
                      ),
                      child: AppText.headlineSmallBold(
                        "${s.currency.currencySymbol}${s.amount.toStringAsFixed(2)}",
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              Gap(AppConstant.verticalGap24),

              // Subscription Info Section
              _buildSectionTitle(context, context.l10n.details),
              Gap(AppConstant.verticalGap8),
              _buildDetailCard(context, [
                _buildInfoRow(
                  context,
                  context.l10n.billingCycle,
                  s.billingCycle.label,
                  icon: Icons.refresh_rounded,
                ),
                _buildInfoRow(
                  context,
                  context.l10n.paymentMethod,
                  s.paymentMethod.label,
                  icon: Icons.account_balance_wallet_outlined,
                ),
                _buildInfoRow(
                  context,
                  context.l10n.startDate,
                  DateFormat.yMMMd().format(s.startDate),
                  icon: Icons.calendar_today_rounded,
                ),
                _buildInfoRow(
                  context,
                  context.l10n.nextRenewal,
                  DateFormat.yMMMd().format(s.nextRenewalDate),
                  icon: Icons.event_repeat_rounded,
                ),
                _buildInfoRow(
                  context,
                  context.l10n.reminder,
                  s.reminderDays.isEmpty
                      ? 'No reminder'
                      : '${s.reminderDays.join(", ")} days before',
                  icon: Icons.notifications_active_outlined,
                ),
                _buildInfoRow(
                  context,
                  context.l10n.status,
                  s.status.label,
                  icon: Icons.info_outline_rounded,
                  isLast: true,
                ),
              ]),

              if (s.notes != null && s.notes!.isNotEmpty) ...[
                Gap(AppConstant.verticalGap24),
                _buildSectionTitle(context, context.l10n.notes),
                Gap(AppConstant.verticalGap8),
                Container(
                  padding: EdgeInsets.all(AppConstant.horizontalGap16),
                  decoration: BoxDecoration(
                    color: context.colors.surface,
                    borderRadius: BorderRadius.circular(
                      AppConstant.borderRadius16,
                    ),
                    border: Border.all(color: context.colors.border),
                  ),
                  child: AppText.bodyMedium(
                    s.notes!,
                    color: context.colors.onSurface,
                  ),
                ),
              ],

              Gap(AppConstant.verticalGap16),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: EdgeInsets.only(left: AppConstant.horizontalGap4),
      child: AppText.titleMediumBold(title, color: context.colors.onSurface),
    );
  }

  Widget _buildDetailCard(BuildContext context, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(AppConstant.borderRadius20),
        border: Border.all(color: context.colors.border.withValues(alpha: 0.5)),
        boxShadow: [
          BoxShadow(
            color: context.colors.shadow.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    String label,
    String value, {
    required IconData icon,
    bool isLast = false,
  }) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppConstant.horizontalGap16,
            vertical: AppConstant.verticalGap16,
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(AppConstant.horizontalGap8),
                decoration: BoxDecoration(
                  color: context.colors.onSurface.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(
                    AppConstant.borderRadius8,
                  ),
                ),
                child: Icon(
                  icon,
                  size: AppConstant.iconSize20,
                  color: context.colors.primary,
                ),
              ),
              Gap(AppConstant.horizontalGap12),
              AppText.bodyMedium(
                label,
                color: context.colors.onSurface.withValues(alpha: 0.6),
              ),
              const Spacer(),
              AppText.bodyMediumBold(value, color: context.colors.onSurface),
            ],
          ),
        ),
        if (!isLast)
          Divider(
            height: 1,
            color: context.colors.border.withValues(alpha: 0.5),
            indent: 56,
            endIndent: 16,
          ),
      ],
    );
  }
}
