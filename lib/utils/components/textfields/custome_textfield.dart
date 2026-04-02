import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';
import '../../constants/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final double? hintSize;
  final TextStyle? textStyle;
  final Color? hintTextColor;
  final Color? fillColor;
  final int? maxLines;
  final FocusNode? focusNode;
  final Function(String)? onChange;
  final Function(String)? onSubmit;
  final TextInputType? keyboardType;
  final bool? typingEnabled;
  final bool? isPassword;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? labalText;
  final String? Function(String?)? validator;
  final bool isNotesField;
  final VoidCallback? onTap;
  final FontWeight? labalFontWeight;
  final double? borderRadius;
  final bool? readOnly;
  final Color? textFieldColor;
  final Color? cursorColor;
  final double? cursorHeight;
  final FontWeight? hintWeight;
  final double? cursorWidth;
  final double? labalheight;
  final bool? autofocus;
  final double? contentPadding;
  final double? labalSize;
  final double? height;

  const CustomTextField({
    super.key,
    this.controller,
    required this.hintText,
    this.onChange,
    this.fillColor,
    this.focusNode,
    this.onSubmit,
    this.maxLines,
    this.hintTextColor,
    this.keyboardType,
    this.typingEnabled,
    this.textStyle,
    this.isPassword = false,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.isNotesField = false,
    this.onTap,
    this.labalText,
    this.labalFontWeight,
    this.borderRadius,
    this.readOnly,
    this.cursorColor,
    this.textFieldColor,
    this.cursorHeight,
    this.hintWeight,
    this.cursorWidth,
    this.contentPadding,
    this.hintSize,
    this.autofocus,
    this.labalheight,
    this.height,
    this.labalSize,
  });

  @override
  Widget build(BuildContext context) {
    final AppSizer sizer = AppSizer(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        labalText != null
            ? MyMontserratText(
              text: labalText ?? '',
              fontSize: labalSize ?? sizer.w(16),
              fontWeight: labalFontWeight ?? FontWeight.w600,
              color: AppColor.shelterBlack,
            )
            : SizedBox.shrink(),
        SizedBox(height: labalheight ?? sizer.h(8)),
        SizedBox(
          height: height,
          child: TextFormField(
            readOnly: readOnly ?? false,
            onTap: onTap,
            onTapOutside: (event) => FocusScope.of(context).unfocus(),
            onFieldSubmitted: (_) {
              FocusScope.of(context).unfocus();
            },
            enabled: typingEnabled ?? true,
            keyboardType: keyboardType,
            autofocus: autofocus ?? false,
            onChanged: onChange,
            controller: controller,
            cursorHeight: cursorHeight,
            cursorWidth: cursorWidth ?? 2.0,
            cursorColor: cursorColor ?? Colors.green,
            maxLines: isNotesField ? null : maxLines ?? 1,
            minLines: isNotesField ? 3 : 1,
            obscureText: isPassword ?? false,
            validator: validator,
            style:
                textStyle ??
                GoogleFonts.montserrat(
                  color: Colors.black,
                  fontSize: sizer.w(16),
                  fontWeight: FontWeight.w500,
                ),
            decoration: InputDecoration(
              isDense: true,
              prefixIcon:
                  prefixIcon != null
                      ? Padding(
                        padding: EdgeInsets.only(
                          top: sizer.h(16),
                          bottom: sizer.h(16),
                          left: sizer.w(10),
                        ),
                        child: prefixIcon,
                      )
                      : null,
              suffixIcon:
                  suffixIcon != null
                      ? Padding(
                        padding: EdgeInsets.only(
                          top: sizer.h(16),
                          bottom: sizer.h(16),
                          right: sizer.w(10),
                        ),
                        child: suffixIcon,
                      )
                      : null,
              hintText: hintText,
              hintStyle: GoogleFonts.montserrat(
                color: hintTextColor ?? AppColor.textGreyColor,

                fontSize: hintSize ?? sizer.w(16),
                fontWeight: hintWeight ?? FontWeight.w500,
              ),
              contentPadding: EdgeInsets.symmetric(
                vertical: contentPadding ?? sizer.h(14),
                horizontal: sizer.w(16),
              ),
              fillColor: fillColor ?? Colors.white,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? sizer.w(8)),
                borderSide: BorderSide(
                  color: textFieldColor ?? AppColor.textfieldColor,
                  width: 1.4,
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? sizer.w(8)),
                borderSide: BorderSide(
                  color: AppColor.textfieldColor,
                  width: 1.4,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? sizer.w(8)),
                borderSide: BorderSide(
                  color: AppColor.textfieldColor,
                  width: 1.4,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? sizer.w(8)),
                borderSide: BorderSide(
                  color: AppColor.textfieldColor,
                  width: 1.4,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? sizer.w(8)),
                borderSide: BorderSide(color: Colors.red, width: sizer.w(1.4)),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? sizer.w(8)),
                borderSide: BorderSide(color: Colors.red, width: sizer.w(1.4)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
