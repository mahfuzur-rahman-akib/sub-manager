import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/injector/injector.dart';
import '../../widgets/widgets.dart';
import 'cubits/onboarding_cubit.dart';
import 'onboarding_portrait_view.dart';

@RoutePage()
class OnboardingScreen extends Screen {
  const OnboardingScreen({super.key});

  @override
  Widget buildMobilePortraitView(BuildContext context) {
    return BlocProvider(
      create: (context) => injector<OnboardingCubit>(),
      child: const OnboardingPortraitView(),
    );
  }
}
