import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_sizer.dart';
import '../../constants/app_svg.dart';
import '../text/app_text.dart';

class PhoneInputField extends StatelessWidget {
  final PhoneController controller;
  final String? hintText;
  final String? Function(PhoneNumber?)? validator;

  const PhoneInputField({
    super.key,
    required this.controller,
    this.hintText,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyMontserratText(
          text: "Phone Number",
          fontSize: sizer.w(16),
          fontWeight: FontWeight.w600,
          color: AppColor.shelterBlack,
        ),
        SizedBox(height: sizer.h(8)),
        PhoneFormField(
          cursorColor: AppColor.greenText,
          controller: controller,
          validator:
              validator ??
              PhoneValidator.compose([
                PhoneValidator.required(
                  context,
                  errorText: "Please enter valid phone number",
                ),
                PhoneValidator.validMobile(
                  context,
                  errorText: "Please enter valid phone number",
                ),
              ]),

          countrySelectorNavigator:
              CountrySelectorNavigator.draggableBottomSheet(
                backgroundColor: AppColor.white,

                titleStyle: GoogleFonts.montserrat(
                  fontSize: sizer.w(14),
                  fontWeight: FontWeight.w600,
                  color: AppColor.black,
                ),
                subtitleStyle: GoogleFonts.montserrat(
                  fontSize: sizer.w(14),
                  fontWeight: FontWeight.w600,
                  color: AppColor.grey,
                ),
                searchBoxTextStyle: GoogleFonts.montserrat(
                  fontSize: sizer.w(16),
                  fontWeight: FontWeight.w600,
                  color: AppColor.black,
                ),
                searchBoxDecoration: InputDecoration(
                  alignLabelWithHint: true,
                  isDense: true,
                  filled: true,
                  fillColor: AppColor.white,
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(sizer.w(13)),
                    child: SvgPicture.asset(AppSvg.searchIcon),
                  ),
                  hintText: "Search",
                  hintStyle: TextStyle(
                    fontFamily: GoogleFonts.montserrat().fontFamily,
                    fontWeight: FontWeight.w500,
                    fontSize: sizer.w(20),
                    color: AppColor.sheltenGrey,
                  ),
                  labelStyle: GoogleFonts.montserrat(
                    fontSize: sizer.w(14),
                    fontWeight: FontWeight.w600,
                    color: AppColor.black,
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: AppColor.textfieldColor,
                      width: 1.4,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: AppColor.textfieldColor,
                      width: 1.4,
                    ),
                  ),
                ),
              ),
          countryButtonStyle: CountryButtonStyle(
            flagSize: sizer.w(22),
            padding: EdgeInsets.only(left: sizer.w(20)),
          ),
          style: GoogleFonts.montserrat(
            fontSize: sizer.w(14),
            fontWeight: FontWeight.w600,
            color: AppColor.black,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColor.white,
            hintText: hintText ?? "Phone Number",
            hintStyle: GoogleFonts.montserrat(
              fontWeight: FontWeight.w500,
              fontSize: sizer.w(15),
              color: AppColor.sheltenGrey,
            ),
            contentPadding: EdgeInsets.symmetric(
              vertical: sizer.h(20),
              horizontal: sizer.w(16),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: AppColor.textfieldColor,
                width: 1.4,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: AppColor.textfieldColor,
                width: 1.4,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.red),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.red),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: AppColor.textfieldColor,
                width: 1.4,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
