import 'package:flutter/material.dart';

import '../../config/Routes/routes_name.dart';
import '../../config/component/app_colors.dart';
import '../../config/component/exception_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ExceptionWidget(
                exceptionMsg:
                "Login Screen",
                icon: Icons.catching_pokemon,
                iconColor: AppColors.red,
                iconSize: 70,
                btnTitle: "Login Screen",
                onPress: () {
                  Navigator.pushNamedAndRemoveUntil(context, RoutesName.homeScreen, (route) => false,);
                },
              ),
            ],
          ),
        ));
  }
}
