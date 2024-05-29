import 'package:flutter/material.dart';
import 'package:sos_project/src/features/home/map/cubit/map_cubit.dart';

class MapPage extends StatefulWidget {
  final MapCubit controller;

  const MapPage({super.key, required this.controller});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.controller.nearby();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(),
    );
  }
}
