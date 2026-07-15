part of 'add_subscription_cubit.dart';

@freezed
sealed class AddSubscriptionState with _$AddSubscriptionState {
  const AddSubscriptionState._();

  const factory AddSubscriptionState({
    @Default(BaseStatus<AddSubscriptionState>.initial())
    BaseStatus<AddSubscriptionState> status,
    int? id,
    @Default('') String name,
    @Default(SubscriptionCategory.entertainment) SubscriptionCategory category,
    @Default(0.0) double amount,
    @Default('USD') String currency,
    @Default(BillingCycle.monthly) BillingCycle billingCycle,
    DateTime? startDate,
    @Default([1]) List<int> reminderDays,
    @Default(PaymentMethod.creditCard) PaymentMethod paymentMethod,
    @Default(0xFF2196F3) int colorValue,
    String? notes,
    @Default(false) bool isEditing,
  }) = _AddSubscriptionState;
}
