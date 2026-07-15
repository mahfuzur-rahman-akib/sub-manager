
import 'package:isar_community/isar.dart';

part 'app_settings_model.g.dart';

@collection
class AppSettingsModel {
  Id id = 0; // Single record for settings

  bool isOnboardingCompleted = false;
  String themeMode = 'system';
  String defaultCurrency = 'USD';
  List<int> defaultReminderDays = [1];
  bool notificationsEnabled = true;

  AppSettingsModel();
}
