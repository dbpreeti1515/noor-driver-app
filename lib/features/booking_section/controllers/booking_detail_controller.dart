import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../../data/datasources/ApiManager/api_response_handler.dart';
import '../../../../data/repositories/bookings_repository.dart';
import '../../../../utils/routes/route_constant.dart';
import '../models/booking_detail_model.dart';

class BookingDetailController extends GetxController {
  // *************************** Rx Variables ***************************
  final RxBool isLoading = false.obs;
  var bookingDetailData = Rxn<BookingDetailData>();
  var selectedReason = "".obs;
  final commentController = TextEditingController();

  final List<String> reasons = [
    "Accident or Collision",
    "Vehicle Breakdown",
    "Truck Fire or Smoke Detected",
    "Driver Health Issue/Medical Emergency",
    "Road Block/Unsafe Route",
    "Cargo Tampering or Theft Attempt",
    "Fuel Shortage or Refueling Issue",
    "Stopped by Police or Authorities",
  ];

  void selectReason(String reason) {
    selectedReason.value = reason;
  }

  @override
  void onClose() {
    commentController.dispose();
    super.onClose();
  }

  // *************************** Dependencies Injection ***************************
  final BookingsRepository bookingsRepo = BookingsRepository();

  // *************************** Api Call ***************************
  Future<void> getBookingDetail(String id, BuildContext context) async {
    try {
      if (context.mounted) {
        context.pushNamed(RouteConstants.bookingDetailScreen);
      }
      isLoading.value = true;
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        context: context,
        response: await bookingsRepo.getBookingDetail(id),
        onSuccess: (message, response) {
          bookingDetailData.value = BookingDetailData.fromJson(response.data);
        },
      );
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
