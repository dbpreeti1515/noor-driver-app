import 'dart:io';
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
  final String orderType;
  final String approximateWeight;
  final String dimensions;
  final String description;

  DropPoint({
    required this.address,
    required this.name,
    required this.date,
    required this.phone,
    required this.time,
    this.orderType = "Liquid Product",
    this.approximateWeight = "40 Kg",
    this.dimensions = "30 X 20 X 10 cm",
    this.description =
        "A stylish and comfortable sofa set featuring high-quality velvet fabric and dense foam cushions.",
  });
}

class BookingBottomSheetController extends GetxController {
  Rx<BookingStage> stage = BookingStage.arrivedAtPickup.obs;

  RxBool hasError = false.obs;
  TextEditingController otpController = TextEditingController();

  // Document/image lists
  final pickUpImages = <File>[].obs;
  final dropOffImages = <File>[].obs;

  // Drop address tracking
  final RxList<DropPoint> remainingDropPoints =
      <DropPoint>[
        DropPoint(
          address: "4517 Washington Ave. Manchester, Kentucky 39495",
          name: "Archit Barman",
          date: "26/08/2025",
          phone: "987 987 9876",
          time: "12:30pm",
          orderType: "Liquid Product",
          approximateWeight: "40 Kg",
          dimensions: "30 X 20 X 10 cm",
          description:
              "A stylish and comfortable sofa set featuring high-quality velvet fabric and dense foam cushions.",
        ),
        DropPoint(
          address: "8734 Preston Rd. Inglewood, Maine 98380",
          name: "Shivam Das",
          date: "26/08/2025",
          phone: "878 787 7878",
          time: "3:00pm",
          orderType: "Electronics",
          approximateWeight: "5 Kg",
          dimensions: "10 X 10 X 5 cm",
          description: "Latest model smartphone with high resolution camera.",
        ),
      ].obs;

  RxInt selectedDropIndex = (-1).obs;
  RxBool isDropSelected = false.obs;
  DropPoint? currentDropPoint;

  /// Selects a drop point for current delivery flow
  void selectDrop(int index) {
    if (index < 0 || index >= remainingDropPoints.length) return;

    selectedDropIndex.value = index;
    currentDropPoint = remainingDropPoints[index];
    isDropSelected.value = true;
  }

  /// Advances to the next stage in the booking flow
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
        if (isDropSelected.value && selectedDropIndex.value != -1) {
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
        _handleDropCompletion();
        break;

      case BookingStage.tripCompleted:
        break;
    }
  }

  /// Handles completion of a drop point
  void _handleDropCompletion() {
    // Remove the completed drop
    if (selectedDropIndex.value >= 0 &&
        selectedDropIndex.value < remainingDropPoints.length) {
      remainingDropPoints.removeAt(selectedDropIndex.value);
    }

    // Reset states
    selectedDropIndex.value = -1;
    isDropSelected.value = false;
    currentDropPoint = null;
    dropOffImages.clear();

    if (remainingDropPoints.isNotEmpty) {
      stage.value = BookingStage.selectDropDetail;
    } else {
      stage.value = BookingStage.tripCompleted;
    }
  }

  /// Resets the booking flow to its initial state
  void resetBookingFlow() {
    stage.value = BookingStage.arrivedAtPickup;
    hasError.value = false;
    otpController.clear();
    pickUpImages.clear();
    dropOffImages.clear();

    // Restore initial mock data
    remainingDropPoints.assignAll([
      DropPoint(
        address: "4517 Washington Ave. Manchester, Kentucky 39495",
        name: "Archit Barman",
        date: "26/08/2025",
        phone: "987 987 9876",
        time: "12:30pm",
        orderType: "Liquid Product",
        approximateWeight: "40 Kg",
        dimensions: "30 X 20 X 10 cm",
        description:
            "A stylish and comfortable sofa set featuring high-quality velvet fabric and dense foam cushions.",
      ),
      DropPoint(
        address: "8734 Preston Rd. Inglewood, Maine 98380",
        name: "Shivam Das",
        date: "26/08/2025",
        phone: "878 787 7878",
        time: "3:00pm",
        orderType: "Electronics",
        approximateWeight: "5 Kg",
        dimensions: "10 X 10 X 5 cm",
        description: "Latest model smartphone with high resolution camera.",
      ),
    ]);

    selectedDropIndex.value = -1;
    isDropSelected.value = false;
    currentDropPoint = null;
  }

  @override
  void onClose() {
    otpController.dispose();
    super.onClose();
  }
}
