class ApiConstants {
  const ApiConstants._();
  static final baseUrls = _BaseUrls();
  static final endPoints = ApiEndPoints();
}

class _BaseUrls {
  const _BaseUrls();
  final String url = "https://seer-api-abdallah-noor.onrender.com/api/v1/";
}

class ApiEndPoints {
  const ApiEndPoints();
  final String loginEndpoint = "users/auth/login";
  final String registerEndpoint = "users/auth/register";
  final String forgotPasswordEndpoint = "users/auth/forgot-password";
  final String verifyOtpEndpoint = "users/auth/verify-otp";
  final String resetPasswordEndpoint = "users/auth/reset-password";
  final String resendOtp = "users/auth/send-otp";
  final String getProfileEndpoint = "users/me";
  final String logoutEndpoint = "users/auth/logout";
  final String updatePassword = "users/update-password";
  final String helpSupport = "users/help-support";
  final String notificationEndpoint = "users/notifications";
  // Mook apis
  final String scheduledTripsEndpoint = "scheduled/trips";
  final String completedTripsEndpoint = "scheduled/trips_completed";
  final String cancelledTripsEndpoint = "scheduled/trips_cancelled";
  final String bookingMapDetailEndpoint = "scheduled/trips";
  final String bookingStartTripEndpoint = "scheduled/trips";
  final String bookingEndTripEndpoint = "scheduled/trips";
  final String bookingCancelEndpoint = "scheduled/trips";
  final String bookingCompleteEndpoint = "users/bookings";
  final String bookingRatingEndpoint = "users/bookings";

  // Chat APIs
  final String chatListEndpoint = "users/chats";
  final String chatDetailsEndpoint = "users/chats/";
}
