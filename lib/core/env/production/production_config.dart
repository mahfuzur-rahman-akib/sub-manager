import 'package:flutter_clean_architecture/core/env/env.dart';

class ProductionConfig extends Env {
  @override
  String name = 'production';
  @override
  String baseUrl = 'https://jsonplaceholder.typicode.com';
}
