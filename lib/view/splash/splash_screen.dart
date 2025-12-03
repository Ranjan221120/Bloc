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
              icon: Icons.hexagon,
              iconColor: AppColors.buttonColor,
              iconSize: 150,
              btnTitle:"Splash Screen",
            ),
        ],
      ),
    ));
  }
}
