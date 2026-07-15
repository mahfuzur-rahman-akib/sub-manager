import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/core/constants/app_constant.dart';
import 'package:flutter_clean_architecture/presentation/theme/base/theme_extension.dart';
import 'package:flutter_clean_architecture/presentation/theme/text/app_text.dart';
import 'package:gap/gap.dart';

import '../../widgets/widgets.dart';
import 'cubits/notification_list_cubit.dart';

class NotificationPortraitView extends StatelessWidget {
  const NotificationPortraitView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: AppBar(
        title: AppText.titleLargeBold('Reminders'),
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            onPressed: () => context.read<NotificationListCubit>().deleteAll(),
            icon: Icon(Icons.delete_sweep_outlined, color: context.colors.error),
          ),
          Gap(AppConstant.horizontalGap8),
        ],
      ),
      body: BlocBuilder<NotificationListCubit, NotificationListState>(
        builder: (context, state) {
          if (state.status.isLoading) {
            return Center(
              child: CircularProgressIndicator(color: context.colors.primary),
            );
          }

          if (state.notifications.isEmpty) {
            return const AppEmptyState(
              title: 'No Reminders',
              description: 'You have no upcoming subscription reminders scheduled.',
              icon: Icons.notifications_none_rounded,
            );
          }

          return ListView.separated(
            padding: EdgeInsets.all(AppConstant.horizontalGap16),
            itemCount: state.notifications.length,
            separatorBuilder: (context, index) => Gap(AppConstant.verticalGap12),
            itemBuilder: (context, index) {
              final notification = state.notifications[index];
              return Container(
                padding: EdgeInsets.all(AppConstant.horizontalGap16),
                decoration: BoxDecoration(
                  color: context.colors.surface,
                  borderRadius: BorderRadius.circular(AppConstant.borderRadius16),
                  border: Border.all(color: context.colors.border.withValues(alpha: 0.5)),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: context.colors.primary.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.notifications_active_outlined,
                        color: context.colors.primary,
                        size: 24,
                      ),
                    ),
                    Gap(AppConstant.horizontalGap16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText.bodyLargeBold(
                            notification.title ?? 'Reminder',
                            color: context.colors.onSurface,
                          ),
                          Gap(AppConstant.verticalGap4),
                          AppText.bodyMedium(
                            notification.body ?? '',
                            color: context.colors.onSurface.withValues(alpha: 0.6),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
