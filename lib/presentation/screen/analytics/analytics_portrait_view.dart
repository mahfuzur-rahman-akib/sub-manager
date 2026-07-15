import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../core/constants/app_constant.dart';
import '../../../domain/entity/base/base_entity.dart';
import '../../../domain/enum/subscription_category.dart';
import '../../../domain/enum/currency.dart';
import '../../../l10n/l10n.dart';
import '../../theme/base/theme_extension.dart';
import '../../theme/text/app_text.dart';
import '../../utils/category_utils.dart';
import '../../widgets/widgets.dart';
import '../home/cubits/subscription_cubit.dart';

class AnalyticsPortraitView extends StatelessWidget {
  const AnalyticsPortraitView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: AppBar(
        title: AppText.titleLargeBold(
          context.l10n.analytics,
          color: context.colors.onSurface,
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: BlocBuilder<SubscriptionCubit, SubscriptionState>(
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

          final subscriptions = state.subscriptions;
          if (subscriptions.isEmpty) {
            return AppEmptyState(
              title: context.l10n.noAnalyticsData,
              description: context.l10n.noAnalyticsDescription,
              icon: Icons.pie_chart_outline,
            );
          }

          final categoryData = _processData(state);
          final totalAmount = categoryData.fold(
            0.0,
            (sum, item) => sum + item.amount,
          );
          final symbol = state.baseCurrency.currencySymbol;

          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              AppConstant.horizontalGap16,
              AppConstant.verticalGap8,
              AppConstant.horizontalGap16,
              AppConstant.verticalGap120,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildOverviewCards(context, totalAmount, categoryData, state),
                Gap(AppConstant.verticalGap24),
                Container(
                  padding: EdgeInsets.all(AppConstant.horizontalGap20),
                  decoration: BoxDecoration(
                    color: context.colors.surface,
                    borderRadius: BorderRadius.circular(
                      AppConstant.borderRadius24,
                    ),
                    border: Border.all(color: context.colors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText.titleMediumBold(
                        context.l10n.spendingDistribution,
                        color: context.colors.onSurface,
                      ),
                      Gap(AppConstant.verticalGap8),
                      AppText.labelSmall(
                        context.l10n.categoryBreakdown,
                        color: context.colors.onSurface.withValues(alpha: 0.5),
                      ),
                      Gap(AppConstant.verticalGap16),
                      SizedBox(
                        height: 240,
                        child: SfCircularChart(
                          margin: EdgeInsets.zero,
                          series: <CircularSeries>[
                            DoughnutSeries<_ChartData, String>(
                              dataSource: categoryData,
                              xValueMapper: (_ChartData data, _) =>
                                  data.category.label,
                              yValueMapper: (_ChartData data, _) => data.amount,
                              pointColorMapper: (_ChartData data, _) =>
                                  data.color,
                              innerRadius: '75%',
                              radius: '100%',
                              explode: true,
                              explodeOffset: '10%',
                              dataLabelSettings: const DataLabelSettings(
                                isVisible: false,
                              ),
                            ),
                          ],
                          annotations: <CircularChartAnnotation>[
                            CircularChartAnnotation(
                              widget: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  AppText.labelSmall(
                                    context.l10n.totalPerMonth,
                                    color: context.colors.onSurface.withValues(
                                      alpha: 0.5,
                                    ),
                                  ),
                                  AppText.titleLargeBold(
                                    '$symbol${totalAmount.toStringAsFixed(2)}',
                                    color: context.colors.onSurface,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Gap(AppConstant.verticalGap24),
                AppText.titleMediumBold(
                  context.l10n.categoryBreakdown,
                  color: context.colors.onSurface,
                ),
                Gap(AppConstant.verticalGap12),
                _buildLegend(context, categoryData, totalAmount, symbol),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildOverviewCards(
    BuildContext context,
    double total,
    List<_ChartData> data,
    SubscriptionState state,
  ) {
    final topCategory = data.isNotEmpty
        ? data.reduce((a, b) => a.amount > b.amount ? a : b)
        : null;
    final symbol = state.baseCurrency.currencySymbol;

    return Row(
      children: [
        Expanded(
          child: _OverviewCard(
            label: context.l10n.totalMonthly,
            value: '$symbol${total.toStringAsFixed(2)}',
            icon: Icons.account_balance_wallet_outlined,
            color: context.colors.primary,
          ),
        ),
        Gap(AppConstant.horizontalGap12),
        Expanded(
          child: _OverviewCard(
            label: 'Top Category',
            value: topCategory?.category.label ?? 'N/A',
            icon: Icons.trending_up_rounded,
            color: topCategory?.color ?? context.colors.secondary,
          ),
        ),
      ],
    );
  }

  List<_ChartData> _processData(SubscriptionState state) {
    final Map<SubscriptionCategory, double> categoryTotals = {};

    for (final sub in state.subscriptions) {
      final category = sub.category;
      final amount = state.convertAmount(sub.amount, sub.currency);
      categoryTotals[category] = (categoryTotals[category] ?? 0) + amount;
    }

    final sortedList = categoryTotals.entries.map((entry) {
      return _ChartData(
        entry.key,
        entry.value,
        CategoryUtils.getCategoryColor(entry.key),
      );
    }).toList();

    sortedList.sort((a, b) => b.amount.compareTo(a.amount));
    return sortedList;
  }

  Widget _buildLegend(
    BuildContext context,
    List<_ChartData> data,
    double total,
    String symbol,
  ) {
    return Column(
      children: data.map((item) {
        final percentage = (item.amount / total * 100).toStringAsFixed(1);

        return Container(
          margin: EdgeInsets.only(bottom: AppConstant.verticalGap12),
          padding: EdgeInsets.all(AppConstant.horizontalGap16),
          decoration: BoxDecoration(
            color: context.colors.surface,
            borderRadius: BorderRadius.circular(AppConstant.borderRadius16),
            border: Border.all(color: context.colors.border),
          ),
          child: Row(
            children: [
              Container(
                width: AppConstant.borderRadius40,
                height: AppConstant.borderRadius40,
                decoration: BoxDecoration(
                  color: item.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(
                    AppConstant.borderRadius12,
                  ),
                ),
                child: Icon(
                  CategoryUtils.getCategoryIcon(item.category),
                  color: item.color,
                  size: AppConstant.iconSize20,
                ),
              ),
              Gap(AppConstant.horizontalGap16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText.bodyMediumBold(
                      item.category.label,
                      color: context.colors.onSurface,
                    ),
                    AppText.labelSmall(
                      '$percentage% of total',
                      color: context.colors.onSurface.withValues(alpha: 0.5),
                    ),
                  ],
                ),
              ),
              AppText.bodyLargeBold(
                '$symbol${item.amount.toStringAsFixed(2)}',
                color: context.colors.onSurface,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _OverviewCard extends StatelessWidget {
  const _OverviewCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppConstant.horizontalGap16),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(AppConstant.borderRadius20),
        border: Border.all(color: context.colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          Gap(AppConstant.verticalGap12),
          AppText.labelSmall(
            label,
            color: context.colors.onSurface.withValues(alpha: 0.5),
          ),
          Gap(AppConstant.verticalGap4),
          AppText.bodyLargeBold(
            value,
            color: context.colors.onSurface,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _ChartData {
  _ChartData(this.category, this.amount, this.color);

  final SubscriptionCategory category;
  final double amount;
  final Color color;
}
