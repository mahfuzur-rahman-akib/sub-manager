part of 'subscription_details_cubit.dart';

@freezed
sealed  class SubscriptionDetailsState with _$SubscriptionDetailsState {
  const factory SubscriptionDetailsState({
    @Default(BaseStatus.initial()) BaseStatus status,
    SubscriptionEntity? subscription,
  }) = _SubscriptionDetailsState;
}
