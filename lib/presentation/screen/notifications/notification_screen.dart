import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/injector/injector.dart';
import '../../widgets/widgets.dart';
import 'cubits/notification_list_cubit.dart';
import 'notification_portrait_view.dart';

@RoutePage()
class NotificationScreen extends Screen {
  const NotificationScreen({super.key});

  @override
  Widget buildMobilePortraitView(BuildContext context) {
    return BlocProvider(
      create: (context) => injector<NotificationListCubit>()..loadNotifications(),
      child: const NotificationPortraitView(),
    );
  }
}
