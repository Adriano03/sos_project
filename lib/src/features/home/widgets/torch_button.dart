import 'package:flutter/material.dart';
import 'package:torch_controller/torch_controller.dart';

class TorchButton extends StatefulWidget {
  const TorchButton({super.key});

  @override
  State<TorchButton> createState() => _TorchButtonState();
}

class _TorchButtonState extends State<TorchButton> {
  bool enabled = false;
  final controller = TorchController();

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.small(
      heroTag: 'torch_button',
      backgroundColor: enabled ? Colors.yellow : Colors.black,
      onPressed: () {
        setState(() {
          enabled = !enabled;
          controller.toggle();
        });
      },
      child: Icon(Icons.lightbulb, color: enabled ? Colors.black : Colors.white),
    );
  }
}
