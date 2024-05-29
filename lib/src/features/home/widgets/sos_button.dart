import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:pulsator/pulsator.dart';
import '../cubit/sos_cubit.dart';
import '../cubit/sos_state.dart';
import 'confirm_dialog.dart';

class SosButton extends StatefulWidget {
  final SosCubit _controller;
  const SosButton({super.key, required SosCubit controller}) : _controller = controller;

  @override
  State<SosButton> createState() => _SosButtonState();
}

class _SosButtonState extends State<SosButton> with TickerProviderStateMixin {
  AnimationController? _animatedController;

  @override
  void initState() {
    _animatedController = AnimationController(vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SosCubit, SosState>(
      bloc: context.get(),
      builder: (context, state) {
        if (state is DistressOnState) {
          _animatedController?.fling();
        } else {
          _animatedController?.stop();
          _animatedController?.reset();
        }
        return Pulsator(
          onCreated: (controller) {
            _animatedController = controller;
          },
          style: const PulseStyle(color: Colors.red),
          count: state is DistressOnState ? 10 : 1,
          autoStart: false,
          child: SizedBox(
            width: 150,
            height: 150,
            child: RawMaterialButton(
              fillColor: Colors.red,
              shape: const CircleBorder(),
              child: const Text(
                'SOS',
                style: TextStyle(color: Colors.white, fontSize: 30),
              ),
              onPressed: () async {
                if (state is DistressOnState) {
                  widget._controller.deactiveSos();
                } else {
                  final response = await showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) => const ConfirmDialog(),
                  );

                  if (response == true) {
                    widget._controller.activateSos();
                  }
                }
              },
            ),
          ),
        );
      },
    );
  }
}
