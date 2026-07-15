import 'package:injectable/injectable.dart';

import '../../repository/currency/currency_repository.dart';

@singleton
class GetExchangeRatesUseCase {
  GetExchangeRatesUseCase(this._repository);

  final CurrencyRepository _repository;

  Future<Map<String, double>> execute(String baseCurrency) {
    return _repository.getExchangeRates(baseCurrency);
  }
}
