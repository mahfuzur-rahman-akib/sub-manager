import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';
import 'package:flutter_clean_architecture/core/error/response_error.dart';
import 'package:flutter_clean_architecture/core/state_status/base_status.dart';
import 'package:flutter_clean_architecture/domain/use_cases/user/get_user_list_use_case.dart';
import 'package:flutter_clean_architecture/presentation/screen/home/cubits/user_state.dart';

@injectable
class UserCubit extends Cubit<UserState> {
  UserCubit(this._getUserListUseCase) : super(const UserState());

  final GetUserListUseCase _getUserListUseCase;
  final logger = Logger();

  Future<void> getUserList() async {
    try {
      emit(state.copyWith(status: const BaseStatus<UserState>.loading()));
      final userList = await _getUserListUseCase.execute();
      emit(
        state.copyWith(
          userList: userList,
          status: const BaseStatus<UserState>.success(),
        ),
      );
    } on DioException catch (e) {
      logger.e(e);
      emit(
        state.copyWith(status: BaseStatus.failure(e.error as ResponseError)),
      );
    }
  }
}
