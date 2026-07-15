import 'package:flutter_clean_architecture/core/helper/secure_storage_helper.dart';
import 'package:flutter_clean_architecture/domain/entity/base/base_entity.dart';
import 'package:flutter_clean_architecture/domain/repository/auth/auth_repository.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: AuthRepository)
class AuthRepositoryImpl extends AuthRepository {
  AuthRepositoryImpl();

  @override
  Future<void> login({required LoginEntity inputModel}) async {
    await Future.delayed(const Duration(seconds: 1));

    if (inputModel.pin.length < 4 || inputModel.pin.length > 6) {
      throw Exception('PIN must be 4 to 6 characters');
    }

    if (inputModel.email == 'test@gmail.com' && inputModel.pin == '1234') {
      final token = SecureStorageHelper.generateToken();

      await SecureStorageHelper.setAccessToken(token);
      return;
    }

    throw Exception('Invalid credentials');
  }
}
