import 'dart:async';

import 'package:flutter/cupertino.dart';

import '../config/Routes/routes_name.dart';

class SplashServices{

  void isLogin(BuildContext context){
      Timer(Duration(seconds: 3),() => Navigator.pushNamedAndRemoveUntil(context, RoutesName.loginScreen, (route) => false,));
  }
}