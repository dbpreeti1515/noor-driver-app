import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/features/booking_section/controllers/scheduled_trips_controller.dart';
import 'package:seer_app_driver_side/features/booking_section/views/widgets/trip_container.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';

class ScheduledTripsScreen extends StatelessWidget {
  const ScheduledTripsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.put(ScheduledTripsController());

    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      body: Obx(() {
        if (controller.isLoading.value && controller.trips.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.isNotEmpty && controller.trips.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(controller.errorMessage.value),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () => controller.fetchScheduledTrips(),
                  child: const Text("Retry"),
                ),
              ],
            ),
          );
        }

        if (controller.trips.isEmpty) {
          return const Center(child: Text("No scheduled trips found"));
        }

        return RefreshIndicator(
          onRefresh: () => controller.fetchScheduledTrips(),
          child: ListView.separated(
            padding: EdgeInsets.symmetric(
              horizontal: sizer.w(15),
              vertical: sizer.h(10),
            ),
            itemCount: controller.trips.length,
            separatorBuilder: (context, index) => SizedBox(height: sizer.h(15)),
            itemBuilder: (context, index) {
              final trip = controller.trips[index];
              return TripContainer(
                tripId: trip.tripId,
                imageUrl: trip.customerImage,
                name: trip.customerName,
                number: trip.customerPhone,
                address: trip.pickupAddress,
                onTap: () {
                  context.pushNamed(
                    RouteConstants.bookingDetailScreen,
                    extra: trip.tripId,
                  );
                },
              );
            },
          ),
        );
      }),
    );
  }
}
