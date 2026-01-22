import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:seer_app_driver_side/features/booking_section/controllers/booking_bottom_sheet_controller.dart';
import 'package:seer_app_driver_side/features/booking_section/views/widgets/expandable_delivery_card.dart';
import 'package:seer_app_driver_side/features/booking_section/views/widgets/trip_container.dart';
import 'package:seer_app_driver_side/utils/components/buttons/text_button.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_images.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';
import 'package:seer_app_driver_side/utils/validators/validators.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';

class BookingBottomSheet extends StatelessWidget {
  final BookingBottomSheetController controller = Get.put(
    BookingBottomSheetController(),
  );

  // final images = <File>[].obs;

  BookingBottomSheet({super.key});

  Future<void> pickImage(List<File> targetList) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) targetList.add(File(pickedFile.path));
  }

  void removeImage(List<File> targetList, int index) =>
      targetList.removeAt(index);

  @override
  Widget build(BuildContext context) {
    AppSizer(context);
    return Obx(() {
      switch (controller.stage.value) {
        case BookingStage.arrivedAtPickup:
          return _buildArrivedCard(
            context,
            L10n.tr.pickup,
            L10n.tr.arrivedPickUp,
            AppSvg.pickUp,
            "Cameron Williamson", // You can replace with dynamic sender data if needed
            "1231231234",
          );

        case BookingStage.pickupDocsAttached:
          return _buildUploadCard(
            context,
            'Attach Delivery Documents',
            "Abdulla Noor", // Optional: replace with sender name if needed
            "9876543210",
            controller.pickUpImages,
          );

        case BookingStage.verifyPickUpOtp:
          return _buildOtpCard(context, L10n.tr.pickUpOtpInstruction);

        case BookingStage.selectDropDetail:
          return _buildSelectDropDetail(context);

        case BookingStage.arrivedAtDrop:
          final drop = controller.currentDropPoint;
          if (drop == null) {
            return const SizedBox();
          }
          return _buildArrivedCard(
            context,
            L10n.tr.dropoff,
            L10n.tr.arrivedDropOff,
            AppSvg.dropOff,
            drop.name,
            drop.phone,
          );

        case BookingStage.dropDocsAttached:
          final drop = controller.currentDropPoint;
          if (drop == null) return const SizedBox();
          return _buildUploadCard(
            context,
            L10n.tr.attachDeliveryDocs,
            drop.name,
            drop.phone,
            controller.dropOffImages,
          );

        case BookingStage.verifyDropOtp:
          return _buildOtpCard(context, L10n.tr.dropOffOtpInstruction);

        case BookingStage.tripCompleted:
          return _buildTripCompleted(context);
      }
    });
  }

  Widget _buildArrivedCard(
    BuildContext context,
    String label,
    String buttonText,
    String icon,
    String name,
    String number,
  ) {
    AppSizer(context);
    final width = AppSizer.width;
    final height = AppSizer.height;
    return _baseContainer(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          CustumerCard(
            imageUrl: AppImages.profileDummy,
            name: name,
            number: number,
            trailingIcon: false,
          ),
          SizedBox(height: height * .02),
          Row(
            children: [
              SvgPicture.asset(icon, width: width * 0.11),
              SizedBox(width: width * 0.025),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyMontserratText(
                      text: label,
                      fontSize: width * 0.033,
                      fontWeight: FontWeight.w600,
                      color: AppColor.shelterBlack,
                    ),
                    SizedBox(height: width * 0.01),
                    MyMontserratText(
                      text: '4517 Washington Ave. Manchester, Kentucky 39495',
                      color: AppColor.grey,
                      fontWeight: FontWeight.w500,
                      maxLines: 1,
                      fontSize: width * 0.027,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: height * .04),
          SafeArea(
            child: ReusableButton(
              onTap: controller.nextStage,
              text: buttonText,
              backgroundColor: AppColor.greenText,
              textColor: AppColor.white,
            ),
          ),
          SizedBox(height: height * 0.035),
        ],
      ),
    );
  }

  Widget _buildUploadCard(
    BuildContext context,
    String buttonText,
    String name,
    String number,
    List<File> targetList,
  ) {
    AppSizer(context);
    final width = AppSizer.width;
    final height = AppSizer.height;

    return _baseContainer(
      ConstrainedBox(
        constraints: BoxConstraints(maxHeight: height * 0.85),
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustumerCard(
                imageUrl: AppImages.profileDummy,
                name: name,
                number: number,
                trailingIcon: false,
              ),
              SizedBox(height: width * .02),
              Obx(
                () =>
                    targetList.isEmpty
                        ? GestureDetector(
                          onTap: () => pickImage(targetList),
                          child: _addImagePlaceholder(width),
                        )
                        : Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            ...List.generate(
                              targetList.length,
                              (index) => _imageWithRemove(
                                targetList[index],
                                index,
                                (i) => removeImage(targetList, i),
                                width,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => pickImage(targetList),
                              child: _addImagePlaceholder(width),
                            ),
                          ],
                        ),
              ),
              SizedBox(height: height * .04),
              SafeArea(
                child: ReusableButton(
                  onTap: controller.nextStage,
                  text: buttonText,
                  backgroundColor: AppColor.greenText,
                  textColor: AppColor.white,
                ),
              ),
              SizedBox(height: height * 0.035),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOtpCard(BuildContext context, String instruction) {
    AppSizer(context);
    final width = AppSizer.width;
    final height = AppSizer.height;
    return _baseContainer(
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          MyMontserratText(
            text: L10n.tr.otpVerification,
            fontSize: width * .055,
            color: AppColor.greenText,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: width * .01),
          MyMontserratText(
            text: instruction,
            fontSize: width * .037,
            color: AppColor.black,
            fontWeight: FontWeight.w500,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: height * .04),
          Obx(
            () => PinCodeTextField(
              appContext: context,
              length: 4,
              onChanged: (value) => controller.hasError.value = false,
              keyboardType: TextInputType.number,
              textStyle: TextStyle(
                color: AppColor.textBlackColor,
                fontSize: width * 0.047,
                fontWeight: FontWeight.w600,
              ),
              pinTheme: PinTheme(
                shape: PinCodeFieldShape.box,
                borderRadius: BorderRadius.circular(width * 0.02),
                fieldHeight: width * 0.12,
                fieldWidth: width * 0.12,
                activeFillColor: AppColor.textfieldColor2,
                inactiveFillColor: AppColor.textfieldColor2,
                selectedFillColor: AppColor.textfieldColor2,
                activeColor:
                    controller.hasError.value
                        ? Colors.red
                        : AppColor.textfieldColor,
                inactiveColor:
                    controller.hasError.value
                        ? Colors.red
                        : AppColor.textfieldColor,
                selectedColor:
                    controller.hasError.value
                        ? Colors.red
                        : AppColor.textfieldColor,
              ),
              cursorColor: AppColor.textBlackColor,
              enableActiveFill: true,
              animationType: AnimationType.fade,
              validator: Validator.validateOtp,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            ),
          ),
          SizedBox(height: height * .04),
          SafeArea(
            child: ReusableButton2(
              onTap: controller.nextStage,
              text: L10n.tr.verifyOtp,
              textColor: AppColor.white,
              isEnable: true,
            ),
          ),
          SizedBox(height: height * 0.035),
        ],
      ),
    );
  }

  Widget _buildSelectDropDetail(BuildContext context) {
    AppSizer(context);
    final width = AppSizer.width;
    final height = AppSizer.height;
    return _baseContainer(
      ConstrainedBox(
        constraints: BoxConstraints(maxHeight: height * 0.8),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              MyMontserratText(
                text: L10n.tr.selectDeliveryAddress,
                fontSize: width * .037,
                color: AppColor.greenText,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: width * .01),
              MyMontserratText(
                text: L10n.tr.selectAddressDescription,
                fontSize: width * .032,
                color: AppColor.black,
                maxLines: 2,
                textAlign: TextAlign.center,
                fontWeight: FontWeight.w500,
              ),
              SizedBox(height: height * .04),
              Obx(
                () => Column(
                  children: List.generate(
                    controller.remainingDropPoints.length,
                    (index) {
                      final drop = controller.remainingDropPoints[index];
                      return Padding(
                        padding: EdgeInsets.only(bottom: height * .01),
                        child: GestureDetector(
                          onTap: () => controller.selectDrop(index),
                          child: ExpandableDeliveryCard(
                            title: L10n.tr.dropoff,
                            address: drop.address,
                            reviverName: drop.name,
                            reviverNumber: drop.phone,
                            orderType: drop.orderType,
                            approximateWeight: drop.approximateWeight,
                            dimensions: drop.dimensions,
                            description: drop.description,
                            svgIconPath: AppSvg.dropOff,
                            isSelected:
                                controller.selectedDropIndex.value == index,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              SizedBox(height: height * .04),
              Obx(
                () => SafeArea(
                  child: ReusableButton2(
                    onTap: controller.nextStage,
                    text: L10n.tr.selectAndStartDelivery,
                    textColor: AppColor.white,
                    isEnable: controller.isDropSelected.value,
                  ),
                ),
              ),
              SizedBox(height: height * 0.035),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTripCompleted(BuildContext context) {
    AppSizer(context);
    final width = AppSizer.width;
    final height = AppSizer.height;
    return _baseContainer(
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: width * .095,
            height: width * .095,
            child: SvgPicture.asset(AppSvg.snackBarIcon, fit: BoxFit.cover),
          ),
          SizedBox(height: height * 0.02),
          MyMontserratText(
            text: L10n.tr.tripCompletedSuccess,
            fontSize: width * .046,
            color: AppColor.greenText,
            fontWeight: FontWeight.bold,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: width * 0.01),
          MyMontserratText(
            text: L10n.tr.tripCompletedDesc,
            fontSize: width * .032,
            color: AppColor.sheltenGrey,
            fontWeight: FontWeight.w400,
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
          SizedBox(height: height * 0.03),
          SafeArea(
            child: ReusableButton2(
              width: width * .85,
              onTap: () {
                controller.resetBookingFlow();
                context.go(AppRoutes.bottomBar);
              },
              text: L10n.tr.goToBookings,
              textColor: AppColor.white,
              isEnable: true,
            ),
          ),
          SizedBox(height: height * 0.035),
        ],
      ),
    );
  }

  Widget _baseContainer(Widget child) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: child,
    );
  }

  Widget _addImagePlaceholder(double width) {
    return Container(
      width: width * 0.25,
      height: width * 0.25,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(10),
      ),
      child: SvgPicture.asset(AppSvg.addIcon, fit: BoxFit.scaleDown),
    );
  }

  Widget _imageWithRemove(
    File image,
    int index,
    Function(int) onRemove,
    double width,
  ) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(width * .04),
          child: Image.file(
            image,
            width: width * 0.25,
            height: width * 0.25,
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          top: width * .001,
          right: width * .001,
          child: GestureDetector(
            onTap: () => onRemove(index),
            child: Container(
              decoration: BoxDecoration(
                color: AppColor.black.withAlpha((.5 * 255).round()),
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(4),
              child: Icon(
                Icons.close,
                size: width * .05,
                color: AppColor.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
