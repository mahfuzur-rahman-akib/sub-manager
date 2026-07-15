import 'package:flutter_clean_architecture/core/env/env.dart';
import 'package:flutter_clean_architecture/core/injector/injector.dart';
import 'package:flutter_clean_architecture/domain/use_cases/subscription/seed_data_use_case.dart';

class DevelopmentConfig extends Env {
  @override
  String name = 'development';
  @override
  String baseUrl = 'https://jsonplaceholder.typicode.com';

  @override
  Future<void> bootstrap(builder) async {
    await super.bootstrap(builder);
    // await injector<SeedDataUseCase>().execute();
  }
}
