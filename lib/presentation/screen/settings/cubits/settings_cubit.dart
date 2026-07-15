import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/state_status/base_status.dart';
import '../../../../domain/entity/base/base_entity.dart';
import '../../../../domain/use_cases/settings/get_settings_use_case.dart';
import '../../../../domain/use_cases/settings/update_settings_use_case.dart';

part 'settings_cubit.freezed.dart';
part 'settings_state.dart';

@injectable
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._getSettingsUseCase, this._updateSettingsUseCase)
    : super(const SettingsState());

  final GetSettingsUseCase _getSettingsUseCase;
  final UpdateSettingsUseCase _updateSettingsUseCase;

  Future<void> load() async {
    try {
      emit(state.copyWith(status: const BaseStatus.loading()));
      final settings = await _getSettingsUseCase.execute();
      emit(
        state.copyWith(status: const BaseStatus.success(), settings: settings),
      );
    } catch (e) {}
  }

  Future<void> updateTheme(String themeMode) async {
    if (state.settings == null) return;
    final newSettings = state.settings!.copyWith(themeMode: themeMode);
    await _updateSettingsUseCase.execute(newSettings);
    emit(state.copyWith(settings: newSettings));
  }

  Future<void> updateCurrency(String currency) async {
    if (state.settings == null) return;
    final newSettings = state.settings!.copyWith(defaultCurrency: currency);
    await _updateSettingsUseCase.execute(newSettings);
    emit(state.copyWith(settings: newSettings));
  }

  Future<void> updateNotifications(bool enabled) async {
    if (state.settings == null) return;
    final newSettings = state.settings!.copyWith(notificationsEnabled: enabled);
    await _updateSettingsUseCase.execute(newSettings);
    emit(state.copyWith(settings: newSettings));
  }
}
