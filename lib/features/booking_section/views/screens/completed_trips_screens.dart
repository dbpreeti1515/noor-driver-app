import 'package:flutter/material.dart';
import 'package:seer_app_driver_side/features/booking_section/views/widgets/trip_container.dart';
import 'package:seer_app_driver_side/utils/constants/app_images.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';

class CompletedTripScreen extends StatelessWidget {
  const CompletedTripScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizer(context);
    final width = AppSizer.width;
    final height = AppSizer.height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            spacing: width * 0.035,
            children: [
              SizedBox(height: width * .005),
              TripContainer(
                tripId: "08764892",
                imageUrl: AppImages.profileDummy,
                name: "Cameron Williamson",
                number: "9876543210",
                address: "4517 Washington Ave. Manchester, Kentucky 39495",
                onTap: () {},
              ),
              TripContainer(
                tripId: "08764892",
                imageUrl: AppImages.profileDummy,
                name: "Cameron Williamson",
                number: "9876543210",
                address: "4517 Washington Ave. Manchester, Kentucky 39495",
                onTap: () {},
              ),
              TripContainer(
                tripId: "08764892",
                imageUrl: AppImages.profileDummy,
                name: "Cameron Williamson",
                number: "9876543210",
                address: "4517 Washington Ave. Manchester, Kentucky 39495",
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
