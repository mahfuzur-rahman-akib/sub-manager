import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/response_error.dart';
import '../../../../core/state_status/base_status.dart';
import '../../../../domain/entity/base/base_entity.dart';
import '../../../../domain/use_cases/subscription/delete_subscription_use_case.dart';
import '../../../../domain/repository/subscription/subscription_repository.dart';

part 'subscription_details_state.dart';
part 'subscription_details_cubit.freezed.dart';

@injectable
class SubscriptionDetailsCubit extends Cubit<SubscriptionDetailsState> {
  SubscriptionDetailsCubit(
    this._repository,
    this._deleteSubscriptionUseCase,
  ) : super(const SubscriptionDetailsState());

  final SubscriptionRepository _repository;
  final DeleteSubscriptionUseCase _deleteSubscriptionUseCase;

  StreamSubscription? _subscription;

  Future<void> load(int id) async {
    try {
      emit(state.copyWith(status: const BaseStatus.loading()));

      _subscription?.cancel();
      _subscription = _repository.watchSubscriptionById(id).listen((subscription) {
        if (subscription != null) {
          emit(
            state.copyWith(
              status: const BaseStatus.success(),
              subscription: subscription,
            ),
          );
        } else {
          // If subscription is null, it might have been deleted
          if (!state.status.isLoading) {
            emit(
              state.copyWith(
                status: const BaseStatus.success(),
                subscription: null,
              ),
            );
          }
        }
      });
    } catch (e) {
      emit(state.copyWith(status: BaseStatus.failure(ResponseError.from(e))));
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }

  Future<void> delete() async {
    final id = state.subscription?.id;
    if (id == null) return;

    try {
      emit(state.copyWith(status: const BaseStatus.loading()));
      await _deleteSubscriptionUseCase.execute(id);
      emit(state.copyWith(status: const BaseStatus.success()));
    } catch (e) {
      emit(state.copyWith(status: BaseStatus.failure(ResponseError.from(e))));
    }
  }
}
