import 'package:flutter/material.dart';
import 'package:sos_project/src/features/home/map/map_module.dart';

class MapButton extends StatefulWidget {
  const MapButton({super.key});

  @override
  State<MapButton> createState() => _MapButtonState();
}

class _MapButtonState extends State<MapButton> {
  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.small(
      heroTag: 'mat_button',
      onPressed: () => showModalBottomSheet(
        showDragHandle: true,
        context: context,
        builder: (context) => const MapModule(),
      ),
      child: const Icon(Icons.flood_outlined),
    );
  }
}
