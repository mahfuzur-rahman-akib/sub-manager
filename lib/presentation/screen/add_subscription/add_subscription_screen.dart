import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/injector/injector.dart';
import '../../../domain/entity/base/base_entity.dart';
import '../../widgets/widgets.dart';
import 'add_subscription_portrait_view.dart';
import 'cubits/add_subscription_cubit.dart';

@RoutePage()
class AddSubscriptionScreen extends Screen {
  const AddSubscriptionScreen({super.key, this.subscription});

  final SubscriptionEntity? subscription;

  @override
  Widget buildMobilePortraitView(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          injector<AddSubscriptionCubit>()..init(subscription: subscription),
      child: const AddSubscriptionPortraitView(),
    );
  }
}
