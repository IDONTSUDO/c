import 'package:flutter/material.dart';
import 'package:pay/core/ui/injectable_state.dart';
import 'package:pay/features/onboarding/onboarding_cubit.dart';
import 'package:pay/features/onboarding/onboarding_state.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});
  static String path = '/';
  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState
    extends
        InjectableState<OnBoardingScreen, OnboardingCubit, OnboardingState> {
  @override
  Widget builder(BuildContext context, OnboardingState state) => Material(
    child: Column(
      children: [
        Text('OnBoardingScreen', style: TextStyle(fontSize: 30)),
        Text('Любой простой текст'),
        TextButton(
          onPressed: () => cubit.onPressContinue(context),
          child: Text('«Продолжить»'),
        ),
      ],
    ),
  );
}
