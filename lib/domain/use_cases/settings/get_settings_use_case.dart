import 'package:injectable/injectable.dart';
import '../../entity/base/base_entity.dart';
import '../../repository/settings/settings_repository.dart';

@singleton
class GetSettingsUseCase {
  GetSettingsUseCase(this._repository);
  final SettingsRepository _repository;

  Future<AppSettingsEntity> execute() {
    return _repository.getSettings();
  }
}
