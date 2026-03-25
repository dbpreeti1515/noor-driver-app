import 'package:flutter/material.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';

class AppBottomsheet {
  static Future<void> showImageSourceBottomSheet(
    BuildContext context, {
    required VoidCallback? cameraTap,
    required VoidCallback? galleryTap,
  }) {
    final sizer = AppSizer(context);

    return showModalBottomSheet(
      context: context,
      backgroundColor: AppColor.white,
      sheetAnimationStyle: AnimationStyle(
        duration: Duration(milliseconds: 500),
        reverseDuration: Duration(milliseconds: 500),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(sizer.w(20))),
      ),

      builder: (context) {
        return Padding(
          padding: EdgeInsets.all(sizer.w(20)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyMontserratText(
                text: L10n.tr.chooseAnOption,
                color: AppColor.greenText,
                fontSize: sizer.w(16),
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: sizer.h(20)),
              SafeArea(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    /// Camera
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                        cameraTap?.call();
                      },
                      borderRadius: BorderRadius.circular(sizer.w(10)),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: EdgeInsets.all(sizer.w(15)),
                            decoration: BoxDecoration(
                              color: AppColor.greenText.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(sizer.w(10)),
                            ),
                            child: Icon(
                              Icons.camera_alt,
                              size: sizer.w(28),
                              color: AppColor.greenText,
                            ),
                          ),
                          SizedBox(height: sizer.h(8)),
                          MyMontserratText(
                            text: L10n.tr.camera,
                            color: AppColor.greenText,
                            fontSize: sizer.w(16),
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                    ),

                    /// Gallery
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                        galleryTap?.call();
                      },
                      borderRadius: BorderRadius.circular(sizer.w(10)),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: EdgeInsets.all(sizer.w(15)),
                            decoration: BoxDecoration(
                              color: AppColor.greenText.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(sizer.w(10)),
                            ),
                            child: Icon(
                              Icons.photo_library,
                              size: sizer.w(28),
                              color: AppColor.greenText,
                            ),
                          ),
                          SizedBox(height: sizer.h(8)),
                          MyMontserratText(
                            text: L10n.tr.gallery,
                            color: AppColor.greenText,
                            fontSize: sizer.w(16),
                            fontWeight: FontWeight.w600,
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
      },
    );
  }
}
