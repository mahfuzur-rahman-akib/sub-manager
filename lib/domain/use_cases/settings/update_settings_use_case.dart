import 'package:injectable/injectable.dart';
import '../../entity/base/base_entity.dart';
import '../../repository/settings/settings_repository.dart';

@singleton
class UpdateSettingsUseCase {
  UpdateSettingsUseCase(this._repository);
  final SettingsRepository _repository;

  Future<void> execute(AppSettingsEntity settings) {
    return _repository.updateSettings(settings);
  }
}
