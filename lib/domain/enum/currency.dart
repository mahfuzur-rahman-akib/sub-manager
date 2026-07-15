enum Currency {
  usd('USD', 'US Dollar', '\$'),
  bdt('BDT', 'Bangladeshi Taka', '৳'),
  eur('EUR', 'Euro', '€'),
  gbp('GBP', 'British Pound', '£'),
  inr('INR', 'Indian Rupee', '₹');

  const Currency(this.code, this.label, this.symbol);

  final String code;
  final String label;
  final String symbol;

  static Currency fromCode(String code) {
    return Currency.values.firstWhere(
      (currency) => currency.code.toUpperCase() == code.toUpperCase(),
      orElse: () => Currency.usd,
    );
  }
}

extension CurrencyStringX on String {
  String get currencySymbol => Currency.fromCode(this).symbol;
}
