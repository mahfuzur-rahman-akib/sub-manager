import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:notification_manager/notification_manager.dart';

import '../../../../core/state_status/base_status.dart';

part 'notification_list_cubit.freezed.dart';
part 'notification_list_state.dart';

@injectable
class NotificationListCubit extends Cubit<NotificationListState> {
  NotificationListCubit() : super(const NotificationListState());

  Future<void> loadNotifications() async {
    try {
      emit(state.copyWith(status: const BaseStatus.loading()));
      final notifications = await NotificationService.instance
          .getPendingNotifications();
      emit(
        state.copyWith(
          status: const BaseStatus.success(),
          notifications: notifications,
        ),
      );
    } catch (e) {}
  }

  Future<void> deleteAll() async {
    await NotificationService.instance.cancelAll();
    await loadNotifications();
  }
}
