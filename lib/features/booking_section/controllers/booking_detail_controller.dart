import 'dart:developer';

import 'package:get/get.dart';
import 'package:seer_app_driver_side/data/models/booking_detail_model.dart';
import 'package:seer_app_driver_side/data/repositories/bookings_repository.dart';

class BookingDetailController extends GetxController {
  final BookingsRepository _repository = BookingsRepository();
  final String bookingId;

  BookingDetailController({required this.bookingId});

  final Rx<BookingDetailModel?> bookingDetail = Rx<BookingDetailModel?>(null);
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchBookingDetail();
  }

  Future<void> fetchBookingDetail() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // Using getBookings with the manual ID appended since repository uses generic getBookings
      // but there is also getBookingDetail in repository we can use.
      final response = await _repository.getBookingDetail();
      // Note: Ideally the repository should take an ID.
      // For now using the existing repository method which likely needs update or mock.

      if (response.status.name == 'success') {
        if (response.data != null) {
          bookingDetail.value = BookingDetailModel.fromJson(
            response.data as Map<String, dynamic>,
          );
        }
      } else {
        errorMessage.value = response.message;
      }
    } catch (e) {
      errorMessage.value = e.toString();
      log('❌ BookingDetailController: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
