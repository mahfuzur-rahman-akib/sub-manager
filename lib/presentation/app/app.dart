import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/l10n/l10n.dart';
import 'package:flutter_clean_architecture/presentation/route/app_router.dart';
import 'package:flutter_clean_architecture/presentation/screen/home/cubits/subscription_cubit.dart';
import 'package:flutter_clean_architecture/presentation/theme/base/theme_entity.dart';
import 'package:flutter_clean_architecture/presentation/theme/cubit/app_theme_cubit.dart';
import 'package:flutter_clean_architecture/presentation/theme/cubit/app_theme_state.dart';
import 'package:flutter_clean_architecture/presentation/theme/dark/en_dark_mode.dart';
import 'package:flutter_clean_architecture/presentation/theme/light/en_light_mode.dart';
import 'package:flutter_clean_architecture/presentation/theme/system/system_mode.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/injector/injector.dart';
import '../screen/home/cubits/subscription_cubit.dart';
import '../screen/settings/cubits/settings_cubit.dart';
import '../widgets/widgets.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    final availableThemes = [
      ThemeEntity(SystemMode(), 'System'),
      ThemeEntity(EnLightMode(), 'Light Mode'),
      ThemeEntity(EnDarkMode(), 'Dark Mode'),
    ];
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (ctx) => AppThemeCubit(themeEntities: availableThemes),
        ),
        BlocProvider(
          create: (ctx) => injector<SubscriptionCubit>()..loadSubscriptions(),
        ),
        BlocProvider(create: (ctx) => injector<SettingsCubit>()..load()),
      ],
      child: ScreenUtilInit(
        designSize: Screen.screenSize(context),
        minTextAdapt: true,
        splitScreenMode: true,
        rebuildFactor: (old, data) => old.orientation != data.orientation,
        child: MultiBlocListener(
          listeners: [
            BlocListener<SettingsCubit, SettingsState>(
              listenWhen: (prev, curr) =>
                  prev.settings?.defaultCurrency !=
                  curr.settings?.defaultCurrency,
              listener: (context, state) {
                if (state.settings != null) {
                  context.read<SubscriptionCubit>().updateBaseCurrency(
                    state.settings!.defaultCurrency,
                  );
                }
              },
            ),
            BlocListener<SettingsCubit, SettingsState>(
              listenWhen: (prev, curr) =>
                  prev.settings?.notificationsEnabled !=
                  curr.settings?.notificationsEnabled,
              listener: (context, state) {
                context.read<SubscriptionCubit>().refreshNotifications();
              },
            ),
          ],
          child: BlocBuilder<AppThemeCubit, AppThemeState>(
            builder: (context, state) {
              return MaterialApp.router(
                routerDelegate: _appRouter.delegate(),
                routeInformationParser: _appRouter.defaultRouteParser(),
                theme: state.currentTheme.theme.getAppTheme(
                  orientation: MediaQuery.of(context).orientation,
                ),
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
              );
            },
          ),
        ),
      ),
    );
  }
}
