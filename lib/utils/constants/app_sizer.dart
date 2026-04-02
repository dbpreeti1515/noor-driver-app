import 'package:flutter/material.dart';

class AppSizer {
  static late double width;
  static late double height;

  AppSizer(BuildContext context) {
    width = MediaQuery.sizeOf(context).width;
    height = MediaQuery.sizeOf(context).height;
  }
  double w(double inputWidth) => width * (inputWidth / 430);

  double h(double inputHeight) => height * (inputHeight / 932);
}
