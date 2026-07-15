// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../data/data_source/auth/auth_remote_data_source.dart' as _i573;
import '../../data/data_source/currency/currency_remote_data_source.dart'
    as _i808;
import '../../data/data_source/database/database.dart' as _i717;
import '../../data/data_source/user/user_remote_data_source.dart' as _i875;
import '../../data/repository_impl/auth/auth_repository_impl.dart' as _i747;
import '../../data/repository_impl/currency/currency_repository_impl.dart'
    as _i591;
import '../../data/repository_impl/settings/settings_repository_impl.dart'
    as _i570;
import '../../data/repository_impl/subscription/subscription_repository_impl.dart'
    as _i97;
import '../../data/repository_impl/user/user_repository_impl.dart' as _i339;
import '../../domain/repository/auth/auth_repository.dart' as _i912;
import '../../domain/repository/currency/currency_repository.dart' as _i910;
import '../../domain/repository/settings/settings_repository.dart' as _i55;
import '../../domain/repository/subscription/subscription_repository.dart'
    as _i899;
import '../../domain/repository/user/user_repository.dart' as _i183;
import '../../domain/use_cases/auth/login_use_case.dart' as _i40;
import '../../domain/use_cases/currency/get_exchange_rates_use_case.dart'
    as _i1044;
import '../../domain/use_cases/settings/get_settings_use_case.dart' as _i393;
import '../../domain/use_cases/settings/update_settings_use_case.dart' as _i449;
import '../../domain/use_cases/subscription/delete_subscription_use_case.dart'
    as _i263;
import '../../domain/use_cases/subscription/get_subscriptions_use_case.dart'
    as _i397;
import '../../domain/use_cases/subscription/save_subscription_use_case.dart'
    as _i376;
import '../../domain/use_cases/subscription/seed_data_use_case.dart' as _i433;
import '../../domain/use_cases/user/get_user_list_use_case.dart' as _i596;
import '../../presentation/screen/add_subscription/cubits/add_subscription_cubit.dart'
    as _i875;
import '../../presentation/screen/home/cubits/subscription_cubit.dart' as _i740;
import '../../presentation/screen/home/cubits/user_cubit.dart' as _i164;
import '../../presentation/screen/notifications/cubits/notification_list_cubit.dart'
    as _i57;
import '../../presentation/screen/onboarding/cubits/onboarding_cubit.dart'
    as _i94;
import '../../presentation/screen/settings/cubits/settings_cubit.dart' as _i147;
import '../../presentation/screen/subscription_details/cubits/subscription_details_cubit.dart'
    as _i689;
import '../../presentation/screen/subscription_list/cubits/subscription_list_cubit.dart'
    as _i451;
import '../helper/notification_helper.dart' as _i139;
import '../services/notification_service.dart' as _i941;
import 'module.dart' as _i946;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final networkModule = _$NetworkModule();
    gh.factory<_i57.NotificationListCubit>(() => _i57.NotificationListCubit());
    gh.singleton<_i941.AppNotificationService>(
      () => _i941.AppNotificationService(),
    );
    await gh.lazySingletonAsync<_i139.NotificationHelper>(
      () => _i139.NotificationHelper.create(),
      preResolve: true,
    );
    await gh.lazySingletonAsync<_i717.Database>(
      () => _i717.Database.create(),
      preResolve: true,
    );
    gh.singleton<_i361.Dio>(
      () => networkModule.unAuthenticatedDio,
      instanceName: 'unauthenticated',
    );
    gh.singleton<_i912.AuthRepository>(() => _i747.AuthRepositoryImpl());
    gh.lazySingleton<_i808.CurrencyRemoteDataSource>(
      () => _i808.CurrencyRemoteDataSource(
        gh<_i361.Dio>(instanceName: 'unauthenticated'),
      ),
    );
    gh.singleton<_i55.SettingsRepository>(
      () => _i570.SettingsRepositoryImpl(gh<_i717.Database>()),
    );
    gh.singleton<_i899.SubscriptionRepository>(
      () => _i97.SubscriptionRepositoryImpl(gh<_i717.Database>()),
    );
    gh.singleton<_i40.LoginUseCase>(
      () => _i40.LoginUseCase(gh<_i912.AuthRepository>()),
    );
    gh.singleton<_i361.Dio>(
      () => networkModule.authenticatedDio,
      instanceName: 'authenticated',
    );
    gh.singleton<_i263.DeleteSubscriptionUseCase>(
      () => _i263.DeleteSubscriptionUseCase(gh<_i899.SubscriptionRepository>()),
    );
    gh.singleton<_i397.GetSubscriptionsUseCase>(
      () => _i397.GetSubscriptionsUseCase(gh<_i899.SubscriptionRepository>()),
    );
    gh.singleton<_i376.SaveSubscriptionUseCase>(
      () => _i376.SaveSubscriptionUseCase(gh<_i899.SubscriptionRepository>()),
    );
    gh.singleton<_i433.SeedDataUseCase>(
      () => _i433.SeedDataUseCase(gh<_i899.SubscriptionRepository>()),
    );
    gh.singleton<_i573.AuthRemoteDataSource>(
      () => _i573.AuthRemoteDataSource(
        gh<_i361.Dio>(instanceName: 'unauthenticated'),
      ),
    );
    gh.singleton<_i875.UserRemoteDataSource>(
      () => _i875.UserRemoteDataSource(
        gh<_i361.Dio>(instanceName: 'unauthenticated'),
      ),
    );
    gh.singleton<_i183.UserRepository>(
      () => _i339.UserRepositoryImpl(gh<_i875.UserRemoteDataSource>()),
    );
    gh.singleton<_i393.GetSettingsUseCase>(
      () => _i393.GetSettingsUseCase(gh<_i55.SettingsRepository>()),
    );
    gh.singleton<_i449.UpdateSettingsUseCase>(
      () => _i449.UpdateSettingsUseCase(gh<_i55.SettingsRepository>()),
    );
    gh.singleton<_i910.CurrencyRepository>(
      () => _i591.CurrencyRepositoryImpl(gh<_i808.CurrencyRemoteDataSource>()),
    );
    gh.singleton<_i596.GetUserListUseCase>(
      () => _i596.GetUserListUseCase(gh<_i183.UserRepository>()),
    );
    gh.factory<_i689.SubscriptionDetailsCubit>(
      () => _i689.SubscriptionDetailsCubit(
        gh<_i899.SubscriptionRepository>(),
        gh<_i263.DeleteSubscriptionUseCase>(),
      ),
    );
    gh.factory<_i875.AddSubscriptionCubit>(
      () => _i875.AddSubscriptionCubit(
        gh<_i376.SaveSubscriptionUseCase>(),
        gh<_i393.GetSettingsUseCase>(),
      ),
    );
    gh.factory<_i94.OnboardingCubit>(
      () => _i94.OnboardingCubit(
        gh<_i393.GetSettingsUseCase>(),
        gh<_i449.UpdateSettingsUseCase>(),
      ),
    );
    gh.factory<_i147.SettingsCubit>(
      () => _i147.SettingsCubit(
        gh<_i393.GetSettingsUseCase>(),
        gh<_i449.UpdateSettingsUseCase>(),
      ),
    );
    gh.factory<_i451.SubscriptionListCubit>(
      () => _i451.SubscriptionListCubit(
        gh<_i397.GetSubscriptionsUseCase>(),
        gh<_i263.DeleteSubscriptionUseCase>(),
      ),
    );
    gh.singleton<_i1044.GetExchangeRatesUseCase>(
      () => _i1044.GetExchangeRatesUseCase(gh<_i910.CurrencyRepository>()),
    );
    gh.factory<_i164.UserCubit>(
      () => _i164.UserCubit(gh<_i596.GetUserListUseCase>()),
    );
    gh.factory<_i740.SubscriptionCubit>(
      () => _i740.SubscriptionCubit(
        gh<_i397.GetSubscriptionsUseCase>(),
        gh<_i263.DeleteSubscriptionUseCase>(),
        gh<_i1044.GetExchangeRatesUseCase>(),
        gh<_i393.GetSettingsUseCase>(),
        gh<_i941.AppNotificationService>(),
      ),
    );
    return this;
  }
}

class _$NetworkModule extends _i946.NetworkModule {}
