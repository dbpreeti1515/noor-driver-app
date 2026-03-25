import 'package:flutter/material.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';
import 'package:shimmer/shimmer.dart';

class AppShimerEffect {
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
            baseColor: AppColor.naturalGrey.withValues(alpha: 0.3),
            highlightColor: AppColor.naturalGrey.withValues(alpha: 0.1),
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
      baseColor: AppColor.naturalGrey.withValues(alpha: 0.3),
      highlightColor: AppColor.naturalGrey.withValues(alpha: 0.1),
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
    final baseColor = AppColor.naturalGrey.withValues(alpha: 0.3);
    final highlightColor = AppColor.naturalGrey.withValues(alpha: 0.1);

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

  static Widget buildJobCardShimmerList(BuildContext context) {
    final sizer = AppSizer(context);
    final baseColor = AppColor.naturalGrey.withValues(alpha: 0.3);
    final highlightColor = AppColor.naturalGrey.withValues(alpha: 0.1);

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: 3,
      separatorBuilder: (_, __) => SizedBox(height: sizer.h(12)),
      itemBuilder: (_, __) {
        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(sizer.w(21.5)),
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
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: sizer.w(50),
                      height: sizer.h(45),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(sizer.w(8)),
                      ),
                    ),
                    SizedBox(width: sizer.w(12)),
                    Container(
                      width: sizer.w(50),
                      height: sizer.h(45),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(sizer.w(8)),
                      ),
                    ),
                    Spacer(),
                    Container(
                      width: sizer.w(110),
                      height: sizer.h(55),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(sizer.w(8)),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: sizer.h(15)),
                Container(
                  width: sizer.w(140),
                  height: sizer.h(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(sizer.w(6)),
                  ),
                ),
                SizedBox(height: sizer.h(8)),
                Container(
                  width: sizer.w(110),
                  height: sizer.h(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(sizer.w(6)),
                  ),
                ),
                SizedBox(height: sizer.h(15)),
                ...List.generate(
                  3,
                  (index) => Padding(
                    padding: EdgeInsets.only(bottom: sizer.h(12)),
                    child: Row(
                      children: [
                        Container(
                          width: sizer.w(35),
                          height: sizer.w(35),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: sizer.w(10)),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: sizer.w(60),
                                height: sizer.h(12),
                                color: Colors.white,
                              ),
                              SizedBox(height: sizer.h(4)),
                              Container(
                                width: double.infinity,
                                height: sizer.h(14),
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: sizer.h(10)),
                Container(
                  width: double.infinity,
                  height: sizer.h(45),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(sizer.w(10)),
                  ),
                ),
                SizedBox(height: sizer.h(15)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: sizer.w(150),
                      height: sizer.h(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(sizer.w(6)),
                      ),
                    ),
                    Container(
                      width: sizer.w(100),
                      height: sizer.h(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(sizer.w(6)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static Widget buildChatBubbleShimmer(
    BuildContext context, {
    required bool isSender,
  }) {
    final sizer = AppSizer(context);

    if (isSender) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: sizer.h(9)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Padding(
              padding: EdgeInsets.only(right: sizer.w(17)),
              child: AppShimerEffect.buildDefaultShimmer(
                width: sizer.w(50),
                height: sizer.h(12),
              ),
            ),

            SizedBox(height: sizer.h(6)),

            Align(
              alignment: Alignment.centerRight,
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: sizer.w(17)),
                padding: EdgeInsets.all(sizer.w(10)),
                constraints: BoxConstraints(maxWidth: sizer.w(335)),
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(14),
                    bottomLeft: Radius.circular(14),
                    bottomRight: Radius.circular(14),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// product image shimmer
                    AppShimerEffect.buildDefaultShimmer(
                      width: double.infinity,
                      height: sizer.h(200),
                      borderRadius: BorderRadius.circular(12),
                    ),

                    SizedBox(height: sizer.h(10)),

                    /// message shimmer
                    AppShimerEffect.buildDefaultShimmer(
                      width: sizer.w(220),
                      height: sizer.h(14),
                    ),

                    SizedBox(height: sizer.h(6)),

                    AppShimerEffect.buildDefaultShimmer(
                      width: sizer.w(150),
                      height: sizer.h(14),
                    ),

                    SizedBox(height: sizer.h(8)),

                    Align(
                      alignment: Alignment.centerRight,
                      child: AppShimerEffect.buildDefaultShimmer(
                        width: sizer.w(40),
                        height: sizer.h(10),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }

    /// Receiver shimmer
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: sizer.h(9),
        horizontal: sizer.w(17),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// avatar shimmer
          AppShimerEffect.buildDefaultShimmer(
            width: sizer.w(43),
            height: sizer.w(43),
            borderRadius: BorderRadius.circular(100),
          ),

          SizedBox(width: sizer.w(9)),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppShimerEffect.buildDefaultShimmer(
                  width: sizer.w(90),
                  height: sizer.h(12),
                ),

                SizedBox(height: sizer.h(6)),

                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: sizer.w(17),
                    vertical: sizer.h(12),
                  ),
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(sizer.w(13)),
                      bottomRight: Radius.circular(sizer.w(13)),
                      topRight: Radius.circular(sizer.w(13)),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppShimerEffect.buildDefaultShimmer(
                        width: sizer.w(200),
                        height: sizer.h(14),
                      ),

                      SizedBox(height: sizer.h(6)),

                      AppShimerEffect.buildDefaultShimmer(
                        width: sizer.w(150),
                        height: sizer.h(14),
                      ),

                      SizedBox(height: sizer.h(10)),

                      Align(
                        alignment: Alignment.centerRight,
                        child: AppShimerEffect.buildDefaultShimmer(
                          width: sizer.w(40),
                          height: sizer.h(10),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
