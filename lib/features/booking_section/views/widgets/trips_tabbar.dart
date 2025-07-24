import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/components/tabbar/tab_bar_controller.dart';

class TripsTabBar extends StatelessWidget {
  final List<String> tabs;
  final List<Widget> tabViews;

  TripsTabBar({super.key, required this.tabs, required this.tabViews});

  final TabBarController controller = Get.put(TabBarController());

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;

    return Obx(
      () => Column(
        children: [
          Container(
            height: mq.width * .12,
            width: mq.width * .88,
            margin: EdgeInsets.symmetric(horizontal: mq.width * 0.04),
            decoration: BoxDecoration(
              color: AppColor.chatContainer,
              borderRadius: BorderRadius.circular(mq.width * .013),
            ),
            child: Row(
              children: List.generate(tabs.length, (index) {
                final isSelected = controller.selectedIndex.value == index;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => controller.changeTab(index),
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color:
                            isSelected
                                ? AppColor.greenText
                                : Colors.transparent,
                        borderRadius: BorderRadius.circular(mq.width * .013),
                      ),
                      child: MyMontserratText(
                        text: tabs[index],
                        color:
                            isSelected ? AppColor.white : AppColor.transBlack,
                        fontSize: mq.width * .037,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          SizedBox(height: 16),
          Expanded(child: tabViews[controller.selectedIndex.value]),
        ],
      ),
    );
  }
}
