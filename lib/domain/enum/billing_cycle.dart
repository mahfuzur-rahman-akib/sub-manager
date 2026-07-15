enum BillingCycle {
  weekly('Weekly'),
  monthly('Monthly'),
  quarterly('Quarterly'),
  halfYearly('Half Yearly'),
  yearly('Yearly'),
  custom('Custom');

  const BillingCycle(this.label);

  final String label;
}
