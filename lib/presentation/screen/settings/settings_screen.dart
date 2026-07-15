import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../widgets/widgets.dart';
import 'settings_portrait_view.dart';

@RoutePage()
class SettingsScreen extends Screen {
  const SettingsScreen({super.key});

  @override
  Widget buildMobilePortraitView(BuildContext context) {
    return const SettingsPortraitView();
  }

  @override
  Widget buildMobileLandscapeView(BuildContext context) {
    return const SettingsPortraitView();
  }
}
