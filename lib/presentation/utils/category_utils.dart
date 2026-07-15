import 'package:flutter/material.dart';

import '../../domain/enum/subscription_category.dart';

class CategoryUtils {
  static Color getCategoryColor(SubscriptionCategory category) {
    switch (category) {
      case SubscriptionCategory.streaming:
        return Colors.red;
      case SubscriptionCategory.entertainment:
        return Colors.orange;
      case SubscriptionCategory.aiTools:
        return Colors.blue;
      case SubscriptionCategory.healthAndFitness:
        return Colors.green;
      case SubscriptionCategory.productivity:
        return Colors.purple;
      case SubscriptionCategory.internet:
        return Colors.teal;
      case SubscriptionCategory.mobile:
        return Colors.indigo;
      case SubscriptionCategory.education:
        return Colors.amber;
      case SubscriptionCategory.cloudStorage:
        return Colors.cyan;
      case SubscriptionCategory.finance:
        return Colors.lightGreen;
      case SubscriptionCategory.gaming:
        return Colors.deepPurple;
      case SubscriptionCategory.other:
        return Colors.blueGrey;
    }
  }

  static IconData getCategoryIcon(SubscriptionCategory category) {
    switch (category) {
      case SubscriptionCategory.streaming:
        return Icons.play_circle_outline;
      case SubscriptionCategory.entertainment:
        return Icons.movie_outlined;
      case SubscriptionCategory.aiTools:
        return Icons.auto_awesome_outlined;
      case SubscriptionCategory.healthAndFitness:
        return Icons.fitness_center;
      case SubscriptionCategory.productivity:
        return Icons.work_outline;
      case SubscriptionCategory.internet:
        return Icons.language;
      case SubscriptionCategory.mobile:
        return Icons.phone_android;
      case SubscriptionCategory.education:
        return Icons.school_outlined;
      case SubscriptionCategory.cloudStorage:
        return Icons.cloud_outlined;
      case SubscriptionCategory.finance:
        return Icons.account_balance_wallet_outlined;
      case SubscriptionCategory.gaming:
        return Icons.videogame_asset_outlined;
      case SubscriptionCategory.other:
        return Icons.more_horiz;
    }
  }
}
