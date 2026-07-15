import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/state_status/base_status.dart';
import '../../../../domain/use_cases/settings/get_settings_use_case.dart';
import '../../../../domain/use_cases/settings/update_settings_use_case.dart';

part 'onboarding_state.dart';
part 'onboarding_cubit.freezed.dart';

@injectable
class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(
    this._getSettingsUseCase,
    this._updateSettingsUseCase,
  ) : super(const OnboardingState());

  final GetSettingsUseCase _getSettingsUseCase;
  final UpdateSettingsUseCase _updateSettingsUseCase;

  void onPageChanged(int index) {
    emit(state.copyWith(currentPage: index));
  }

  Future<void> completeOnboarding() async {
    try {
      emit(state.copyWith(status: const BaseStatus.loading()));
      final settings = await _getSettingsUseCase.execute();
      await _updateSettingsUseCase.execute(
        settings.copyWith(isOnboardingCompleted: true),
      );
      emit(state.copyWith(status: const BaseStatus.success()));
    } catch (e) {
      // Handle error if needed
    }
  }
}
