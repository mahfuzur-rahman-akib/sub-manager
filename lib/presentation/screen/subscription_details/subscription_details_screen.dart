import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/injector/injector.dart';
import '../../widgets/widgets.dart';
import 'cubits/subscription_details_cubit.dart';
import 'subscription_details_portrait_view.dart';

@RoutePage()
class SubscriptionDetailsScreen extends Screen {
  const SubscriptionDetailsScreen({super.key, required this.id});

  final int id;

  @override
  Widget buildMobilePortraitView(BuildContext context) {
    return BlocProvider(
      create: (context) => injector<SubscriptionDetailsCubit>()..load(id),
      child: const SubscriptionDetailsPortraitView(),
    );
  }
}
