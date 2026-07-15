part of 'onboarding_cubit.dart';

@freezed
sealed class OnboardingState with _$OnboardingState {
  const OnboardingState._();

  const factory OnboardingState({
    @Default(BaseStatus.initial()) BaseStatus status,
    @Default(0) int currentPage,
  }) = _OnboardingState;
}
