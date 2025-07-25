import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:permission_handler/permission_handler.dart';

class BookingMapScreenController extends GetxController {
  Rx<GoogleMapController?> mapController = Rx<GoogleMapController?>(null);
  RxBool isLocationGranted = false.obs;

  final CameraPosition initialPosition = const CameraPosition(
    target: LatLng(46.5, -119.5), // // Centered on southeast Washington
    zoom: 7.8,
  );

  void onMapCreated(GoogleMapController controller) {
    mapController.value = controller;
  }

  Future<void> requestLocationPermission() async {
    final status = await Permission.location.request();
    if (status.isGranted) {
      isLocationGranted.value = true;
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
    }
  }

  @override
  void onInit() {
    super.onInit();
    requestLocationPermission();
  }
}
