import 'package:flutter/material.dart';
import 'package:seer_app_driver_side/features/booking_section/views/widgets/trip_container.dart';
import 'package:seer_app_driver_side/utils/constants/app_images.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';

class CompletedTripScreen extends StatelessWidget {
  const CompletedTripScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            spacing: sizer.w(15),
            children: [
              SizedBox(height: sizer.w(2)),
              TripContainer(
                tripId: "08764892",
                imageUrl: AppImages.profileDummy,
                name: "Cameron Williamson",
                number: "9876543210",
                address: "4517 Washington Ave. Manchester, Kentucky 39495",
                onTap: () {
                  
                },
              ),
              TripContainer(
                tripId: "08764892",
                imageUrl: AppImages.profileDummy,
                name: "Cameron Williamson",
                number: "9876543210",
                address: "4517 Washington Ave. Manchester, Kentucky 39495",
                onTap: () {
                  
                },
              ),
              TripContainer(
                tripId: "08764892",
                imageUrl: AppImages.profileDummy,
                name: "Cameron Williamson",
                number: "9876543210",
                address: "4517 Washington Ave. Manchester, Kentucky 39495",
                onTap: () {

                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
