import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'config/Routes/route.dart';
import 'config/Routes/routes_name.dart';
import 'config/utils/image_picker_utils.dart';
import 'environment/env_config.dart';
import 'view/home/bloc/switchBloc/switch_bloc.dart';
import 'view/imagePicker/bloc/image_bloc.dart';

void mainCommon({required Environment env}){
  EnvConfig(env: env);
  EnvConfig.setUpEnv();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create:(context) => SwitchBloc()),
        BlocProvider(create:(context) => ImageBloc(ImagePickerUtils()))
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        initialRoute: RoutesName.splashScreen,
        onGenerateRoute: Routes.generateRoute,
      ),);
  }
}