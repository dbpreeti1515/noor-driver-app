import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/features/booking_section/views/widgets/trip_container.dart';
import 'package:seer_app_driver_side/utils/constants/app_images.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';

class ScheduledTripsScreen extends StatelessWidget {
  const ScheduledTripsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizer(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              GestureDetector(
                onTap: () {
                  context.pushNamed(RouteConstants.bookingDetailScreen);
                },
                child: TripContainer(
                  tripId: "08764892",
                  imageUrl: AppImages.profileDummy,
                  name: "Cameron Williamson",
                  number: "9876543210",
                  address: "4517 Washington Ave. Manchester, Kentucky 39495",
                  onTap: () {
                    context.pushNamed(RouteConstants.bookingDetailScreen);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Container(
//               height: mq.width * .4,
//               width: mq.width * .9,
//               padding: EdgeInsets.all(mq.width * .025),
//               decoration: BoxDecoration(
//                 border: Border.all(
//                   width: mq.width * .005,
//                   color: AppColor.black.withAlpha((.08 * 255).round()),
//                 ),
//                 borderRadius: BorderRadius.circular(mq.width * .03),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   MyMontserratText(
//                     text: 'Trip ID : 08764892',
//                     color: AppColor.greenText,
//                     fontSize: mq.width * .027,
//                   ),

//                   ListTile(
//                     contentPadding: EdgeInsets.zero,
//                     leading: ClipOval(
//                       child: Image.asset(
//                         AppImages.profileDummy,
//                         fit: BoxFit.cover,
//                         width: mq.width * .15,
//                         height: mq.width * .15,
//                       ),
//                     ),
//                     title: MyMontserratText(
//                       text: 'Custumer Name',
//                       color: AppColor.black,
//                       fontSize: mq.width * .037,
//                       fontWeight: FontWeight.w500,
//                     ),
//                     subtitle: MyMontserratText(
//                       text: 'Contact No. 9991233332',
//                       color: AppColor.textGrey,
//                       fontSize: mq.width * .027,
//                       fontWeight: FontWeight.w500,
//                     ),
//                     trailing: Icon(Icons.arrow_forward_ios),
//                   ),
//                   // Row(
//                   //   children: [
//                   // ClipOval(
//                   //   child: Image.asset(
//                   //     AppImages.profileDummy,
//                   //     fit: BoxFit.cover,
//                   //     width: mq.width * .15,
//                   //     height: mq.width * .15,
//                   //   ),
//                   // ),
//                   //     SizedBox(width: mq.width * .03),
//                   //     Column(
//                   //       crossAxisAlignment: CrossAxisAlignment.start,
//                   //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   //       children: [
//                   // MyMontserratText(
//                   //   text: 'Custumer Name',
//                   //   color: AppColor.black,
//                   //   fontSize: mq.width * .037,
//                   //   fontWeight: FontWeight.w500,
//                   // ),
//                   //         SizedBox(height: mq.width * .008),
//                   // MyMontserratText(
//                   //   text: 'Contact No. 9991233332',
//                   //   color: AppColor.textGrey,
//                   //   fontSize: mq.width * .027,
//                   //   fontWeight: FontWeight.w500,
//                   // ),
//                   //       ],
//                   //     ),
//                   //     Icon(Icons.arrow_forward_ios),
//                   //   ],
//                   // ),
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       SvgPicture.asset(AppSvg.location2),
//                       SizedBox(width: mq.width * .01),
//                       Expanded(
//                         child: MyMontserratText(
//                           text:
//                               '4517 Washington Ave. Manchester, Kentucky 39495',
//                           color: AppColor.textGreyColor,
//                           fontSize: mq.width * .032,
//                           fontWeight: FontWeight.w500,
//                           maxLines: 2,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
