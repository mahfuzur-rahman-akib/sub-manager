
import 'package:injectable/injectable.dart';
import '../../../domain/entity/base/base_entity.dart';
import '../../../domain/repository/settings/settings_repository.dart';
import '../../data_source/database/database.dart';
import '../../models/local/subscription/app_settings_model.dart';
import '../../remapper/subscription_remapper.dart';

@Singleton(as: SettingsRepository)
class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(this._db);
  final Database _db;

  @override
  Future<AppSettingsEntity> getSettings() async {
    final model = await _db.isar.appSettingsModels.get(0);
    if (model == null) {
      final defaultModel = AppSettingsModel();
      await _db.isar.writeTxn(() async {
        await _db.isar.appSettingsModels.put(defaultModel);
      });
      return defaultModel.toEntity();
    }
    return model.toEntity();
  }

  @override
  Future<void> updateSettings(AppSettingsEntity entity) async {
    final model = AppSettingsModel()
      ..id = 0
      ..isOnboardingCompleted = entity.isOnboardingCompleted
      ..themeMode = entity.themeMode
      ..defaultCurrency = entity.defaultCurrency
      ..defaultReminderDays = entity.defaultReminderDays
      ..notificationsEnabled = entity.notificationsEnabled;

    await _db.isar.writeTxn(() async {
      await _db.isar.appSettingsModels.put(model);
    });
  }

  @override
  Future<void> clearAllData() async {
    await _db.isar.writeTxn(() async {
      await _db.isar.clear();
    });
  }
}
