import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/domain/enum/billing_cycle.dart';
import 'package:flutter_clean_architecture/domain/enum/payment_method.dart';
import 'package:flutter_clean_architecture/domain/enum/subscription_category.dart';
import 'package:flutter_clean_architecture/domain/enum/subscription_status.dart';
import 'package:flutter_clean_architecture/domain/use_cases/settings/get_settings_use_case.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/response_error.dart';
import '../../../../core/state_status/base_status.dart';
import '../../../../domain/entity/base/base_entity.dart';
import '../../../../domain/use_cases/subscription/save_subscription_use_case.dart';

part 'add_subscription_cubit.freezed.dart';
part 'add_subscription_state.dart';

@injectable
class AddSubscriptionCubit extends Cubit<AddSubscriptionState> {
  AddSubscriptionCubit(this._saveSubscriptionUseCase, this._getSettingsUseCase)
    : super(const AddSubscriptionState());

  final SaveSubscriptionUseCase _saveSubscriptionUseCase;
  final GetSettingsUseCase _getSettingsUseCase;

  Future<void> init({SubscriptionEntity? subscription}) async {
    if (subscription != null) {
      emit(
        state.copyWith(
          id: subscription.id,
          name: subscription.name,
          category: subscription.category,
          amount: subscription.amount,
          currency: subscription.currency,
          billingCycle: subscription.billingCycle,
          startDate: subscription.startDate,
          reminderDays: subscription.reminderDays,
          colorValue: subscription.colorValue,
          notes: subscription.notes,
          paymentMethod: subscription.paymentMethod,
          isEditing: true,
        ),
      );
    } else {
      final settings = await _getSettingsUseCase.execute();
      emit(state.copyWith(currency: settings.defaultCurrency));
    }
  }

  void onNameChanged(String value) => emit(state.copyWith(name: value));

  void onAmountChanged(double value) => emit(state.copyWith(amount: value));

  void onCurrencyChanged(String value) => emit(state.copyWith(currency: value));

  void onCategoryChanged(SubscriptionCategory value) =>
      emit(state.copyWith(category: value));

  void onBillingCycleChanged(BillingCycle value) =>
      emit(state.copyWith(billingCycle: value));

  void onStartDateChanged(DateTime value) =>
      emit(state.copyWith(startDate: value));

  void onPaymentMethodChanged(PaymentMethod value) =>
      emit(state.copyWith(paymentMethod: value));

  void onColorChanged(int value) => emit(state.copyWith(colorValue: value));

  void onNotesChanged(String value) => emit(state.copyWith(notes: value));

  Future<void> save() async {
    if (state.name.isEmpty || state.amount <= 0) {
      emit(state.copyWith(status: const BaseStatus.invalid()));
      return;
    }

    try {
      emit(state.copyWith(status: const BaseStatus.loading()));

      final now = DateTime.now();
      final subscription = SubscriptionEntity(
        id: state.id ?? 0,
        name: state.name,
        icon: null,
        category: state.category,
        amount: state.amount,
        currency: state.currency,
        billingCycle: state.billingCycle,
        customCycleDays: null,
        startDate: state.startDate ?? now,
        nextRenewalDate: _calculateNextRenewal(
          state.startDate ?? now,
          state.billingCycle,
        ),
        reminderDays: state.reminderDays,
        paymentMethod: state.paymentMethod,
        colorValue: state.colorValue,
        notes: state.notes,
        status: SubscriptionStatus.active,
        createdAt: now,
        updatedAt: now,
      );

      await _saveSubscriptionUseCase.execute(subscription);
      emit(state.copyWith(status: const BaseStatus.success()));
    } on Object catch (e) {
      emit(state.copyWith(status: BaseStatus.failure(ResponseError.from(e))));
    }
  }

  DateTime _calculateNextRenewal(DateTime start, BillingCycle cycle) {
    switch (cycle) {
      case BillingCycle.weekly:
        return start.add(const Duration(days: 7));
      case BillingCycle.monthly:
        return DateTime(start.year, start.month + 1, start.day);
      case BillingCycle.quarterly:
        return DateTime(start.year, start.month + 3, start.day);
      case BillingCycle.halfYearly:
        return DateTime(start.year, start.month + 6, start.day);
      case BillingCycle.yearly:
        return DateTime(start.year + 1, start.month, start.day);
      case BillingCycle.custom:
        return start.add(
          const Duration(days: 30),
        ); // Default for custom if not specified
    }
  }
}
