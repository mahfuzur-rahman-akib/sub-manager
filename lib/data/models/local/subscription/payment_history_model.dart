import 'package:flutter_clean_architecture/domain/enum/payment_status.dart';
import 'package:isar_community/isar.dart';

part 'payment_history_model.g.dart';

@collection
class PaymentHistoryModel {
  Id id = Isar.autoIncrement;

  late int subscriptionId;
  late DateTime paymentDate;
  late double amount;
  late String currency;

  @enumerated
  late PaymentStatus status;

  String? note;
  late DateTime createdAt;

  PaymentHistoryModel();
}
