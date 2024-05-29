import 'package:flutter/material.dart';
import 'package:sos_project/src/features/home/user_config/user_module.dart';
import 'cubit/sos_cubit.dart';
import 'widgets/alarm_button.dart';
import 'widgets/map_button.dart';
import 'widgets/sos_button.dart';
import 'widgets/torch_button.dart';

class HomePage extends StatelessWidget {
  final SosCubit controller;
  const HomePage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton.filled(
          onPressed: () {
            showModalBottomSheet(
              showDragHandle: true,
              isScrollControlled: true,
              constraints: BoxConstraints.expand(height: MediaQuery.sizeOf(context).height * .7),
              context: context,
              builder: (context) => const UserModule(),
            );
          },
          icon: const Icon(Icons.person, color: Colors.white),
        ),
      ),
      body: Column(
        children: [
          Expanded(child: SosButton(controller: controller)),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AlarmButton(),
              TorchButton(),
              MapButton(),
            ],
          ),
        ],
      ),
    );
  }
}
