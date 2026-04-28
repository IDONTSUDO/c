import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pay/core/service/navigation_service.dart';
import 'package:pay/features/main/main_state.dart';
import 'package:pay/features/paywall/paywall_screen.dart';

class MainCubit extends Cubit<MainState> {
  MainCubit({required this.navigationService}) : super(MainState()) {
    emit(state.copyWith(data: [1, 2, 3, 4, 5, 6, 7, 8, 9]));
  }
  final NavigationService navigationService;

  void onPressPaywall(BuildContext context) {
    navigationService.navigateTo(PayWallScreen.path);
  }
}
