import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../widgets/widgets.dart';
import 'home_portrait_view.dart';

@RoutePage()
class HomeScreen extends Screen {
  const HomeScreen({super.key});

  @override
  Widget buildMobilePortraitView(BuildContext context) {
    return const HomePortraitView();
  }
}
