import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'loading_widget.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final VoidCallback onPress;
  final bool loading;
  final Color? btnColor;
  final double? btnHeight,borderRadius,elevation;

  const CustomButton({
    super.key,
    required this.title,
    required this.onPress,
    this.loading=false,
    this.btnColor,
    this.btnHeight,
    this.borderRadius,
    this.elevation,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: btnHeight,
      child: ElevatedButton(
          onPressed: onPress,
          style: ButtonStyle(
            elevation: WidgetStatePropertyAll(elevation),
            backgroundColor: WidgetStatePropertyAll(btnColor??AppColors.buttonColor),
            shape: WidgetStatePropertyAll(RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(borderRadius??10.0))
            ))
          ),
          child: loading?
          LoadingWidget(loadingColor: Colors.white,):
          Text(title,style: TextStyle(color: Colors.white),)
      ),
    );
  }
}
