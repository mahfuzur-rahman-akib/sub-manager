import 'package:injectable/injectable.dart';

import '../../../domain/repository/currency/currency_repository.dart';
import '../../data_source/currency/currency_remote_data_source.dart';

@Singleton(as: CurrencyRepository)
class CurrencyRepositoryImpl implements CurrencyRepository {
  CurrencyRepositoryImpl(this._remoteDataSource);

  final CurrencyRemoteDataSource _remoteDataSource;

  @override
  Future<Map<String, double>> getExchangeRates(String baseCurrency) {
    return _remoteDataSource.getLatestRates(base: baseCurrency);
  }
}
