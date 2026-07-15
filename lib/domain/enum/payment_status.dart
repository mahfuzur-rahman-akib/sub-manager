enum PaymentStatus {
  paid('Paid'),
  pending('Pending'),
  failed('Failed');

  const PaymentStatus(this.label);

  final String label;
}
