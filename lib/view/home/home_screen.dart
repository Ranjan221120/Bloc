import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../environment/env_config.dart';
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
      padding: const EdgeInsets.only(left: 16.0),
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
    return Container(
      decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15), topRight: Radius.circular(15))),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.2,
            crossAxisSpacing: 30,
            mainAxisSpacing: 15),
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        itemCount: 5,
        itemBuilder: (context, index) {
          return Container(
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(20))));
        },
      ),
    );
  }

  switchWidget() {
    return BlocBuilder<SwitchBloc, SwitchState>(
      builder: (context, state) {
        return Switch(
          value: state.isSwitch ?? false,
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
}
