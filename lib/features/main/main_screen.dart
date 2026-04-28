import 'package:flutter/material.dart';
import 'package:pay/core/ui/injectable_state.dart';
import 'package:pay/features/main/main_cubit.dart';
import 'package:pay/features/main/main_state.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  static String path = '/main/screen';
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState
    extends InjectableState<MainScreen, MainCubit, MainState> {
  @override
  Widget builder(BuildContext context, MainState state) {
    return Material(
      child: Column(
        children: [
          Text('MainScreen', style: TextStyle(fontSize: 30)),
          Expanded(
            child: state.data == null
                ? const Text('Loading...')
                : ListView.builder(
                    itemCount: state.data!.length,
                    itemBuilder: (context, index) {
                      return Text(state.data![index].toString());
                    },
                  ),
          ),
          TextButton(
            onPressed: () => cubit.onPressPaywall(context),
            child: Text('Paywall'),
          ),
        ],
      ),
    );
  }
}
