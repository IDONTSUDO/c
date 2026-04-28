import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:pay/core/service/navigation_service.dart';
import 'package:pay/features/main/main_cubit.dart';
import 'package:pay/features/onboarding/onboarding_cubit.dart';
import 'package:pay/features/paywall/paywall_cubit.dart';
import 'package:pay/features/paywall/paywall_local_storage_repository.dart';

final GetIt locator = GetIt.instance;

void _setupDependency() {
  locator
    ..registerLazySingleton(() => NavigationService())
    ..registerSingleton(PayWallLocalStorageRepisotory())
    ..registerFactory(() => MainCubit(navigationService: locator()))
    ..registerFactory(
      () => OnboardingCubit(
        payWallLocalStorageRepisotory: locator(),
        navigationService: locator(),
      ),
    )
    ..registerFactory(
      () => PayWallCubit(
        payWallLocalStorageRepisotory: locator(),
        navigationService: locator(),
      ),
    );
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<bool> setupLocator() async {
  await locator.reset();
  _setupDependency();
  return true;
}
