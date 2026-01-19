import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:seer_app_driver_side/features/booking_section/views/screens/booking_screen.dart';
import 'package:seer_app_driver_side/features/bottom_bar/controller/bottom_bar_controller.dart';
import 'package:seer_app_driver_side/features/chatting/views/screens/chat_list_screen.dart';
import 'package:seer_app_driver_side/features/profile/views/screens/profile_screen.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';

class BottomBarScreen extends StatelessWidget {
  BottomBarScreen({super.key});

  final BottomBarController controller = Get.put(BottomBarController());

  final List<Widget> pages = [
    BookingScreen(),
    ChatListScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;

    return Obx(
      () => Scaffold(
        body: pages[controller.selectedIndex.value],
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(mq.width * 0.05),
              topRight: Radius.circular(mq.width * 0.05),
            ),

            boxShadow: [
              BoxShadow(
                color: AppColor.black.withAlpha((0.15 * 255).round()),
                blurRadius: mq.width * 0.05,
                offset: Offset(0, 5),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(mq.width * 0.05),
              topRight: Radius.circular(mq.width * 0.05),
            ),
            child: Container(
              decoration: BoxDecoration(color: AppColor.white),
              padding: EdgeInsets.symmetric(
                horizontal: mq.width * 0.05,
                vertical: mq.width * 0.015,
              ),
              child: Theme(
                data: Theme.of(context).copyWith(
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                ),
                child: BottomNavigationBar(
                  elevation: 0,
                  backgroundColor: Colors.transparent,
                  type: BottomNavigationBarType.fixed,
                  selectedItemColor: AppColor.greenText,
                  unselectedItemColor: Colors.grey,
                  currentIndex: controller.selectedIndex.value,
                  onTap: controller.changeIndex,
                  items: [
                    BottomNavigationBarItem(
                      icon: SvgPicture.asset(
                        controller.selectedIndex.value == 0
                            ? AppSvg.greenDelivery
                            : AppSvg.blackDelivery,
                      ),
                      label: L10n.tr.bookings,
                    ),
                    BottomNavigationBarItem(
                      icon: SvgPicture.asset(
                        controller.selectedIndex.value == 1
                            ? AppSvg.greenChat
                            : AppSvg.blackChat,
                      ),
                      label: L10n.tr.chat,
                    ),
                    BottomNavigationBarItem(
                      icon: SvgPicture.asset(
                        controller.selectedIndex.value == 2
                            ? AppSvg.greenProfile
                            : AppSvg.blackProfile,
                      ),
                      label: L10n.tr.profile,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
