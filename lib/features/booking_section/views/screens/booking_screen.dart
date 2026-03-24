import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app_driver_side/features/booking_section/controllers/bookings_controller.dart';
import 'package:seer_app_driver_side/features/booking_section/views/widgets/booking_trip_widget.dart';
import 'package:seer_app_driver_side/features/booking_section/views/widgets/trips_tabbar.dart';
import 'package:seer_app_driver_side/features/common/common_controllers/current_user_controller.dart';
import 'package:seer_app_driver_side/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';
import '../../../../utils/constants/app_colors.dart';

class BookingScreen extends StatelessWidget {
  BookingScreen({super.key});

  final BookingsController controller = Get.put(BookingsController());

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    Get.put(CurrentUserController());

    // Filtered tabs: Scheduled and Completed only
    List<String> tabs = [L10n.tr.scheduledTrips, L10n.tr.completedTrips];
    List<Widget> tabViews = [
      BookingTripWidget(
        orders: controller.scheduledTrips,
        onRefresh: () => controller.getScheduleTrips(isRefresh: true),
        onLoadMore: () => controller.getScheduleTrips(isRefresh: false),
      ),
      BookingTripWidget(
        orders: controller.completedTrips,
        onRefresh: () => controller.getCompletedTrips(isRefresh: true),
        onLoadMore: () => controller.getCompletedTrips(isRefresh: false),
      ),
    ];

    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      appBar: SimpleAppbar(title: L10n.tr.bookings),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: sizer.h(20)),
            Expanded(child: TripsTabBar(tabs: tabs, tabViews: tabViews)),
          ],
        ),
      ),
    );
  }
}
