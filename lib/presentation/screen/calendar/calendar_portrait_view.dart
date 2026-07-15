import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../core/constants/app_constant.dart';
import '../../../l10n/l10n.dart';
import '../../theme/base/theme_extension.dart';
import '../../theme/text/app_text.dart';
import '../../widgets/widgets.dart';
import '../home/cubits/subscription_cubit.dart';

class CalendarPortraitView extends StatefulWidget {
  const CalendarPortraitView({super.key});

  @override
  State<CalendarPortraitView> createState() => _CalendarPortraitViewState();
}

class _CalendarPortraitViewState extends State<CalendarPortraitView> {
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();

  DateTime _dateOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  bool _isSameDay(DateTime first, DateTime second) {
    return first.year == second.year &&
        first.month == second.month &&
        first.day == second.day;
  }

  List<dynamic> _getEventsForDay(DateTime day, List<dynamic> subscriptions) {
    return subscriptions
        .where((subscription) => _isSameDay(subscription.nextRenewalDate, day))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: AppBar(
        title: AppText.titleLargeBold(
          context.l10n.calendar,
          color: context.colors.onSurface,
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: BlocBuilder<SubscriptionCubit, SubscriptionState>(
        builder: (context, state) {
          if (state.status.isLoading && state.subscriptions.isEmpty) {
            return Center(
              child: CircularProgressIndicator(color: context.colors.primary),
            );
          }

          final subscriptions = state.subscriptions;

          if (subscriptions.isEmpty) {
            return AppEmptyState(
              title: context.l10n.noEventsScheduled,
              description: context.l10n.noEventsDescription,
              icon: Icons.calendar_today_rounded,
            );
          }

          final selectedSubscriptions = _getEventsForDay(
            _selectedDay,
            subscriptions,
          );

          return SafeArea(
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.all(AppConstant.horizontalGap16),
                  padding: EdgeInsets.all(AppConstant.horizontalGap8),
                  decoration: BoxDecoration(
                    color: context.colors.surface,
                    borderRadius: BorderRadius.circular(
                      AppConstant.borderRadius16,
                    ),
                    border: Border.all(color: context.colors.border),
                  ),
                  child: TableCalendar<dynamic>(
                    firstDay: DateTime.utc(2020, 1, 1),
                    lastDay: DateTime.utc(2100, 12, 31),
                    focusedDay: _focusedDay,
                    selectedDayPredicate: (day) =>
                        _isSameDay(_selectedDay, day),
                    eventLoader: (day) => _getEventsForDay(day, subscriptions),
                    calendarFormat: CalendarFormat.month,
                    startingDayOfWeek: StartingDayOfWeek.sunday,
                    headerStyle: HeaderStyle(
                      titleCentered: true,
                      formatButtonVisible: false,
                      titleTextStyle: TextStyle(
                        color: context.colors.onSurface,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                      leftChevronIcon: Icon(
                        Icons.chevron_left,
                        color: context.colors.onSurface,
                      ),
                      rightChevronIcon: Icon(
                        Icons.chevron_right,
                        color: context.colors.onSurface,
                      ),
                    ),
                    daysOfWeekStyle: DaysOfWeekStyle(
                      weekdayStyle: TextStyle(
                        color: context.colors.onSurface.withValues(alpha: 0.65),
                      ),
                      weekendStyle: TextStyle(color: context.colors.error),
                    ),
                    calendarStyle: CalendarStyle(
                      outsideDaysVisible: false,
                      defaultTextStyle: TextStyle(
                        color: context.colors.onSurface,
                      ),
                      weekendTextStyle: TextStyle(color: context.colors.error),
                      todayDecoration: BoxDecoration(
                        color: context.colors.primary.withValues(alpha: 0.18),
                        shape: BoxShape.circle,
                      ),
                      todayTextStyle: TextStyle(
                        color: context.colors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                      selectedDecoration: BoxDecoration(
                        color: context.colors.primary,
                        shape: BoxShape.circle,
                      ),
                      selectedTextStyle: TextStyle(
                        color: context.colors.onPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                      markerDecoration: BoxDecoration(
                        color: context.colors.primary,
                        shape: BoxShape.circle,
                      ),
                      markersMaxCount: 3,
                    ),
                    calendarBuilders: CalendarBuilders<dynamic>(
                      markerBuilder: (context, day, events) {
                        if (events.isEmpty) return null;

                        return Positioned(
                          bottom: 4,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: events.take(3).map((subscription) {
                              return Container(
                                width: AppConstant.borderRadius4,
                                height: AppConstant.borderRadius4,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 1.5,
                                ),
                                decoration: BoxDecoration(
                                  color: Color(subscription.colorValue),
                                  shape: BoxShape.circle,
                                ),
                              );
                            }).toList(),
                          ),
                        );
                      },
                    ),
                    onDaySelected: (selectedDay, focusedDay) {
                      setState(() {
                        _selectedDay = _dateOnly(selectedDay);
                        _focusedDay = _dateOnly(focusedDay);
                      });
                    },
                    onPageChanged: (focusedDay) {
                      _focusedDay = _dateOnly(focusedDay);
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppConstant.horizontalGap16,
                  ),
                  child: Row(
                    children: [
                      AppText.titleMediumBold(
                        DateFormat.yMMMMd().format(_selectedDay),
                        color: context.colors.onSurface,
                      ),
                      const Spacer(),
                      AppText.bodySmall(
                        '${selectedSubscriptions.length} payment${selectedSubscriptions.length == 1 ? '' : 's'}',
                        color: context.colors.onSurface.withValues(alpha: 0.6),
                      ),
                    ],
                  ),
                ),
                Gap(AppConstant.verticalGap12),
                Expanded(
                  child: selectedSubscriptions.isEmpty
                      ? Center(
                          child: AppText.bodyMedium(
                            'No renewal payments on this date',
                            color: context.colors.onSurface.withValues(
                              alpha: 0.6,
                            ),
                          ),
                        )
                      : ListView.separated(
                          padding: EdgeInsets.fromLTRB(
                            AppConstant.horizontalGap16,
                            0,
                            AppConstant.horizontalGap16,
                            AppConstant.verticalGap16 * 2,
                          ),
                          itemCount: selectedSubscriptions.length,
                          separatorBuilder: (_, _) =>
                              Gap(AppConstant.verticalGap8),
                          itemBuilder: (context, index) {
                            final subscription = selectedSubscriptions[index];

                            return Card(
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppConstant.borderRadius16,
                                ),
                                side: BorderSide(color: context.colors.border),
                              ),
                              child: ListTile(
                                contentPadding: EdgeInsets.all(
                                  AppConstant.horizontalGap12,
                                ),
                                leading: Container(
                                  width: AppConstant.borderRadius40,
                                  height: AppConstant.borderRadius40,
                                  decoration: BoxDecoration(
                                    color: Color(
                                      subscription.colorValue,
                                    ).withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(
                                      AppConstant.borderRadius12,
                                    ),
                                  ),
                                  child: Center(
                                    child: AppText.bodyLargeBold(
                                      subscription.name.isNotEmpty
                                          ? subscription.name[0].toUpperCase()
                                          : '?',
                                      color: Color(subscription.colorValue),
                                    ),
                                  ),
                                ),
                                title: AppText.bodyLargeBold(
                                  subscription.name,
                                  color: context.colors.onSurface,
                                ),
                                subtitle: AppText.bodySmall(
                                  subscription.category.label,
                                  color: context.colors.onSurface.withValues(
                                    alpha: 0.6,
                                  ),
                                ),
                                trailing: AppText.bodyMediumBold(
                                  state.getAmountWithSymbol(
                                    subscription.amount,
                                    subscription.currency,
                                  ),
                                  color: context.colors.onSurface,
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
