
import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:injectable/injectable.dart';
import '../../models/local/subscription/subscription_model.dart';
import '../../models/local/subscription/payment_history_model.dart';
import '../../models/local/subscription/app_settings_model.dart';

@lazySingleton
class Database {
  late final Isar _isar;

  Isar get isar => _isar;

  @preResolve
  @factoryMethod
  static Future<Database> create() async {
    final database = Database();
    final dir = await getApplicationDocumentsDirectory();
    database._isar = await Isar.open(
      [
        SubscriptionModelSchema,
        PaymentHistoryModelSchema,
        AppSettingsModelSchema,
      ],
      directory: dir.path,
    );
    return database;
  }
}
