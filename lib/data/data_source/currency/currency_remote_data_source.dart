import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class CurrencyRemoteDataSource {
  CurrencyRemoteDataSource(@Named('unauthenticated') this._dio);

  final Dio _dio;

  // Reverting to v1 as it has a stable nested 'rates' object structure
  static const _baseUrl = 'https://api.frankfurter.app/v1';

  Future<Map<String, double>> getLatestRates({required String base}) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/latest',
        queryParameters: {'base': base},
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to fetch exchange rates');
      }

      final data = response.data as Map<String, dynamic>;
      final rates = data['rates'] as Map<String, dynamic>;

      return rates.map(
        (key, value) => MapEntry(key, (value as num).toDouble()),
      );
    } catch (e) {
      rethrow;
    }
  }
}
