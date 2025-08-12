import 'package:geolocator/geolocator.dart';

Future<String> getCurrentLocation() async {
  bool serviceEnabled;
  LocationPermission permission;


  serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    return "0.000000, 0.000000"; // fallback
  }


  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
      return "0.000000, 0.000000"; // fallback
    }
  }


  final position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
  return "${position.latitude}, ${position.longitude}";
}
