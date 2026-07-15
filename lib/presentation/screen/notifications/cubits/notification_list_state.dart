part of 'notification_list_cubit.dart';

@freezed
sealed class NotificationListState with _$NotificationListState {
  const factory NotificationListState({
    @Default(BaseStatus.initial()) BaseStatus status,
    @Default([]) List<PendingNotificationRequest> notifications,
  }) = _NotificationListState;
}
