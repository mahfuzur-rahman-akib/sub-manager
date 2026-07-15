import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../widgets/widgets.dart';
import 'calendar_portrait_view.dart';

@RoutePage()
class CalendarScreen extends Screen {
  const CalendarScreen({super.key});

  @override
  Widget buildMobilePortraitView(BuildContext context) {
    return const CalendarPortraitView();
  }
}
