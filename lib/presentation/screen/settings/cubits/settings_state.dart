part of 'settings_cubit.dart';

@freezed
sealed class SettingsState with _$SettingsState {
  const factory SettingsState({
    @Default(BaseStatus.initial()) BaseStatus status,
    AppSettingsEntity? settings,
  }) = _SettingsState;
}
