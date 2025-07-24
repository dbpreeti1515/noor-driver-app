import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:seer_app_driver_side/features/booking_section/views/screens/booking_screen.dart';
import 'package:seer_app_driver_side/features/bottom_bar/controller/bottom_bar_controller.dart';
import 'package:seer_app_driver_side/features/chatting/views/screens/chat_list_screen.dart';
import 'package:seer_app_driver_side/features/profile/views/profile_screen.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';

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
    return Obx(
      () => Scaffold(
        body: pages[controller.selectedIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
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
              label: 'Bookings',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                controller.selectedIndex.value == 1
                    ? AppSvg.greenChat
                    : AppSvg.blackChat,
              ),
              label: 'Chat',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                controller.selectedIndex.value == 2
                    ? AppSvg.greenProfile
                    : AppSvg.blackProfile,
              ),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
