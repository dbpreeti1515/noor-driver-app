import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_sizer.dart';

class AppShimmerEffect {
  static Widget buildCategoryListShimmer(BuildContext context) {
    final sizer = AppSizer(context);
    return SizedBox(
      height: sizer.h(144),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 6,
        separatorBuilder: (_, __) => SizedBox(width: sizer.w(16)),
        itemBuilder: (_, index) {
          return Shimmer.fromColors(
            baseColor: AppColor.naturalGrey.withOpacity(0.3),
            highlightColor: AppColor.naturalGrey.withOpacity(0.1),
            child: SizedBox(
              width: sizer.w(70),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: sizer.w(70),
                    width: sizer.w(70),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColor.white,
                    ),
                  ),
                  SizedBox(height: sizer.h(5)),
                  Container(
                    height: sizer.w(15),
                    width: sizer.w(70),
                    decoration: BoxDecoration(
                      color: AppColor.white,
                      borderRadius: BorderRadius.circular(sizer.w(5)),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  static Widget buildProductListShimmer(BuildContext context) {
    final sizer = AppSizer(context);
    return Shimmer.fromColors(
      baseColor: AppColor.naturalGrey.withOpacity(0.3),
      highlightColor: AppColor.naturalGrey.withOpacity(0.1),
      child: Container(
        width: sizer.w(138),
        padding: EdgeInsets.all(sizer.w(9)),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(sizer.w(16)),
          border: Border.all(width: 1, color: AppColor.border2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: sizer.w(116),
              height: sizer.h(100),
              decoration: BoxDecoration(
                color: AppColor.white,
                borderRadius: BorderRadius.circular(sizer.w(13)),
              ),
            ),
            SizedBox(height: sizer.h(8)),
            Container(
              height: sizer.h(14),
              width: sizer.w(100),
              color: AppColor.white,
            ),
            SizedBox(height: sizer.h(6)),
            Container(
              height: sizer.h(12),
              width: sizer.w(60),
              color: AppColor.white,
            ),
            SizedBox(height: sizer.h(8)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: sizer.h(12),
                  width: sizer.w(40),
                  color: AppColor.white,
                ),
                Container(
                  height: sizer.w(25),
                  width: sizer.w(54),
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(sizer.w(9)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Widget buildDefaultShimmer({
    required double width,
    required double height,
    double radius = 3.0,
    Color? color,
    BorderRadiusGeometry? borderRadius,
  }) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[400]!,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: color ?? AppColor.white,
          borderRadius: borderRadius ?? BorderRadius.circular(radius),
        ),
      ),
    );
  }

  static Widget buildBookingDetailShimmer(BuildContext context) {
    final sizer = AppSizer(context);
    final baseColor = AppColor.naturalGrey.withOpacity(0.3);
    final highlightColor = AppColor.naturalGrey.withOpacity(0.1);

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: sizer.w(20)),
        child: Column(
          children: [
            SizedBox(height: sizer.h(20)),
            ...List.generate(
              3,
              (index) => Container(
                margin: EdgeInsets.only(bottom: sizer.h(20)),
                width: double.infinity,
                padding: EdgeInsets.all(sizer.w(20)),
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.circular(sizer.w(12)),
                  border: Border.all(color: AppColor.border2, width: 0.5),
                ),
                child: Shimmer.fromColors(
                  baseColor: baseColor,
                  highlightColor: highlightColor,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: sizer.w(40),
                            height: sizer.w(40),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: sizer.w(15)),
                          Container(
                            width: sizer.w(100),
                            height: sizer.h(20),
                            color: Colors.white,
                          ),
                        ],
                      ),
                      SizedBox(height: sizer.h(15)),
                      Container(
                        width: double.infinity,
                        height: sizer.h(16),
                        color: Colors.white,
                      ),
                      SizedBox(height: sizer.h(8)),
                      Container(
                        width: sizer.w(200),
                        height: sizer.h(16),
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
