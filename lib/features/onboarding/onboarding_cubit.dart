import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pay/core/service/navigation_service.dart';
import 'package:pay/features/main/main_screen.dart';
import 'package:pay/features/onboarding/onboarding_state.dart';
import 'package:pay/features/paywall/paywall_local_storage_repository.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit({
    required this.navigationService,
    required this.payWallLocalStorageRepisotory,
  }) : super(OnboardingState()) {
    if (payWallLocalStorageRepisotory.getPaymentStatus()) {
      Future.delayed(Duration(milliseconds: 200)).then((_) {
        navigationService.navigateTo(MainScreen.path);
      });
    }
  }

  final NavigationService navigationService;
  final PayWallLocalStorageRepisotory payWallLocalStorageRepisotory;

  bool isPay() => payWallLocalStorageRepisotory.getPaymentStatus();

  void onPressContinue(BuildContext context) {
    Navigator.pushNamed(context, MainScreen.path);
  }
}
