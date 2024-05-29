import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:sos_project/src/features/splash/cubit/splash_cubit.dart';
import 'package:sos_project/src/features/splash/cubit/splash_state.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.get<SplashCubit>().login();
    });
    return BlocListener<SplashCubit, SplashState>(
      bloc: context.get(),
      listener: (context, state) {
        log(state.toString());
        if (state is SplashErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.error)));
        }
        if (state is SplashLoggedState) {
          Navigator.of(context).pushReplacementNamed('/home');
        }
      },
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text('AJUDA EMERGENCIAL'),
              Image.asset(
                'assets/images/splash_image.png',
                width: 150,
              ),
              const CircularProgressIndicator.adaptive()
            ],
          ),
        ),
      ),
    );
  }
}
