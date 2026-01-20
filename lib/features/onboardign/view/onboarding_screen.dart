import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:seer_app_driver_side/utils/components/buttons/text_button.dart';
import 'package:seer_app_driver_side/features/onboardign/controller/onboarding_controller.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';

// ignore: must_be_immutable
class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});
  OnbaordingController controller = Get.put(OnbaordingController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    //-----------this line for an appbar colour----------------
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );
    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,
          vertical: height * 0.023,
        ),
        child: Obx(
          () => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: PageView.builder(
                  controller: controller.pageController,
                  onPageChanged: controller.onPageUpdateIndicator,
                  itemCount: controller.heading.length,
                  itemBuilder: (context, index) {
                    return Align(
                      alignment: Alignment.center,
                      child: SvgPicture.asset(
                        controller.svgList[index],
                        fit: BoxFit.cover,
                        alignment: Alignment.center,
                        height: width * 1.06,
                        width: width * .9,
                      ),
                    );
                  },
                ),
              ),

              OnboardingInfo(
                title: controller.heading[controller.currentIndex.value],
                // title2: controller.heading2[controller.currentIndex.value],
                description:
                    controller.description[controller.currentIndex.value],
                pageController: controller.pageController,
                // pageCount: controller.heading2.length,
                onDotClicked: (index) {
                  controller.pageController.animateToPage(
                    index,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OnboardingInfo extends StatelessWidget {
  final String title;
  final String description;

  final PageController pageController;
  final int pageCount;
  final Function(int)? onDotClicked;

  const OnboardingInfo({
    super.key,
    required this.title,
    required this.description,
    required this.pageController,
    this.pageCount = 3,
    this.onDotClicked,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final sizer = AppSizer(context);
    final controller = Get.find<OnbaordingController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: width * 0.8,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyMontserratText(
                textAlign: TextAlign.start,
                text: title,
                fontSize: width * 0.074,
                fontWeight: FontWeight.w700,
                color: AppColor.textColor,
                maxLines: 2,
              ),
            ],
          ),
        ),
        SizedBox(height: sizer.w(12)),
        MyMontserratText(
          text: description,
          fontSize: width * 0.039,
          color: AppColor.textGreyColor,
          fontWeight: FontWeight.w500,
          maxLines: 4,
        ),
        SizedBox(height: sizer.h(100)),
        SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SmoothPageIndicator(
                controller: pageController,
                count: pageCount,
                onDotClicked: onDotClicked,
                effect: ExpandingDotsEffect(
                  dotHeight: height * 0.012,
                  dotWidth: width * 0.035,
                  dotColor: AppColor.primaryColor2.withAlpha(
                    (0.5 * 255).round(),
                  ),
                  activeDotColor: AppColor.primaryColor2,
                  spacing: sizer.w(4),
                ),
              ),
              Obx(() {
                final isLastPage =
                    controller.currentIndex.value == pageCount - 1;

                return ReusableButton(
                  onTap: () {
                    controller.nextPage(context);
                  },
                  width: sizer.w(150),
                  borderRadius: sizer.w(25),
                  text: isLastPage ? L10n.tr.getStarted : L10n.tr.next,
                  backgroundColor: AppColor.primaryColor2,
                  textColor: AppColor.primaryColor1,
                );
              }),
            ],
          ),
        ),
        SizedBox(height: sizer.h(15)),
      ],
    );
  }
}
