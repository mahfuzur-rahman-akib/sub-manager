enum SubscriptionCategory {
  entertainment('Entertainment'),
  streaming('Streaming'),
  aiTools('AI Tools'),
  internet('Internet'),
  mobile('Mobile'),
  education('Education'),
  healthAndFitness('Health & Fitness'),
  productivity('Productivity'),
  cloudStorage('Cloud Storage'),
  finance('Finance'),
  gaming('Gaming'),
  other('Other');

  const SubscriptionCategory(this.label);

  final String label;
}
