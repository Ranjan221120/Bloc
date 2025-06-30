import 'package:flutter/material.dart';

import '../../config/component/app_colors.dart';
import '../../config/component/exception_widget.dart';
import '../../services/splash_services.dart';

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
            ),
        ],
      ),
    ));
  }
}
