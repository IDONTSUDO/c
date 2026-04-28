import 'package:flutter/material.dart';
import 'package:pay/core/di/locator.dart';
import 'package:pay/core/service/navigation_service.dart';
import 'package:pay/features/main/main_screen.dart';
import 'package:pay/features/onboarding/onboarding_screen.dart';
import 'package:pay/features/paywall/paywall_screen.dart';
import 'package:url_strategy/url_strategy.dart'; //

void main() async {
  setPathUrlStrategy();
  await setupLocator();

  runApp(
    Material(
      child: MaterialApp(
        navigatorKey: locator<NavigationService>().navigatorKey,
        initialRoute: OnBoardingScreen.path,
        routes: {
          PayWallScreen.path: (context) => const PayWallScreen(),
          OnBoardingScreen.path: (context) => const OnBoardingScreen(),
          MainScreen.path: (context) => MainScreen(),
        },
      ),
    ),
  );
}
