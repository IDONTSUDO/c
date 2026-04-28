import 'package:flutter/material.dart';
import 'package:pay/core/ui/injectable_state.dart';
import 'package:pay/features/paywall/paywall_cubit.dart';
import 'package:pay/features/paywall/paywall_state.dart';

class PayWallScreen extends StatefulWidget {
  const PayWallScreen({super.key});
  static String path = '/pay/wall/screen';

  @override
  State<PayWallScreen> createState() => _PayWallScreenState();
}

class _PayWallScreenState
    extends InjectableState<PayWallScreen, PayWallCubit, PayWallState> {
  @override
  Widget builder(BuildContext context, PayWallState state) => Scaffold(
    body: Material(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('PayWallScreen', style: TextStyle(fontSize: 30)),
          Text('Месяц / Год'),
          TextButton(
            onPressed: () => cubit.onPressPay(context),
            child: Text('«Продолжить»'),
          ),
          TextButton(
            onPressed: () => cubit.onPressOnBoargingScreen(),
            child: Text('On boarging screen'),
          ),
        ],
      ),
    ),
  );
}
