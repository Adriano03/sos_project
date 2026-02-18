import 'package:firebase_analytics/firebase_analytics.dart';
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
      onPressed: () {
        final analytics = FirebaseAnalytics.instance;
        analytics.logEvent(
          name: 'map_button_pressed',
          parameters: {'map_button_pressed': 'Entrou'},
        );
        showModalBottomSheet(showDragHandle: true, context: context, builder: (context) => const MapModule());
      },
      child: const Icon(Icons.flood_outlined),
    );
  }
}
