import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';

class ExpandableDeliveryCard extends StatefulWidget {
  final String title;
  final String address;
  final String svgIconPath;

  final bool isSelected;

  // Drop Off Fields
  final String? reviverName;
  final String? reviverNumber;
  final String? orderType;
  final String? approximateWeight;
  final String? dimensions;
  final String? description;

  // Pick Up Fields
  final String? senderName;
  final String? senderNumber;
  final String? pickupDate;
  final String? pickupTime;

  const ExpandableDeliveryCard({
    super.key,
    required this.title,
    required this.address,
    required this.svgIconPath,
    this.isSelected = false,
    this.reviverName,
    this.reviverNumber,
    this.orderType,
    this.approximateWeight,
    this.dimensions,
    this.description,
    this.senderName,
    this.senderNumber,
    this.pickupDate,
    this.pickupTime,
  });

  @override
  State<ExpandableDeliveryCard> createState() => _ExpandableDeliveryCardState();
}

class _ExpandableDeliveryCardState extends State<ExpandableDeliveryCard>
    with SingleTickerProviderStateMixin {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    AppSizer(context);
    final width = AppSizer.width;
    final height = AppSizer.height;

    return Container(
      width: width * 0.9,
      padding: EdgeInsets.all(width * 0.04),
      decoration: BoxDecoration(
        color: widget.isSelected ? AppColor.lightGreenBg : Colors.white,
        borderRadius: BorderRadius.circular(width * 0.035),
        border: Border.all(
          width: 1,
          color:
              widget.isSelected
                  ? AppColor.greenText
                  : AppColor.black.withAlpha((.15 * 255).round()),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          GestureDetector(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            behavior: HitTestBehavior.opaque,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SvgPicture.asset(widget.svgIconPath, width: width * 0.11),
                SizedBox(width: width * 0.03),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyMontserratText(
                            text: widget.title,
                            fontSize: width * 0.038, // Slightly larger
                            fontWeight: FontWeight.w700,
                            color: AppColor.shelterBlack,
                          ),
                          Icon(
                            _isExpanded
                                ? Icons.keyboard_arrow_up
                                : Icons.keyboard_arrow_down,
                            size: width * 0.057,
                            color: AppColor.shelterBlack,
                          ),
                        ],
                      ),
                      SizedBox(height: width * 0.01),
                      MyMontserratText(
                        text: widget.address,
                        color: AppColor.grey,
                        fontWeight: FontWeight.w500,
                        maxLines: 2,
                        fontSize: width * 0.03, // Slightly larger
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Expanded Content
          AnimatedCrossFade(
            firstChild: Container(),
            secondChild: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height * 0.02),
                if (widget.senderName != null) ...[
                  // Pick Up Layout
                  _buildGridRow(
                    width,
                    label1: "Sender Name",
                    value1: widget.senderName ?? '',
                    label2: "Phone Number",
                    value2: widget.senderNumber ?? '',
                  ),
                  SizedBox(height: height * 0.02),
                  _buildGridRow(
                    width,
                    label1: "Pick-Up Date",
                    value1: widget.pickupDate ?? '',
                    label2: "Pick-Up Time",
                    value2: widget.pickupTime ?? '',
                  ),
                ] else ...[
                  // Drop Off Layout
                  _buildGridRow(
                    width,
                    label1: "Reviver Name",
                    value1: widget.reviverName ?? '',
                    label2: "Reviver Number",
                    value2: widget.reviverNumber ?? '',
                  ),
                  SizedBox(height: height * 0.02),
                  _buildGridRow(
                    width,
                    label1: "Order Type",
                    value1: widget.orderType ?? '',
                    label2: "Approximate Weight",
                    value2: widget.approximateWeight ?? '',
                  ),
                  SizedBox(height: height * 0.02),
                  _buildDataBlock(
                    width,
                    "Length X Width X Height",
                    widget.dimensions ?? '',
                  ),
                  SizedBox(height: height * 0.02),
                  _buildDataBlock(
                    width,
                    "Delivery Product Description",
                    widget.description ?? '',
                  ),
                ],
              ],
            ),
            crossFadeState:
                _isExpanded
                    ? CrossFadeState.showSecond
                    : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 300),
          ),
        ],
      ),
    );
  }

  Widget _buildGridRow(
    double width, {
    required String label1,
    required String value1,
    required String label2,
    required String value2,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildDataBlock(width, label1, value1)),
        SizedBox(width: width * 0.02),
        Expanded(child: _buildDataBlock(width, label2, value2)),
      ],
    );
  }

  Widget _buildDataBlock(double width, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyMontserratText(
          text: label,
          fontSize: width * 0.033,
          fontWeight: FontWeight.w600,
          color: AppColor.shelterBlack,
        ),
        SizedBox(height: width * 0.01),
        MyMontserratText(
          text: value,
          fontSize: width * 0.03, // Consistent font size
          fontWeight: FontWeight.w500,
          color: AppColor.grey,
          maxLines: 10,
        ),
      ],
    );
  }
}
