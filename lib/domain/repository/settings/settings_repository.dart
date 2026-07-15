import '../../entity/base/base_entity.dart';

abstract class SettingsRepository {
  Future<AppSettingsEntity> getSettings();
  Future<void> updateSettings(AppSettingsEntity settings);
  Future<void> clearAllData();
}
