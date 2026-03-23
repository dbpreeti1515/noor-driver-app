import 'dart:async';
import 'dart:developer';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';

class BookingMapScreenController extends GetxController {
  // ********************* Initializations *********************
  final apiKey = dotenv.env['GOOGLE_MAPS_API_KEY'];
  final Rx<GoogleMapController?> mapController = Rx<GoogleMapController?>(null);
  final RxDouble zoom = 14.0.obs;

  // ********************* Variables *********************
  final RxBool isLocationGranted = false.obs;
  static const LatLng _fallbackLocation = LatLng(22.7196, 75.8577);
  final Rx<LatLng> currentLocation = _fallbackLocation.obs;

  final RxSet<Polyline> polylines = <Polyline>{}.obs;
  final RxSet<Marker> markers = <Marker>{}.obs;

  CameraPosition get initialPosition =>
      CameraPosition(target: currentLocation.value, zoom: zoom.value);

  @override
  void onInit() {
    super.onInit();
    requestLocationPermission();
  }

  void onMapCreated(GoogleMapController controller) {
    mapController.value = controller;
    _setStaticMarkersAndRoute();
  }

  void onCameraMove(CameraPosition position) {
    zoom.value = position.zoom;
  }

  void _setStaticMarkersAndRoute() {
    // Define points near current location
    final lat = currentLocation.value.latitude;
    final lng = currentLocation.value.longitude;

    final LatLng drop1 = LatLng(lat + 0.010, lng + 0.010);
    final LatLng drop2 = LatLng(lat + 0.015, lng + 0.015);

    drawMultiPointRoute([currentLocation.value, drop1, drop2]);
  }

  Future<void> requestLocationPermission() async {
    final status = await Permission.location.request();
    if (status.isGranted) {
      isLocationGranted.value = true;
      await getCurrentLocation();
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
    }
  }

  Future<void> getCurrentLocation() async {
    try {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      currentLocation.value = LatLng(position.latitude, position.longitude);
    } catch (e) {
      log("Error getting location, using fallback: $e");
      currentLocation.value = _fallbackLocation;
    } finally {
      mapController.value?.animateCamera(
        CameraUpdate.newLatLngZoom(currentLocation.value, 14),
      );
    }
  }

  Future<void> drawMultiPointRoute(List<LatLng> points) async {
    if (apiKey == null || apiKey!.isEmpty) {
      log("❌ Error: Google Maps API Key is missing");
      return;
    }

    final polylinePoints = PolylinePoints(apiKey: apiKey!);
    List<LatLng> totalRouteCoords = [];

    markers.clear();
    for (int i = 0; i < points.length; i++) {
      BitmapDescriptor icon;
      String title;
      if (i == 0) {
        icon = BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue);
        title = "Current Location";
      } else if (i == 1) {
        icon = BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed);
        title = "Pickup Location";
      } else {
        icon = BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed);
        title = "Drop-off ${i - 1}";
      }

      markers.add(
        Marker(
          markerId: MarkerId('point_$i'),
          position: points[i],
          icon: icon,
          infoWindow: InfoWindow(title: title),
        ),
      );
    }

    for (int i = 0; i < points.length - 1; i++) {
      final request = PolylineRequest(
        origin: PointLatLng(points[i].latitude, points[i].longitude),
        destination: PointLatLng(
          points[i + 1].latitude,
          points[i + 1].longitude,
        ),
        mode: TravelMode.driving,
      );

      final result = await polylinePoints.getRouteBetweenCoordinates(
        request: request,
      );

      if (result.points.isNotEmpty) {
        totalRouteCoords.addAll(
          result.points.map((e) => LatLng(e.latitude, e.longitude)),
        );
      }
    }

    if (totalRouteCoords.isNotEmpty) {
      polylines.clear();
      polylines.add(
        Polyline(
          polylineId: const PolylineId("route"),
          points: totalRouteCoords,
          color: AppColor.buttonColor,
          width: 5,
        ),
      );

      mapController.value?.animateCamera(
        CameraUpdate.newLatLngBounds(
          _boundsFromLatLngList(totalRouteCoords),
          50,
        ),
      );
    }
  }

  /// Utility to create bounds around route
  LatLngBounds _boundsFromLatLngList(List<LatLng> list) {
    double x0 = list.first.latitude;
    double x1 = list.first.latitude;
    double y0 = list.first.longitude;
    double y1 = list.first.longitude;

    for (LatLng latLng in list) {
      if (latLng.latitude > x1) x1 = latLng.latitude;
      if (latLng.latitude < x0) x0 = latLng.latitude;
      if (latLng.longitude > y1) y1 = latLng.longitude;
      if (latLng.longitude < y0) y0 = latLng.longitude;
    }

    return LatLngBounds(northeast: LatLng(x1, y1), southwest: LatLng(x0, y0));
  }
}
