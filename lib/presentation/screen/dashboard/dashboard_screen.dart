import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/presentation/route/app_router.gr.dart';
import 'package:flutter_clean_architecture/presentation/widgets/widgets.dart';

import 'dashboard_portrait.dart';

@RoutePage()
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: const [
        HomeRoute(),
        SubscriptionListRoute(),
        CalendarRoute(),
        AnalyticsRoute(),
      ],
      builder: (context, child) {
        return _ResponsiveDashboard(child: child);
      },
    );
  }
}

class _ResponsiveDashboard extends Screen {
  final Widget child;

  const _ResponsiveDashboard({required this.child});

  @override
  Widget buildMobilePortraitView(BuildContext context) {
    return DashboardPortrait(child: child);
  }
}
