import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:sos_project/src/features/home/map/cubit/map_cubit.dart';
import 'package:sos_project/src/features/home/map/widgets/list_users.dart';

class MapPage extends StatefulWidget {
  final MapCubit controller;

  const MapPage({super.key, required this.controller});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  Timer? timer;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.controller.nearby(enableLoading: true);
      timer = Timer.periodic(const Duration(seconds: 20), (_) {
        widget.controller.nearby(enableLoading: false);
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<MapCubit, MapState>(
        bloc: context.get<MapCubit>(),
        builder: (context, state) {
          if (state is MapLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is MapLoaded) {
            return ListUsers(users: state.users);
          } else if (state is MapEmpty) {
            return const Center(child: Text('Ufa, ninguém a ser resgatado'));
          } else if (state is MapError) {
            return const Center(child: Text('Error'));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
