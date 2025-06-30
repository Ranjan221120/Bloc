import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'custom_button.dart';

class ExceptionWidget extends StatelessWidget {
  final IconData icon;
  final Color? iconColor,btnColor;
  final double iconSize;
  final String exceptionMsg,btnTitle;
  final VoidCallback? onPress;
  const ExceptionWidget(
      {super.key,
      required this.exceptionMsg,
      required this.icon,
      this.iconSize=50.0,
      this.onPress,
        this.btnColor,
      this.btnTitle="Retry",
      this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 15,
      children: [
        Icon(
          icon,
          color: iconColor,
          size: iconSize,
        ),
        Text(
          exceptionMsg,
          style: TextStyle(color: AppColors.blueGray, fontSize: 16),
          textAlign: TextAlign.center,
        ),
        CustomButton(
          btnColor: btnColor??AppColors.buttonColor,
          title: btnTitle,
          onPress:onPress??(){},
        )
      ],
    );
  }
}
