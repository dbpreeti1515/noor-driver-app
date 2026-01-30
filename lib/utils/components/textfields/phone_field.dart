import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:seer_app_driver_side/utils/validators/validators.dart';

import '../../constants/app_sizer.dart';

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
    return PhoneFormField(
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

      countrySelectorNavigator: CountrySelectorNavigator.draggableBottomSheet(
        backgroundColor: Colors.white,
        titleStyle: GoogleFonts.montserrat(
          fontSize: sizer.w(14),
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
        subtitleStyle: GoogleFonts.montserrat(
          fontSize: sizer.w(14),
          fontWeight: FontWeight.w600,
          color: Colors.grey,
        ),
        searchBoxDecoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          prefixIcon: Padding(
            padding: EdgeInsets.all(sizer.w(13)),
            child: Icon(Icons.search),
          ),
          hintText: 'Phone Number',
          hintStyle: TextStyle(
            fontFamily: GoogleFonts.montserrat().fontFamily,
            fontWeight: FontWeight.w500,
            fontSize: sizer.w(20),
            color: Colors.grey,
          ),
          contentPadding: const EdgeInsets.symmetric(
            vertical: 14,
            horizontal: 16,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),

            borderSide: BorderSide(color: Colors.grey, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.white12, width: 1),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.red, width: 1),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.grey, width: 1),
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
        color: Colors.black,
      ),
      decoration: InputDecoration(
        enabled: true,
        filled: true,
        fillColor: Colors.white,
        hintText: hintText,
        hintStyle: GoogleFonts.montserrat(
          fontWeight: FontWeight.w400,
          fontSize: sizer.w(14),
          color: Colors.grey,
        ),
        contentPadding: EdgeInsets.symmetric(
          vertical: sizer.h(14),
          horizontal: sizer.w(16),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.white24, width: 1),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.red, width: 1),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey, width: 1),
        ),
      ),
    );
  }
}
