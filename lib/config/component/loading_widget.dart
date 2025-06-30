import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LoadingWidget extends StatefulWidget {
  final double size;
  final Color loadingColor;
  const LoadingWidget({super.key,this.size=30.0,this.loadingColor=Colors.blue});
  @override
  State<LoadingWidget> createState() => _LoadingWidgetState();
}

class _LoadingWidgetState extends State<LoadingWidget> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.size,
      width: widget.size,
      child: Platform.isIOS ?
      CupertinoActivityIndicator(color: widget.loadingColor)
      :CircularProgressIndicator(color: widget.loadingColor,),
    );
  }
}
