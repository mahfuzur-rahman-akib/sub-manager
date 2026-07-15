import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/domain/enum/billing_cycle.dart';
import 'package:flutter_clean_architecture/domain/enum/subscription_status.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/response_error.dart';
import '../../../../core/state_status/base_status.dart';
import '../../../../domain/entity/base/base_entity.dart';
import '../../../../domain/use_cases/subscription/delete_subscription_use_case.dart';
import '../../../../domain/use_cases/subscription/get_subscriptions_use_case.dart';

part 'subscription_list_cubit.freezed.dart';
part 'subscription_list_state.dart';

@injectable
class SubscriptionListCubit extends Cubit<SubscriptionListState> {
  SubscriptionListCubit(
    this._getSubscriptionsUseCase,
    this._deleteSubscriptionUseCase,
  ) : super(const SubscriptionListState());

  final GetSubscriptionsUseCase _getSubscriptionsUseCase;
  final DeleteSubscriptionUseCase _deleteSubscriptionUseCase;

  StreamSubscription? _subscription;

  Future<void> load() async {
    try {
      // Setup watcher first
      _subscription?.cancel();
      _subscription = _getSubscriptionsUseCase.watch().listen((subscriptions) {
        emit(
          state.copyWith(
            status: const BaseStatus.success(),
            subscriptions: subscriptions,
          ),
        );
      });

      final subscriptions = await _getSubscriptionsUseCase.execute();
      emit(
        state.copyWith(
          status: const BaseStatus.success(),
          subscriptions: subscriptions,
        ),
      );
    } catch (e) {
      emit(state.copyWith(status: BaseStatus.failure(ResponseError.from(e))));
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }

  Future<void> deleteSubscription(int id) async {
    try {
      await _deleteSubscriptionUseCase.execute(id);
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
}
