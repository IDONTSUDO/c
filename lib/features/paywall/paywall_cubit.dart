import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pay/core/service/navigation_service.dart';
import 'package:pay/features/onboarding/onboarding_screen.dart';
import 'package:pay/features/paywall/paywall_local_storage_repository.dart';
import 'package:pay/features/paywall/paywall_state.dart';

class PayWallCubit extends Cubit<PayWallState> {
  final PayWallLocalStorageRepisotory payWallLocalStorageRepisotory;
  final NavigationService navigationService;
  PayWallCubit({
    required this.navigationService,
    required this.payWallLocalStorageRepisotory,
  }) : super(PayWallState());
  void onPressPay(BuildContext context) {
    payWallLocalStorageRepisotory.payment(true);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Подписка оформлена')));
  }

  void onPressOnBoargingScreen() {
    navigationService.navigateTo(OnBoardingScreen.path);
  }
}
