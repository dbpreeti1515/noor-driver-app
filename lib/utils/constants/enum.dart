// -- Enum for HTTP Method --
enum HttpMethod { get, post, put, delete, patch }

enum SnackbarType { success, error, warning, info }

enum AppLanguage { en, ar, ur }

enum UserType { customer, driver, company }

enum BookingTripsStatus { completed, cancel, scheduled }

enum TripEnums { pending, arrived, completed, cancel }

enum BookingStage {
  arrivedAtPickup,
  pickupDocsAttached,
  verifyPickUpOtp,
  selectDropDetail,
  arrivedAtDrop,
  dropDocsAttached,
  verifyDropOtp,
  tripCompleted,
}
