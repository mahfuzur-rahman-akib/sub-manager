import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../widgets/widgets.dart';
import 'analytics_portrait_view.dart';

@RoutePage()
class AnalyticsScreen extends Screen {
  const AnalyticsScreen({super.key});

  @override
  Widget buildMobilePortraitView(BuildContext context) {
    return const AnalyticsPortraitView();
  }
}
