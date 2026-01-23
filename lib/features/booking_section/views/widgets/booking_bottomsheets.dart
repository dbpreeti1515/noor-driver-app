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
    final sizer = AppSizer(context);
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
          SizedBox(height: sizer.h(20)),
          Row(
            children: [
              SvgPicture.asset(icon, width: sizer.w(47)),
              SizedBox(width: sizer.w(11)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyMontserratText(
                      text: label,
                      fontSize: sizer.w(14),
                      fontWeight: FontWeight.w600,
                      color: AppColor.shelterBlack,
                    ),
                    SizedBox(height: sizer.w(4)),
                    MyMontserratText(
                      text: '4517 Washington Ave. Manchester, Kentucky 39495',
                      color: AppColor.grey,
                      fontWeight: FontWeight.w500,
                      maxLines: 1,
                      fontSize: sizer.w(12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: sizer.h(40)),
          SafeArea(
            child: ReusableButton(
              onTap: controller.nextStage,
              text: buttonText,
              backgroundColor: AppColor.greenText,
              textColor: AppColor.white,
            ),
          ),
          SizedBox(height: sizer.h(33)),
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
    final sizer = AppSizer(context);

    return _baseContainer(
      ConstrainedBox(
        constraints: BoxConstraints(maxHeight: sizer.h(790)),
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
              SizedBox(height: sizer.w(9)),
              Obx(
                () =>
                    targetList.isEmpty
                        ? GestureDetector(
                          onTap: () => pickImage(targetList),
                          child: _addImagePlaceholder(sizer),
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
                                sizer,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => pickImage(targetList),
                              child: _addImagePlaceholder(sizer),
                            ),
                          ],
                        ),
              ),
              SizedBox(height: sizer.h(40)),
              SafeArea(
                child: ReusableButton(
                  onTap: controller.nextStage,
                  text: buttonText,
                  backgroundColor: AppColor.greenText,
                  textColor: AppColor.white,
                ),
              ),
              SizedBox(height: sizer.h(33)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOtpCard(BuildContext context, String instruction) {
    final sizer = AppSizer(context);
    return _baseContainer(
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          MyMontserratText(
            text: L10n.tr.otpVerification,
            fontSize: sizer.w(24),
            color: AppColor.greenText,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: sizer.w(4)),
          MyMontserratText(
            text: instruction,
            fontSize: sizer.w(16),
            color: AppColor.black,
            fontWeight: FontWeight.w500,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: sizer.h(40)),
          Obx(
            () => PinCodeTextField(
              appContext: context,
              length: 4,
              onChanged: (value) => controller.hasError.value = false,
              keyboardType: TextInputType.number,
              textStyle: TextStyle(
                color: AppColor.textBlackColor,
                fontSize: sizer.w(20),
                fontWeight: FontWeight.w600,
              ),
              pinTheme: PinTheme(
                shape: PinCodeFieldShape.box,
                borderRadius: BorderRadius.circular(sizer.w(9)),
                fieldHeight: sizer.w(52),
                fieldWidth: sizer.w(52),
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
          SizedBox(height: sizer.h(40)),
          SafeArea(
            child: ReusableButton2(
              onTap: controller.nextStage,
              text: L10n.tr.verifyOtp,
              textColor: AppColor.white,
              isEnable: true,
            ),
          ),
          SizedBox(height: sizer.h(33)),
        ],
      ),
    );
  }

  Widget _buildSelectDropDetail(BuildContext context) {
    final sizer = AppSizer(context);
    return _baseContainer(
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          MyMontserratText(
            text: L10n.tr.selectDeliveryAddress,
            fontSize: sizer.w(16),
            color: AppColor.greenText,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: sizer.w(4)),
          MyMontserratText(
            text: L10n.tr.selectAddressDescription,
            fontSize: sizer.w(14),
            color: AppColor.black,
            maxLines: 2,
            textAlign: TextAlign.center,
            fontWeight: FontWeight.w500,
          ),
          SizedBox(height: sizer.h(40)),
          Obx(
            () => Column(
              children: List.generate(controller.remainingDropPoints.length, (
                index,
              ) {
                final drop = controller.remainingDropPoints[index];
                return Padding(
                  padding: EdgeInsets.only(bottom: sizer.h(10)),
                  child: GestureDetector(
                    onTap: () => controller.selectDrop(index),
                    child: DeliveryPointCard(
                      label: L10n.tr.dropoff,
                      address: drop.address,
                      nameTitle: L10n.tr.receiverName,
                      name: drop.name,
                      dateTitle: L10n.tr.dropOffDate,
                      date: drop.date,
                      phoneTitle: L10n.tr.phoneNumber,
                      phoneNumber: drop.phone,
                      timeTitle: L10n.tr.dropOffTime,
                      time: drop.time,
                      svgIconPath: AppSvg.dropOff,
                      isSelected: controller.selectedDropIndex.value == index,
                    ),
                  ),
                );
              }),
            ),
          ),
          SizedBox(height: sizer.h(40)),
          Obx(
            () => SafeArea(
              child: ReusableButton2(
                onTap: controller.nextStage,
                text: L10n.tr.selectAndStartDelivery,
                textColor: AppColor.white,
                isEnable: controller.isDropSelected.value,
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
        ],

      ),
    );
  }

  Widget _buildTripCompleted(BuildContext context) {
    final sizer = AppSizer(context);
    return _baseContainer(
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: sizer.w(41),
            height: sizer.w(41),
            child: SvgPicture.asset(AppSvg.snackBarIcon, fit: BoxFit.cover),
          ),
          SizedBox(height: sizer.h(20)),
          MyMontserratText(
            text: L10n.tr.tripCompletedSuccess,
            fontSize: sizer.w(20),
            color: AppColor.greenText,
            fontWeight: FontWeight.bold,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: sizer.w(4)),
          MyMontserratText(
            text: L10n.tr.tripCompletedDesc,
            fontSize: sizer.w(14),
            color: AppColor.sheltenGrey,
            fontWeight: FontWeight.w400,
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
          SizedBox(height: sizer.h(30)),
          SafeArea(
            child: ReusableButton2(
              width: sizer.w(365),
              onTap: () {
                controller.resetBookingFlow();
                context.go(AppRoutes.bottomBar);
              },
              text: L10n.tr.goToBookings,
              textColor: AppColor.white,
              isEnable: true,
            ),
          ),
          SizedBox(height: sizer.h(33)),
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

  Widget _addImagePlaceholder(AppSizer sizer) {
    return Container(
      width: sizer.w(108),
      height: sizer.w(108),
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
    AppSizer sizer,
  ) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(sizer.w(17)),
          child: Image.file(
            image,
            width: sizer.w(108),
            height: sizer.w(108),
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          top: sizer.w(1),
          right: sizer.w(1),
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
                size: sizer.w(22),
                color: AppColor.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
