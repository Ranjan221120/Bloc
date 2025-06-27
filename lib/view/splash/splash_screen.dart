import 'package:bloc_architecture/view/splash/bloc/splash_bloc.dart';
import 'package:bloc_architecture/view/splash/bloc/splash_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../config/component/app_colors.dart';
import '../../config/component/exception_widget.dart';
import '../../services/splash_services.dart';
import 'bloc/splash_event.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  var splashScreen = SplashServices();

  @override
  void initState() {
    splashScreen.isLogin(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
              ExceptionWidget(
              exceptionMsg: "Splash Screen",
              icon: Icons.smart_display_rounded,
              iconColor: AppColors.red,
              iconSize: 70,
              btnTitle: "Splash Screen",
              btnColor: AppColors.blueAccent,
                onPress: () {
                  context.read<SplashBloc>().add(SplashButtonClick());
                },
            ),
        ],
      ),
    ));
  }
}
