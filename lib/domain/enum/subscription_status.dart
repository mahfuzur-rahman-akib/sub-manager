enum SubscriptionStatus {
  active('Active'),
  paused('Paused'),
  expired('Expired');

  const SubscriptionStatus(this.label);

  final String label;
}
