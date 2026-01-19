import 'package:flutter/material.dart';
import 'package:seer_app_driver_side/features/booking_section/views/screens/completed_trips_screens.dart';
import 'package:seer_app_driver_side/features/booking_section/views/screens/scheduled_trips_screen.dart';
import 'package:seer_app_driver_side/features/booking_section/views/widgets/trips_tabbar.dart';
import 'package:seer_app_driver_side/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;

    List<String> tabs = [L10n.tr.scheduledTrips, L10n.tr.completedTrips];
    List<Widget> tabViews = [ScheduledTripsScreen(), CompletedTripScreen()];

    return Scaffold(
      appBar: SimpleAppbar(title: L10n.tr.bookings),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: mq.height * .02),
            Expanded(child: TripsTabBar(tabs: tabs, tabViews: tabViews)),
          ],
        ),
      ),
    );
  }
}
