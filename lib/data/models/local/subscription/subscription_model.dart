import 'package:flutter_clean_architecture/domain/enum/billing_cycle.dart';
import 'package:flutter_clean_architecture/domain/enum/payment_method.dart';
import 'package:flutter_clean_architecture/domain/enum/subscription_category.dart';
import 'package:flutter_clean_architecture/domain/enum/subscription_status.dart';
import 'package:isar_community/isar.dart';

part 'subscription_model.g.dart';

@collection
class SubscriptionModel {
  Id id = Isar.autoIncrement;

  late String name;
  String? icon;

  @enumerated
  late SubscriptionCategory category;

  late double amount;
  late String currency;

  @enumerated
  late BillingCycle billingCycle;

  int? customCycleDays;
  late DateTime startDate;
  late DateTime nextRenewalDate;
  late List<int> reminderDays;

  @enumerated
  late PaymentMethod paymentMethod;

  late int colorValue;
  String? notes;

  @enumerated
  late SubscriptionStatus status;

  late DateTime createdAt;
  late DateTime updatedAt;

  SubscriptionModel();
}
