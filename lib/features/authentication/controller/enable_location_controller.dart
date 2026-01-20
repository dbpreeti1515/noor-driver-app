import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';

class LocationAccessController extends GetxController {
  final RxBool isLoading = false.obs;

  @visibleForTesting
  Future<bool> isLocationServiceEnabled() {
    return Geolocator.isLocationServiceEnabled();
  }

  @visibleForTesting
  Future<PermissionStatus> requestPermission() {
    return Permission.location.request();
  }

  @visibleForTesting
  void showToast(String msg) {
    Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
  }

  @visibleForTesting
  void goRoute(BuildContext context, String route) {
    context.go(route);
  }

  @visibleForTesting
  Future<bool> openSettings() {
    return openAppSettings();
  }

  Future<void> requestLocationPermission(BuildContext context) async {
    try {
      isLoading.value = true;

      final serviceEnabled = await isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (context.mounted) {
          showToast(L10n.tr.enableLocation);
        }
        isLoading.value = false;
        return;
      }

      final status = await requestPermission();

      if (status.isGranted) {
        if (context.mounted) {
          goRoute(context, AppRoutes.accountVerification);
        }
      } else if (status.isPermanentlyDenied) {
        if (context.mounted) {
          showToast(L10n.tr.enableLocationPermissionFromSettings);
        }
        await openSettings();
      } else {
        if (context.mounted) {
          showToast(L10n.tr.locationPermissionRequired);
        }
      }
    } catch (e) {
      debugPrint('Error requesting location permission: $e');
      if (context.mounted) {
        showToast(L10n.tr.failedToRequestLocationPermission);
      }
    } finally {
      isLoading.value = false;
    }
  }
}
