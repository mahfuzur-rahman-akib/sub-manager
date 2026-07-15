part of '../base/base_entity.dart';

@freezed
sealed class AppSettingsEntity with _$AppSettingsEntity {
  const factory AppSettingsEntity({
    @Default(false) bool isOnboardingCompleted,
    @Default('system') String themeMode,
    @Default('USD') String defaultCurrency,
    @Default([1]) List<int> defaultReminderDays,
    @Default(true) bool notificationsEnabled,
  }) = _AppSettingsEntity;
}
