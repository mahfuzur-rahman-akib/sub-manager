import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/injector/injector.dart';
import '../../widgets/widgets.dart';
import 'cubits/subscription_list_cubit.dart';
import 'subscription_list_portrait_view.dart';

@RoutePage()
class SubscriptionListScreen extends Screen {
  const SubscriptionListScreen({super.key});

  @override
  Widget buildMobilePortraitView(BuildContext context) {
    return BlocProvider(
      create: (context) => injector<SubscriptionListCubit>()..load(),
      child: const SubscriptionListPortraitView(),
    );
  }
}
