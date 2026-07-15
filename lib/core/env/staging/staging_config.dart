import 'package:flutter_clean_architecture/core/env/env.dart';

class StagingConfig extends Env {
  @override
  String name = 'staging';
  @override
  String baseUrl = 'https://jsonplaceholder.typicode.com';
}
