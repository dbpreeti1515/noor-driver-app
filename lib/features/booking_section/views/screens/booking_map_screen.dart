import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/features/booking_section/controllers/booking_map_screen_controller.dart';
import 'package:seer_app_driver_side/features/booking_section/views/widgets/booking_bottomsheets.dart';
import 'package:seer_app_driver_side/features/bottom_bar/controller/bottom_bar_controller.dart';
import 'package:seer_app_driver_side/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';

class BookingMapScreen extends StatelessWidget {
  final controller = Get.put(BookingMapScreenController());
  BookingMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        final controller = Get.find<BottomBarController>();
        controller.changeIndex(0);
        context.goNamed(RouteConstants.bottomBar);
      },
      child: Scaffold(
        appBar: SimpleAppbar(
          title: L10n.tr.onTheWay,
          leadingIcon: Icon(Icons.arrow_back),
          leadingTap: () {
            final controller = Get.find<BottomBarController>();
            controller.changeIndex(0);
            context.goNamed(RouteConstants.bottomBar);
          },
          trailingIcon: InkWell(
            onTap: () {
              context.pushNamed(RouteConstants.chatDetailScreen);
            },
            child: SvgPicture.asset(AppSvg.blackChat, width: sizer.w(25)),
          ),
          trailingTap: () {
            context.pushNamed(RouteConstants.chatDetailScreen);
          },
        ),
        body: Obx(() {
          if (!controller.isLocationGranted.value) {
            return Center(child: Text(L10n.tr.locationPermissionNotGranted));
          }

          return GoogleMap(
            onMapCreated: (GoogleMapController gController) {
              controller.onMapCreated(gController);
              controller.drawRouteBetweenPoints(
                const LatLng(46.5, -119.5),
                const LatLng(47.5, -117.48),
              );
            },
            initialCameraPosition: controller.initialPosition,
            markers: controller.markers.toSet(),
            polylines: controller.polylines.toSet(),
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
            zoomControlsEnabled: false,
            mapType: MapType.normal,
          );
        }),
        bottomSheet: Obx(() {
          if (!controller.isLocationGranted.value) {
            return const SizedBox.shrink();
          }
          return BookingBottomSheet();
        }),
      ),
    );
  }
}
