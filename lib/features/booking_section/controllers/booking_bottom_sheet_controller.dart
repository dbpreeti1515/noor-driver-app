import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum BookingStage {
  arrivedAtPickup,
  pickupDocsAttached,
  verifyPickUpOtp,
  selectDropDetail,
  arrivedAtDrop,
  dropDocsAttached,
  verifyDropOtp,
  tripCompleted,
}

class DropPoint {
  final String address;
  final String name;
  final String date;
  final String phone;
  final String time;

  DropPoint({
    required this.address,
    required this.name,
    required this.date,
    required this.phone,
    required this.time,
  });
}

class BookingBottomSheetController extends GetxController {
  Rx<BookingStage> stage = BookingStage.arrivedAtPickup.obs;

  RxBool hasError = false.obs;
  TextEditingController otpController = TextEditingController();

  RxInt selectedDropIndex = (-1).obs;
  RxBool isDropSelected = false.obs;

  final RxList<DropPoint> remainingDropPoints =
      <DropPoint>[
        DropPoint(
          address: "4517 Washington Ave. Manchester, Kentucky 39495",
          name: "Archit Barman",
          date: "26/08/2025",
          phone: "987 987 9876",
          time: "12:30pm",
        ),
        DropPoint(
          address: "8734 Preston Rd. Inglewood, Maine 98380",
          name: "Shivam Das",
          date: "26/08/2025",
          phone: "878 787 7878",
          time: "3:00pm",
        ),
      ].obs;

  DropPoint? currentDropPoint;

  void selectDrop(int index) {
    selectedDropIndex.value = index;
    isDropSelected.value = true;
    currentDropPoint = remainingDropPoints[index];
  }

  void nextStage() {
    switch (stage.value) {
      case BookingStage.arrivedAtPickup:
        stage.value = BookingStage.pickupDocsAttached;
        break;

      case BookingStage.pickupDocsAttached:
        stage.value = BookingStage.verifyPickUpOtp;
        break;

      case BookingStage.verifyPickUpOtp:
        stage.value = BookingStage.selectDropDetail;
        break;

      case BookingStage.selectDropDetail:
        if (selectedDropIndex.value != -1) {
          stage.value = BookingStage.arrivedAtDrop;
        }
        break;

      case BookingStage.arrivedAtDrop:
        stage.value = BookingStage.dropDocsAttached;
        break;

      case BookingStage.dropDocsAttached:
        stage.value = BookingStage.verifyDropOtp;
        break;

      case BookingStage.verifyDropOtp:
        // Remove the current drop point from the remaining list
        if (selectedDropIndex.value >= 0 &&
            selectedDropIndex.value < remainingDropPoints.length) {
          remainingDropPoints.removeAt(selectedDropIndex.value);
        }
        selectedDropIndex.value = -1;
        isDropSelected.value = false;
        currentDropPoint = null;

        if (remainingDropPoints.isNotEmpty) {
          stage.value = BookingStage.selectDropDetail;
        } else {
          stage.value = BookingStage.tripCompleted;
        }
        break;

      case BookingStage.tripCompleted:
        break;
    }
  }

  @override
  void onClose() {
    otpController.dispose();
    super.onClose();
  }
}
