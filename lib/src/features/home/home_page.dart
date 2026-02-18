import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:sos_project/src/features/home/cubit/sos_state.dart';
import 'package:sos_project/src/features/home/user_config/user_module.dart';
import 'package:torch_controller/torch_controller.dart';
import 'cubit/sos_cubit.dart';
import 'widgets/alarm_button.dart';
import 'widgets/map_button.dart';
import 'widgets/sos_button.dart';
import 'widgets/torch_button.dart';

class HomePage extends StatefulWidget {
  final SosCubit controller;
  const HomePage({super.key, required this.controller});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Timer? timer;
  bool? backgroundColor;
  final torchController = TorchController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SosCubit, SosState>(
      bloc: context.get(),
      listener: (context, state) {
        if (state is DistressOffState) {
          context.get<AudioPlayer>().stop();
          setState(() {
            backgroundColor = null;
            timer?.cancel();
          });
        }
        if (state is DistressOnState) {
          context.get<AudioPlayer>().resume();
          backgroundColor = true;
          timer = Timer.periodic(const Duration(milliseconds: 10), (_) {
            setState(() {
              backgroundColor = switch (backgroundColor) {
                true => false,
                false => true,
                _ => true,
              };
            });
          });
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 50),
        color: switch (backgroundColor) {
          true => Colors.blue.shade900,
          false => Colors.red.shade900,
          _ => Colors.white,
        },
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor:
                backgroundColor != null ? Colors.transparent : Theme.of(context).colorScheme.inversePrimary,
            leading: IconButton.filled(
              onPressed: () {
                final analytics = FirebaseAnalytics.instance;
                analytics.logShare(contentType: 'contentTypeTeste', itemId: 'itemIdTeste', method: 'methodTeste');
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
              Expanded(child: SosButton(controller: widget.controller)),
              const Padding(
                padding: EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AlarmButton(),
                    TorchButton(),
                    MapButton(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
