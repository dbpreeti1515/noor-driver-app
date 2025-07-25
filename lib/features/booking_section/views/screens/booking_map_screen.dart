import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:seer_app_driver_side/features/booking_section/controllers/booking_map_screen_controller.dart';
import 'package:seer_app_driver_side/features/booking_section/views/widgets/booking_bottomsheets.dart';
import 'package:seer_app_driver_side/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';

class BookingMapScreen extends StatelessWidget {
  final controller = Get.put(BookingMapScreenController());

  BookingMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: SimpleAppbar(
        title: 'Booking Detail',
        leadingIcon: SvgPicture.asset(AppSvg.backIcon),
        trailingIcon: SvgPicture.asset(AppSvg.blackChat),
        trailingTap: () {
          context.pushNamed(RouteConstants.chatDetail);
        },
      ),
      body: Obx(() {
        if (!controller.isLocationGranted.value) {
          return const Center(child: Text("Location permission not granted"));
        }

        return Stack(
          children: [
            GoogleMap(
              onMapCreated: (googleMapController) {
                print('Map created');
                controller.onMapCreated(googleMapController);
              },
              initialCameraPosition: controller.initialPosition,
              mapType: MapType.terrain,
              myLocationEnabled: true,
              zoomControlsEnabled: false,
              compassEnabled: false,
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: SafeArea(child: BookingBottomSheet()),
            ),
          ],
        );
      }),
    );
  }
}
