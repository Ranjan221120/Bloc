import 'package:flutter/material.dart';
import '../../view/barrel_route.dart';
import 'routes_name.dart';

class Routes{
  static Route<dynamic> generateRoute(RouteSettings settings){

    switch(settings.name){
      case RoutesName.splashScreen:
        return MaterialPageRoute(builder: (context) => SplashScreen(),);
      case RoutesName.loginScreen:
        return MaterialPageRoute(builder: (context) => LoginScreen(),);
      case RoutesName.homeScreen:
        return MaterialPageRoute(builder: (context) => HomeScreen(),);
      default:
        return MaterialPageRoute(builder: (context) {
          return Scaffold(
            body: Center(child: Text("No Screen Found")),
          );
        },);
    }

  }
}