import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../config/component/app_colors.dart';
import '../../environment/env_config.dart';
import '../imagePicker/bloc/image_bloc.dart';
import '../imagePicker/bloc/image_event.dart';
import '../imagePicker/bloc/image_state.dart';
import '../imagePicker/image_picker_widget.dart';
import 'bloc/switchBloc/switch_bloc.dart';
import 'bloc/switchBloc/switch_event.dart';
import 'bloc/switchBloc/switch_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.black,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 50,
            ),
            profile(),
            SizedBox(
              height: 20,
            ),
            Flexible(child: homeWidgets())
          ],
        ),
      ),
    );
  }

  profile() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        spacing: 10,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: Colors.white,
            child: Icon(
              Icons.person,
              color: Colors.black,
              size: 30,
            ),
          ),
          Text(
            "Hi, ${EnvConfig.envName}",
            style: TextStyle(
                color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Spacer(),
          switchWidget()
        ],
      ),
    );
  }

  homeWidgets() {
    return BlocBuilder<SwitchBloc, SwitchState>(
      buildWhen: (previous, current) => previous.slider != current.slider,
      builder: (context, state) {
        debugPrint("Slider");
        return Container(
          padding: EdgeInsets.only(top: 30),
          decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 1.0 - state.slider),
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30), topRight: Radius.circular(30))),
          child: Column(children: [
            Slider(
              value: state.slider,
              onChanged: (value) {
                context.read<SwitchBloc>().add(SliderEvent(slider: value));
              },
            ),
            SizedBox(
              height: 20,
            ),
/*                Flexible(child: gridList(state.slider)),
                SizedBox(height: 20,),*/
            BlocBuilder<ImageBloc, ImagePickerState>(
                buildWhen: (previous, current)=>(previous.cameraFile!=current.cameraFile || previous.galleryFile!=current.galleryFile),
                builder: (context, state) {
                  debugPrint("Camera and Gallery");
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ImageCapture(
                    icon: Icons.camera_alt,
                    imgSize: 150,
                    iconSize: 50,
                    iconColor: Colors.white,
                    onTap: () {
                      context.read<ImageBloc>().add(CameraImage());
                    },
                    path: state.cameraFile?.path.toString(),
                  ),
                  ImageCapture(
                    icon: Icons.browse_gallery,
                    imgSize: 150,
                    iconSize: 50,
                    iconColor: Colors.white,
                    onTap:() {
                      context.read<ImageBloc>().add(GalleryImage());
                    },
                    path: state.galleryFile?.path.toString(),
                    backgroundColor: AppColors.buttonColor,
                  )
                ],
              );
            }),
          ]),
        );
      },
    );
  }

  switchWidget() {
    return BlocBuilder<SwitchBloc, SwitchState>(
      buildWhen: (previous, current) => previous.isSwitch != current.isSwitch,
      builder: (context, state) {
        debugPrint("Switch");
        return Switch(
          value: state.isSwitch,
          onChanged: (value) {
            context.read<SwitchBloc>().add(EnableDisableSwitch());
          },
          padding: EdgeInsets.zero,
          activeTrackColor: Colors.lightBlueAccent,
          inactiveTrackColor: Colors.red,
          thumbColor: WidgetStatePropertyAll(Colors.white),
          inactiveThumbColor: Colors.white,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        );
      },
    );
  }

  gridList(double slider) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.2,
          crossAxisSpacing: 30,
          mainAxisSpacing: 15),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemCount: 2,
      itemBuilder: (context, index) {
        return Container(
            decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.all(Radius.circular(20))));
      },
    );
  }
}
