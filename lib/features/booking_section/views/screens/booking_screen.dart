import 'package:flutter/material.dart';
import 'package:seer_app_driver_side/features/booking_section/views/screens/completed_trips_screens.dart';
import 'package:seer_app_driver_side/features/booking_section/views/screens/scheduled_trips_screen.dart';
import 'package:seer_app_driver_side/features/booking_section/views/widgets/trips_tabbar.dart';
import 'package:seer_app_driver_side/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';

import '../../../../utils/constants/app_colors.dart';

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    List<String> tabs = [L10n.tr.scheduledTrips, L10n.tr.completedTrips];
    List<Widget> tabViews = [ScheduledTripsScreen(), CompletedTripScreen()];

    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      appBar: SimpleAppbar(title: L10n.tr.bookings),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: sizer.h(20)),
            Expanded(child: TripsTabBar(tabs: tabs, tabViews: tabViews)),
          ],
        ),
      ),
    );
  }
}
