import 'dart:io';

import 'package:flutter/material.dart';

import '../../config/component/app_colors.dart';


class ImageCapture extends StatelessWidget {
  final IconData? icon;
  final Color? iconColor, backgroundColor;
  final double? iconSize, imgSize;
  final String? path;
  final VoidCallback? onTap;

  const ImageCapture(
      {super.key,
      this.icon,
      this.path,
      this.iconColor=Colors.black,
      this.iconSize=20,
      this.backgroundColor,
      this.imgSize=50,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: AnimatedContainer(
          curve: Curves.easeInOut,
          duration: Duration(milliseconds: 100),
          width: imgSize,
          height: imgSize,
          color: path != null?Colors.transparent:backgroundColor??AppColors.blueAccent,
          child: path != null?
          Image.file(File(path!),fit: BoxFit.cover,):
          Icon(icon, color: iconColor, size: iconSize),
        ),
      ),
    );
  }
}
