// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i13;
import 'package:flutter/material.dart' as _i14;
import 'package:flutter_clean_architecture/domain/entity/base/base_entity.dart'
    as _i15;
import 'package:flutter_clean_architecture/presentation/screen/add_subscription/add_subscription_screen.dart'
    as _i1;
import 'package:flutter_clean_architecture/presentation/screen/analytics/analytics_screen.dart'
    as _i2;
import 'package:flutter_clean_architecture/presentation/screen/calendar/calendar_screen.dart'
    as _i3;
import 'package:flutter_clean_architecture/presentation/screen/dashboard/dashboard_screen.dart'
    as _i4;
import 'package:flutter_clean_architecture/presentation/screen/home/home_screen.dart'
    as _i5;
import 'package:flutter_clean_architecture/presentation/screen/notifications/notification_screen.dart'
    as _i6;
import 'package:flutter_clean_architecture/presentation/screen/onboarding/onboarding_screen.dart'
    as _i7;
import 'package:flutter_clean_architecture/presentation/screen/settings/settings_screen.dart'
    as _i8;
import 'package:flutter_clean_architecture/presentation/screen/splash/splash_screen.dart'
    as _i9;
import 'package:flutter_clean_architecture/presentation/screen/subscription_details/subscription_details_screen.dart'
    as _i10;
import 'package:flutter_clean_architecture/presentation/screen/subscription_list/subscription_list_screen.dart'
    as _i11;
import 'package:flutter_clean_architecture/presentation/widgets/others/widgets.dart'
    as _i12;

/// generated route for
/// [_i1.AddSubscriptionScreen]
class AddSubscriptionRoute
    extends _i13.PageRouteInfo<AddSubscriptionRouteArgs> {
  AddSubscriptionRoute({
    _i14.Key? key,
    _i15.SubscriptionEntity? subscription,
    List<_i13.PageRouteInfo>? children,
  }) : super(
         AddSubscriptionRoute.name,
         args: AddSubscriptionRouteArgs(key: key, subscription: subscription),
         initialChildren: children,
       );

  static const String name = 'AddSubscriptionRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AddSubscriptionRouteArgs>(
        orElse: () => const AddSubscriptionRouteArgs(),
      );
      return _i1.AddSubscriptionScreen(
        key: args.key,
        subscription: args.subscription,
      );
    },
  );
}

class AddSubscriptionRouteArgs {
  const AddSubscriptionRouteArgs({this.key, this.subscription});

  final _i14.Key? key;

  final _i15.SubscriptionEntity? subscription;

  @override
  String toString() {
    return 'AddSubscriptionRouteArgs{key: $key, subscription: $subscription}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AddSubscriptionRouteArgs) return false;
    return key == other.key && subscription == other.subscription;
  }

  @override
  int get hashCode => key.hashCode ^ subscription.hashCode;
}

/// generated route for
/// [_i2.AnalyticsScreen]
class AnalyticsRoute extends _i13.PageRouteInfo<void> {
  const AnalyticsRoute({List<_i13.PageRouteInfo>? children})
    : super(AnalyticsRoute.name, initialChildren: children);

  static const String name = 'AnalyticsRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i2.AnalyticsScreen();
    },
  );
}

/// generated route for
/// [_i3.CalendarScreen]
class CalendarRoute extends _i13.PageRouteInfo<void> {
  const CalendarRoute({List<_i13.PageRouteInfo>? children})
    : super(CalendarRoute.name, initialChildren: children);

  static const String name = 'CalendarRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i3.CalendarScreen();
    },
  );
}

/// generated route for
/// [_i4.DashboardScreen]
class DashboardRoute extends _i13.PageRouteInfo<void> {
  const DashboardRoute({List<_i13.PageRouteInfo>? children})
    : super(DashboardRoute.name, initialChildren: children);

  static const String name = 'DashboardRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i4.DashboardScreen();
    },
  );
}

/// generated route for
/// [_i5.HomeScreen]
class HomeRoute extends _i13.PageRouteInfo<void> {
  const HomeRoute({List<_i13.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i5.HomeScreen();
    },
  );
}

/// generated route for
/// [_i6.NotificationScreen]
class NotificationRoute extends _i13.PageRouteInfo<void> {
  const NotificationRoute({List<_i13.PageRouteInfo>? children})
    : super(NotificationRoute.name, initialChildren: children);

  static const String name = 'NotificationRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i6.NotificationScreen();
    },
  );
}

/// generated route for
/// [_i7.OnboardingScreen]
class OnboardingRoute extends _i13.PageRouteInfo<void> {
  const OnboardingRoute({List<_i13.PageRouteInfo>? children})
    : super(OnboardingRoute.name, initialChildren: children);

  static const String name = 'OnboardingRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i7.OnboardingScreen();
    },
  );
}

/// generated route for
/// [_i8.SettingsScreen]
class SettingsRoute extends _i13.PageRouteInfo<void> {
  const SettingsRoute({List<_i13.PageRouteInfo>? children})
    : super(SettingsRoute.name, initialChildren: children);

  static const String name = 'SettingsRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i8.SettingsScreen();
    },
  );
}

/// generated route for
/// [_i9.SplashScreen]
class SplashRoute extends _i13.PageRouteInfo<void> {
  const SplashRoute({List<_i13.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i9.SplashScreen();
    },
  );
}

/// generated route for
/// [_i10.SubscriptionDetailsScreen]
class SubscriptionDetailsRoute
    extends _i13.PageRouteInfo<SubscriptionDetailsRouteArgs> {
  SubscriptionDetailsRoute({
    _i14.Key? key,
    required int id,
    List<_i13.PageRouteInfo>? children,
  }) : super(
         SubscriptionDetailsRoute.name,
         args: SubscriptionDetailsRouteArgs(key: key, id: id),
         initialChildren: children,
       );

  static const String name = 'SubscriptionDetailsRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SubscriptionDetailsRouteArgs>();
      return _i10.SubscriptionDetailsScreen(key: args.key, id: args.id);
    },
  );
}

class SubscriptionDetailsRouteArgs {
  const SubscriptionDetailsRouteArgs({this.key, required this.id});

  final _i14.Key? key;

  final int id;

  @override
  String toString() {
    return 'SubscriptionDetailsRouteArgs{key: $key, id: $id}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SubscriptionDetailsRouteArgs) return false;
    return key == other.key && id == other.id;
  }

  @override
  int get hashCode => key.hashCode ^ id.hashCode;
}

/// generated route for
/// [_i11.SubscriptionListScreen]
class SubscriptionListRoute extends _i13.PageRouteInfo<void> {
  const SubscriptionListRoute({List<_i13.PageRouteInfo>? children})
    : super(SubscriptionListRoute.name, initialChildren: children);

  static const String name = 'SubscriptionListRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i11.SubscriptionListScreen();
    },
  );
}

/// generated route for
/// [_i12.WebViewScreen]
class WebViewRoute extends _i13.PageRouteInfo<WebViewRouteArgs> {
  WebViewRoute({
    required String url,
    required String appbarTitle,
    _i14.Key? key,
    List<_i13.PageRouteInfo>? children,
  }) : super(
         WebViewRoute.name,
         args: WebViewRouteArgs(url: url, appbarTitle: appbarTitle, key: key),
         initialChildren: children,
       );

  static const String name = 'WebViewRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WebViewRouteArgs>();
      return _i12.WebViewScreen(
        url: args.url,
        appbarTitle: args.appbarTitle,
        key: args.key,
      );
    },
  );
}

class WebViewRouteArgs {
  const WebViewRouteArgs({
    required this.url,
    required this.appbarTitle,
    this.key,
  });

  final String url;

  final String appbarTitle;

  final _i14.Key? key;

  @override
  String toString() {
    return 'WebViewRouteArgs{url: $url, appbarTitle: $appbarTitle, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WebViewRouteArgs) return false;
    return url == other.url &&
        appbarTitle == other.appbarTitle &&
        key == other.key;
  }

  @override
  int get hashCode => url.hashCode ^ appbarTitle.hashCode ^ key.hashCode;
}
