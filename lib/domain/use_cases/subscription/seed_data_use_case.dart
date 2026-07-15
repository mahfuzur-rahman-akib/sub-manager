import 'package:flutter_clean_architecture/domain/repository/subscription/subscription_repository.dart';
import 'package:injectable/injectable.dart';

@singleton
class SeedDataUseCase {
  SeedDataUseCase(this._repository);

  final SubscriptionRepository _repository;

  /// No mock subscriptions are inserted.
  /// Users add their own real subscriptions from the app UI.
  Future<void> execute() async {
    final existingSubscriptions = await _repository.getSubscriptions();

    if (existingSubscriptions.isNotEmpty) {
      return;
    }

    // Intentionally empty.
    // Do not add Netflix, Spotify, Gym, or any demo subscription here.
  }
}
