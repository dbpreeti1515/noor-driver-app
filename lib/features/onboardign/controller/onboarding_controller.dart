import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';
import 'package:seer_app_driver_side/features/onboardign/model/onboarding_item.dart';

import '../../../data/datasources/local/user_prefrence.dart';

class OnbaordingController extends GetxController {
  //---------------variables/cont/list----------------
  Rx<int> currentIndex = 0.obs;
  final PageController pageController = PageController();
  UserPreferences preferences = UserPreferences();
  final List<OnboardingItem> items = [
    OnboardingItem(
      title: L10n.tr.onboardingHeading1_1,
      description: L10n.tr.onboardingDesc1,
      svgPath: AppSvg.obboard1,
    ),
    OnboardingItem(
      title: L10n.tr.onboardingHeading1_2,
      description: L10n.tr.onboardingDesc2,
      svgPath: AppSvg.obboard2,
    ),
    OnboardingItem(
      title: L10n.tr.onboardingHeading1_3,
      description: L10n.tr.onboardingDesc3,
      svgPath: AppSvg.obboard3,
    ),
  ];

  void onPageUpdateIndicator(index) {
    currentIndex.value = index;
  }

  //-----------helper function---------------

  void dotNavigationClick(index) {
    currentIndex.value = index;
    pageController.jumpToPage(index);
  }

  void nextPage(BuildContext context) {
    if (currentIndex.value < items.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      //ashuuuuuuu this replacenamed use for replace old screen with new screen
      preferences.setIsFirstTime(false);
      context.pushReplacementNamed(RouteConstants.login);
    }
  }
}
