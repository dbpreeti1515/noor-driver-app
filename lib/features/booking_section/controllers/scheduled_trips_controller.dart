import 'dart:developer';

import 'package:get/get.dart';
import 'package:seer_app_driver_side/data/models/trip_model.dart';
import 'package:seer_app_driver_side/data/repositories/bookings_repository.dart';
import 'package:seer_app_driver_side/utils/ApiConstants/api_constants.dart';

class ScheduledTripsController extends GetxController {
  final BookingsRepository _repository = BookingsRepository();

  final RxList<TripModel> trips = <TripModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchScheduledTrips();
  }

  Future<void> fetchScheduledTrips() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final response = await _repository.getBookings(
        ApiConstants.endPoints.scheduledTripsEndpoint,
      );

      if (response.status.name == 'success') {
        final data = response.data;
        if (data != null) {
          List<dynamic> list = [];
          if (data is List) {
            list = data;
          } else if (data is Map && data['trips'] != null) {
            list = data['trips'] as List;
          } else if (data is Map && data['data'] != null) {
            list = data['data'] as List;
          }

          trips.value =
              list
                  .map((e) => TripModel.fromJson(e as Map<String, dynamic>))
                  .toList();
        } else {
          trips.value = [];
        }
      } else {
        errorMessage.value = response.message;
      }
    } catch (e) {
      errorMessage.value = e.toString();
      log('❌ ScheduledTripsController: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
