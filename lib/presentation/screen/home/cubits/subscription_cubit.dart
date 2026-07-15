import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/domain/enum/billing_cycle.dart';
import 'package:flutter_clean_architecture/domain/enum/currency.dart';
import 'package:flutter_clean_architecture/domain/enum/subscription_status.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/response_error.dart';
import '../../../../core/state_status/base_status.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../domain/entity/base/base_entity.dart';
import '../../../../domain/use_cases/currency/get_exchange_rates_use_case.dart';
import '../../../../domain/use_cases/settings/get_settings_use_case.dart';
import '../../../../domain/use_cases/subscription/delete_subscription_use_case.dart';
import '../../../../domain/use_cases/subscription/get_subscriptions_use_case.dart';

part 'subscription_cubit.freezed.dart';
part 'subscription_state.dart';

@injectable
class SubscriptionCubit extends Cubit<SubscriptionState> {
  SubscriptionCubit(
    this._getSubscriptionsUseCase,
    this._deleteSubscriptionUseCase,
    this._getExchangeRatesUseCase,
    this._getSettingsUseCase,
    this._notificationService,
  ) : super(const SubscriptionState());

  final GetSubscriptionsUseCase _getSubscriptionsUseCase;
  final DeleteSubscriptionUseCase _deleteSubscriptionUseCase;
  final GetExchangeRatesUseCase _getExchangeRatesUseCase;
  final GetSettingsUseCase _getSettingsUseCase;
  final AppNotificationService _notificationService;

  StreamSubscription? _subscription;

  Future<void> loadSubscriptions() async {
    try {
      // 1. Setup watcher first to ensure we get updates
      if (_subscription == null) {
        _subscription = _getSubscriptionsUseCase.watch().listen((subscriptions) {
          _updateNotifications(subscriptions);
          emit(state.copyWith(
            subscriptions: subscriptions,
            status: const BaseStatus.success(),
          ));
        });
      }

      // 2. Load initial data manually to ensure immediate display
      final subscriptions = await _getSubscriptionsUseCase.execute();
      
      emit(state.copyWith(
        subscriptions: subscriptions,
        status: const BaseStatus.success(),
      ));

      // 3. Load Settings & Rates in parallel (don't block subscriptions display)
      _loadExtraData();
    } catch (e) {
      emit(state.copyWith(status: BaseStatus.failure(ResponseError.from(e))));
    }
  }

  Future<void> _loadExtraData() async {
    try {
      final settings = await _getSettingsUseCase.execute();
      final baseCurrency = settings.defaultCurrency;

      Map<String, double> rates = state.exchangeRates;
      try {
        if (rates.isEmpty || state.baseCurrency != baseCurrency) {
          rates = await _getExchangeRatesUseCase.execute(baseCurrency);
        }
      } catch (e) {
        // Log error but don't fail
      }

      if (!isClosed) {
        emit(state.copyWith(
          baseCurrency: baseCurrency,
          exchangeRates: rates,
        ));
      }
    } catch (e) {
      // Ignore background errors for extra data
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }

  Future<void> updateBaseCurrency(String currency) async {
    try {
      // Don't show global loading to avoid UI flicker/disappearance
      final rates = await _getExchangeRatesUseCase.execute(currency);
      emit(state.copyWith(
        baseCurrency: currency,
        exchangeRates: rates,
        status: const BaseStatus.success(),
      ));
    } catch (e) {
      // Even if rates fail, we update the base currency symbol so data remains visible
      emit(state.copyWith(
        baseCurrency: currency,
        status: const BaseStatus.success(),
      ));
    }
  }

  Future<void> deleteSubscription(int id) async {
    try {
      await _deleteSubscriptionUseCase.execute(id);
      await loadSubscriptions();
    } catch (e) {
      emit(state.copyWith(status: BaseStatus.failure(ResponseError.from(e))));
    }
  }

  void onSearchChanged(String query) {
    emit(state.copyWith(searchQuery: query));
  }

  void onFilterChanged(SubscriptionStatus? status) {
    emit(state.copyWith(selectedStatus: status));
  }

  void refreshNotifications() {
    _updateNotifications(state.subscriptions);
  }

  Future<void> _updateNotifications(List<SubscriptionEntity> subscriptions) async {
    final settings = await _getSettingsUseCase.execute();
    if (settings.notificationsEnabled) {
      await _notificationService.scheduleSubscriptionReminders(subscriptions);
    } else {
      await _notificationService.cancelAll();
    }
  }
}
