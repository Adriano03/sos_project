import 'dart:developer';

import 'package:geolocator/geolocator.dart';

class LocatorService {
  bool serviceEnabled = false;
  Position? position;

  Future<void> getLocation() async {
    position = await Geolocator.getCurrentPosition();
  }

  Future<void> init() async {
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Localização não habilitada');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      log('Permissão negada');
      return Future.error('Permissão negada');
    }

    if (permission == LocationPermission.deniedForever) {
      log('Permissão negada permanentemente');
      return Future.error('Permissão negada permanentemente');
    }

    await getLocation();
  }
}
