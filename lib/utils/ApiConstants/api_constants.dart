class ApiConstants {
  const ApiConstants._();
  static final baseUrls = _BaseUrls();
  static final endPoints = ApiEndPoints();
}

class _BaseUrls {
  const _BaseUrls();
  // final String url = "https://seer-api-abdallah-noor.onrender.com/api/v1/";  //old
  final String url = "https://seerbackend-syub5.ondigitalocean.app/api/v1/";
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
  final String cmsContent = "content";

  // Bookings section
  final String getDriverBookings = "driver/bookings";
  final String getDriverBookingDetail = "driver/booking";

  // Chat Section
  final String getAllMesseges = "chat/trip";
  final String sendMessage = "chat/trip";

  // Trip Flow
  final String arriveAtPickup = "driver/bookings/tripId/arrived-pickup";
  final String uploadProof = "driver/bookings/tripId/upload-document";
  final String verifyPickupOtp = "driver/bookings/tripId/verify-pickup-otp";
  final String arrivedDelivery = "driver/bookings/tripId/arrived-delivery";
  final String verifyDeliveryOtp = "driver/bookings/tripId/verify-delivery-otp";
  final String resendTripOtp = "driver/bookings/tripId/resend-otp";

  // Mock apis (keeping for backward compatibility or future use)
  final String scheduledTripsEndpoint = "scheduled/trips";
  final String completedTripsEndpoint = "scheduled/trips_completed";
  final String cancelledTripsEndpoint = "scheduled/trips_cancelled";

  // Chat APIs
  final String chatListEndpoint = "users/chats";
  final String chatDetailsEndpoint = "users/chats/";
}
