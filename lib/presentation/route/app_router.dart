import 'package:auto_route/auto_route.dart';

import 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    _customRoute(page: SplashRoute.page, initial: true),
    _customRoute(page: OnboardingRoute.page),
    _customRoute(
      page: DashboardRoute.page,
      children: [
        _customRoute(page: HomeRoute.page, initial: true),
        _customRoute(page: SubscriptionListRoute.page),
        _customRoute(page: CalendarRoute.page),
        _customRoute(page: AnalyticsRoute.page),
      ],
    ),
    _customRoute(page: AddSubscriptionRoute.page),
    _customRoute(page: SubscriptionDetailsRoute.page),
    _customRoute(page: SettingsRoute.page),
    _customRoute(page: NotificationRoute.page),
  ];

  CustomRoute _customRoute({
    required PageInfo page,
    bool initial = false,
    List<AutoRoute>? children,
  }) {
    return CustomRoute(
      page: page,
      initial: initial,
      children: children,
      transitionsBuilder: TransitionsBuilders.slideLeft,
      durationInMilliseconds: 300,
    );
  }
}
