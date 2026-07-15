enum PaymentMethod {
  creditCard('Credit Card'),
  debitCard('Debit Card'),
  payPal('PayPal'),
  cash('Cash'),
  bankTransfer('Bank Transfer'),
  other('Other');

  const PaymentMethod(this.label);

  final String label;
}
