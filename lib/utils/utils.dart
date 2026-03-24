import 'dart:ui';
import 'package:flutter/material.dart';
import 'constants/app_colors.dart';
import 'constants/enum.dart';

class ColorUtils {
  static BookingTripsStatus getStatusValue(String? status) {
    if (status == null) return BookingTripsStatus.scheduled;
    return BookingTripsStatus.values.firstWhere(
      (e) => e.name.toLowerCase() == status.replaceAll('_', '').toLowerCase(),
      orElse: () => BookingTripsStatus.scheduled,
    );
  }

  static Color getTripStatusColor(BookingTripsStatus status) {
    switch (status) {
      case BookingTripsStatus.scheduled:
        return AppColor.hightlightIcon;
      case BookingTripsStatus.completed:
        return AppColor.containerColor;
      case BookingTripsStatus.cancel:
        return AppColor.redIcon;
    }
  }

  static TripEnums getTripLocationStatusValue(String? status) {
    if (status == null) return TripEnums.pending;
    return TripEnums.values.firstWhere(
      (e) => e.name.toLowerCase() == status.replaceAll('_', '').toLowerCase(),
      orElse: () => TripEnums.pending,
    );
  }

  static Color getTripLocationStatusColor(TripEnums status) {
    switch (status) {
      case TripEnums.pending:
        return AppColor.hightlightIcon;
      case TripEnums.arrived:
        return AppColor.containerColor;
      case TripEnums.completed:
        return AppColor.greenText;
      case TripEnums.cancel:
        return AppColor.redIcon;
    }
  }
}

class TripEnumUtils {
  static TripEnums getTripEnum(String? status) {
    switch (status) {
      case 'pending':
        return TripEnums.pending;
      case 'arrived':
        return TripEnums.arrived;
      case 'completed':
        return TripEnums.completed;
      case 'cancel':
        return TripEnums.cancel;
      default:
        return TripEnums.pending;
    }
  }
}
