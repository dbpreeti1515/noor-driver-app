import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'arb/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('ur'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Seer Driver'**
  String get appTitle;

  /// No description provided for @noDataFound.
  ///
  /// In en, this message translates to:
  /// **'No Data Found!'**
  String get noDataFound;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get somethingWentWrong;

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfile;

  /// No description provided for @enterYourName.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get enterYourName;

  /// No description provided for @enterYourPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number'**
  String get enterYourPhoneNumber;

  /// No description provided for @enterYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get enterYourEmail;

  /// No description provided for @enterYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enterYourPassword;

  /// No description provided for @createNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Create new password'**
  String get createNewPassword;

  /// No description provided for @enterYourConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your confirm password'**
  String get enterYourConfirmPassword;

  /// No description provided for @writeYourMessageHere.
  ///
  /// In en, this message translates to:
  /// **'Write your message here...'**
  String get writeYourMessageHere;

  /// No description provided for @chat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chat;

  /// No description provided for @bookingDetail.
  ///
  /// In en, this message translates to:
  /// **'Booking Detail'**
  String get bookingDetail;

  /// No description provided for @bookings.
  ///
  /// In en, this message translates to:
  /// **'Bookings'**
  String get bookings;

  /// No description provided for @locationPermissionNotGranted.
  ///
  /// In en, this message translates to:
  /// **'Location permission not granted'**
  String get locationPermissionNotGranted;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @youAreHere.
  ///
  /// In en, this message translates to:
  /// **'You are here'**
  String get youAreHere;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @end.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get end;

  /// No description provided for @enterContactPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter contact phone number'**
  String get enterContactPhoneNumber;

  /// No description provided for @enterEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter email'**
  String get enterEmail;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @pickup.
  ///
  /// In en, this message translates to:
  /// **'Pick-Up'**
  String get pickup;

  /// No description provided for @dropoff.
  ///
  /// In en, this message translates to:
  /// **'Drop-Off'**
  String get dropoff;

  /// No description provided for @inputAccept500.
  ///
  /// In en, this message translates to:
  /// **'Input should accept up to 500 characters'**
  String get inputAccept500;

  /// No description provided for @haveAnyQuery.
  ///
  /// In en, this message translates to:
  /// **'Have any query?'**
  String get haveAnyQuery;

  /// No description provided for @scheduledTrips.
  ///
  /// In en, this message translates to:
  /// **'Scheduled Trips'**
  String get scheduledTrips;

  /// No description provided for @completedTrips.
  ///
  /// In en, this message translates to:
  /// **'Completed Trips'**
  String get completedTrips;

  /// No description provided for @onboardingHeading1_1.
  ///
  /// In en, this message translates to:
  /// **'Easy & Secure Registration'**
  String get onboardingHeading1_1;

  /// No description provided for @onboardingHeading1_2.
  ///
  /// In en, this message translates to:
  /// **'Smart Trip Management'**
  String get onboardingHeading1_2;

  /// No description provided for @onboardingHeading1_3.
  ///
  /// In en, this message translates to:
  /// **'Safe & Verified Deliveries'**
  String get onboardingHeading1_3;

  /// No description provided for @onboardingDesc1.
  ///
  /// In en, this message translates to:
  /// **'Sign up quickly with phone or email, complete your KYC with Absher verification to ensure compliance and get approved for trips.'**
  String get onboardingDesc1;

  /// No description provided for @onboardingDesc2.
  ///
  /// In en, this message translates to:
  /// **'Review available trips, bid your price, and manage multiple drop points with real-time navigation and status updates.'**
  String get onboardingDesc2;

  /// No description provided for @onboardingDesc3.
  ///
  /// In en, this message translates to:
  /// **'Start trips and confirm deliveries securely with OTPs. Capture parcel photos for proof at pickup and delivery to keep everything transparent.'**
  String get onboardingDesc3;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @q1Satisfied.
  ///
  /// In en, this message translates to:
  /// **'Q1: How satisfied are you with your overall experience using the App?'**
  String get q1Satisfied;

  /// No description provided for @q2ChatHelpful.
  ///
  /// In en, this message translates to:
  /// **'Q2: Did you find the chat feature helpful for communication?'**
  String get q2ChatHelpful;

  /// No description provided for @q3AddedFeatures.
  ///
  /// In en, this message translates to:
  /// **'Q3: What features would you like to see added in future updates?'**
  String get q3AddedFeatures;

  /// No description provided for @q4NavigateApp.
  ///
  /// In en, this message translates to:
  /// **'Q4: How easy was it to navigate the app?'**
  String get q4NavigateApp;

  /// No description provided for @q5Comments.
  ///
  /// In en, this message translates to:
  /// **'Q5: Additional comments or suggestions.'**
  String get q5Comments;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get changeLanguage;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @areYouSureChangeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to change the language?'**
  String get areYouSureChangeLanguage;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @driver.
  ///
  /// In en, this message translates to:
  /// **'Driver'**
  String get driver;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack;

  /// No description provided for @signInToContinue.
  ///
  /// In en, this message translates to:
  /// **'Sign In to continue'**
  String get signInToContinue;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @forgotpass.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotpass;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dontHaveAccount;

  /// No description provided for @signup.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signup;

  /// No description provided for @forgotYourPass.
  ///
  /// In en, this message translates to:
  /// **'Forgot Your Password?'**
  String get forgotYourPass;

  /// No description provided for @forgetDescription.
  ///
  /// In en, this message translates to:
  /// **'We\'ve got you covered. Enter your registered email to reset your password. We will send an OTP code to your email for the next steps.'**
  String get forgetDescription;

  /// No description provided for @contactPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Contact Phone Number'**
  String get contactPhoneNumber;

  /// No description provided for @fullname.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullname;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @otpVerification.
  ///
  /// In en, this message translates to:
  /// **'OTP Verification'**
  String get otpVerification;

  /// No description provided for @resendOtp.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get resendOtp;

  /// No description provided for @verifyOtp.
  ///
  /// In en, this message translates to:
  /// **'Verify OTP'**
  String get verifyOtp;

  /// No description provided for @saveDetails.
  ///
  /// In en, this message translates to:
  /// **'Save Details'**
  String get saveDetails;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get currentPassword;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @termsAndCondition.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get termsAndCondition;

  /// No description provided for @notification.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get notification;

  /// No description provided for @enableLocation.
  ///
  /// In en, this message translates to:
  /// **'Enable Location'**
  String get enableLocation;

  /// No description provided for @enableLocationDescription.
  ///
  /// In en, this message translates to:
  /// **'To enable location, show we will know your location.'**
  String get enableLocationDescription;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @supportAndLegal.
  ///
  /// In en, this message translates to:
  /// **'Support & Legal'**
  String get supportAndLegal;

  /// No description provided for @setting.
  ///
  /// In en, this message translates to:
  /// **'Setting'**
  String get setting;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @helpAndFeedback.
  ///
  /// In en, this message translates to:
  /// **'Help & Feedback'**
  String get helpAndFeedback;

  /// No description provided for @okay.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get okay;

  /// No description provided for @enable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get enable;

  /// No description provided for @maybeLater.
  ///
  /// In en, this message translates to:
  /// **'May be Later'**
  String get maybeLater;

  /// No description provided for @createNewPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Create New Password'**
  String get createNewPasswordHint;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPasswordHint;

  /// No description provided for @resendCodeIn.
  ///
  /// In en, this message translates to:
  /// **'You can resend the code in '**
  String get resendCodeIn;

  /// No description provided for @seconds.
  ///
  /// In en, this message translates to:
  /// **' seconds'**
  String get seconds;

  /// No description provided for @createPassword.
  ///
  /// In en, this message translates to:
  /// **'Create Password'**
  String get createPassword;

  /// No description provided for @createPassDescription.
  ///
  /// In en, this message translates to:
  /// **'Create a strong password to secure your account. Use at least 8 characters, including uppercase letters, numbers, and special symbols.'**
  String get createPassDescription;

  /// No description provided for @passwordChangedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully!'**
  String get passwordChangedSuccess;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @getOtp.
  ///
  /// In en, this message translates to:
  /// **'Get OTP'**
  String get getOtp;

  /// No description provided for @forgotOtpVerification.
  ///
  /// In en, this message translates to:
  /// **'Forgot Otp Verification'**
  String get forgotOtpVerification;

  /// No description provided for @forgotOtpDescription.
  ///
  /// In en, this message translates to:
  /// **'We\'ve sent a One-Time Password (OTP) to your Phone number. Please enter the OTP to proceed with resetting your password.'**
  String get forgotOtpDescription;

  /// No description provided for @accountVerification.
  ///
  /// In en, this message translates to:
  /// **'Account Verification'**
  String get accountVerification;

  /// No description provided for @accountVerificationDescription.
  ///
  /// In en, this message translates to:
  /// **'Your account is currently under verification by our team. You’ll receive a notification once the process is complete. Please check back later for updates.'**
  String get accountVerificationDescription;

  /// No description provided for @helpSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get helpSupport;

  /// No description provided for @howCanWeHelpYou.
  ///
  /// In en, this message translates to:
  /// **'How can we help you?'**
  String get howCanWeHelpYou;

  /// No description provided for @feedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get feedback;

  /// No description provided for @alert.
  ///
  /// In en, this message translates to:
  /// **'Alert'**
  String get alert;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @logoutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get logoutConfirm;

  /// No description provided for @allNotification.
  ///
  /// In en, this message translates to:
  /// **'All Notification'**
  String get allNotification;

  /// No description provided for @chatNotifications.
  ///
  /// In en, this message translates to:
  /// **'Chat Notifications'**
  String get chatNotifications;

  /// No description provided for @chatNotificationsDesc.
  ///
  /// In en, this message translates to:
  /// **'Receive notifications when a new message arrives.'**
  String get chatNotificationsDesc;

  /// No description provided for @startTrip.
  ///
  /// In en, this message translates to:
  /// **'Start Trip'**
  String get startTrip;

  /// No description provided for @arrivedPickUp.
  ///
  /// In en, this message translates to:
  /// **'Arrived at Pickup Location'**
  String get arrivedPickUp;

  /// No description provided for @attachDeliveryDocs.
  ///
  /// In en, this message translates to:
  /// **'Attach Delivery Documents'**
  String get attachDeliveryDocs;

  /// No description provided for @confirmLogout.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out?'**
  String get confirmLogout;

  /// No description provided for @pickUpOtpInstruction.
  ///
  /// In en, this message translates to:
  /// **'Please enter the 4 digit OTP sent to the sender’s mobile number'**
  String get pickUpOtpInstruction;

  /// No description provided for @arrivedDropOff.
  ///
  /// In en, this message translates to:
  /// **'Arrived at Delivery Location'**
  String get arrivedDropOff;

  /// No description provided for @dropOffOtpInstruction.
  ///
  /// In en, this message translates to:
  /// **'Enter 4 digit OTP sent to receiver’s number'**
  String get dropOffOtpInstruction;

  /// No description provided for @selectDeliveryAddress.
  ///
  /// In en, this message translates to:
  /// **'Select a Delivery Address'**
  String get selectDeliveryAddress;

  /// No description provided for @selectAddressDescription.
  ///
  /// In en, this message translates to:
  /// **'Select an address from below to start delivering on that address.'**
  String get selectAddressDescription;

  /// No description provided for @receiverName.
  ///
  /// In en, this message translates to:
  /// **'Receiver Name'**
  String get receiverName;

  /// No description provided for @dropOffDate.
  ///
  /// In en, this message translates to:
  /// **'Drop-Off Date'**
  String get dropOffDate;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @dropOffTime.
  ///
  /// In en, this message translates to:
  /// **'Drop-Off Time'**
  String get dropOffTime;

  /// No description provided for @selectAndStartDelivery.
  ///
  /// In en, this message translates to:
  /// **'Select and Start Delivery'**
  String get selectAndStartDelivery;

  /// No description provided for @tripCompletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Trip Completed Successfully!'**
  String get tripCompletedSuccess;

  /// No description provided for @tripCompletedDesc.
  ///
  /// In en, this message translates to:
  /// **'Your effort is greatly appreciated! The cargo has reached its destination.'**
  String get tripCompletedDesc;

  /// No description provided for @goToBookings.
  ///
  /// In en, this message translates to:
  /// **'Go to Bookings'**
  String get goToBookings;

  /// No description provided for @errUnexpected.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred. Please try again.'**
  String get errUnexpected;

  /// No description provided for @errEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'The email address is already in use by another account.'**
  String get errEmailInUse;

  /// No description provided for @errInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'The email address is invalid.'**
  String get errInvalidEmail;

  /// No description provided for @errWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'The password is too weak.'**
  String get errWeakPassword;

  /// No description provided for @errUserDisabled.
  ///
  /// In en, this message translates to:
  /// **'This user has been disabled.'**
  String get errUserDisabled;

  /// No description provided for @errUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'User not found.'**
  String get errUserNotFound;

  /// No description provided for @errWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password.'**
  String get errWrongPassword;

  /// No description provided for @errTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please try again later.'**
  String get errTooManyRequests;

  /// No description provided for @errInvalidRequest.
  ///
  /// In en, this message translates to:
  /// **'Invalid request parameter.'**
  String get errInvalidRequest;

  /// No description provided for @vtrInvalidContact.
  ///
  /// In en, this message translates to:
  /// **'Invalid contact phone number.'**
  String get vtrInvalidContact;

  /// No description provided for @errUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Operation not allowed. Please contact support.'**
  String get errUnauthorized;

  /// No description provided for @errTimeout.
  ///
  /// In en, this message translates to:
  /// **'Request timed out. Please try again later.'**
  String get errTimeout;

  /// No description provided for @errSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed. Please try again.'**
  String get errSignInFailed;

  /// No description provided for @errNoInternet.
  ///
  /// In en, this message translates to:
  /// **'No Internet Connection.'**
  String get errNoInternet;

  /// No description provided for @errInternalServer.
  ///
  /// In en, this message translates to:
  /// **'Internal server error. Please try again later.'**
  String get errInternalServer;

  /// No description provided for @errInvalidVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Invalid verification code.'**
  String get errInvalidVerificationCode;

  /// No description provided for @errQuotaExceeded.
  ///
  /// In en, this message translates to:
  /// **'Quota exceeded. Please contact support.'**
  String get errQuotaExceeded;

  /// No description provided for @errCommunication.
  ///
  /// In en, this message translates to:
  /// **'Error During Communication'**
  String get errCommunication;

  /// No description provided for @errInvalidInput.
  ///
  /// In en, this message translates to:
  /// **'Invalid Input'**
  String get errInvalidInput;

  /// No description provided for @writeUs.
  ///
  /// In en, this message translates to:
  /// **'Write Us :'**
  String get writeUs;

  /// No description provided for @errUnexpectedFormat.
  ///
  /// In en, this message translates to:
  /// **'An unexpected format error occurred. Please check your input.'**
  String get errUnexpectedFormat;

  /// No description provided for @errInvalidEmailFormat.
  ///
  /// In en, this message translates to:
  /// **'The email address format is invalid. Please enter a valid email.'**
  String get errInvalidEmailFormat;

  /// No description provided for @errInvalidPhoneFormat.
  ///
  /// In en, this message translates to:
  /// **'The provided phone number format is invalid. Please enter a valid number.'**
  String get errInvalidPhoneFormat;

  /// No description provided for @errInvalidDateFormat.
  ///
  /// In en, this message translates to:
  /// **'The date format is invalid. Please enter a valid date.'**
  String get errInvalidDateFormat;

  /// No description provided for @errInvalidUrlFormat.
  ///
  /// In en, this message translates to:
  /// **'The URL format is invalid. Please enter a valid URL.'**
  String get errInvalidUrlFormat;

  /// No description provided for @errInvalidCreditCardFormat.
  ///
  /// In en, this message translates to:
  /// **'The credit card format is invalid. Please enter a valid credit card number.'**
  String get errInvalidCreditCardFormat;

  /// No description provided for @errInvalidNumericFormat.
  ///
  /// In en, this message translates to:
  /// **'The input should be a valid numeric format.'**
  String get errInvalidNumericFormat;

  /// No description provided for @errPlatformInvalidArgument.
  ///
  /// In en, this message translates to:
  /// **'Invalid argument provided to the authentication method.'**
  String get errPlatformInvalidArgument;

  /// No description provided for @errPlatformOperationNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'The sign-in provider is disabled for your Firebase project.'**
  String get errPlatformOperationNotAllowed;

  /// No description provided for @errPlatformSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'The Firebase session cookie has expired. Please sign in again.'**
  String get errPlatformSessionExpired;

  /// No description provided for @errPlatformUidExists.
  ///
  /// In en, this message translates to:
  /// **'The provided user ID is already in use by another user.'**
  String get errPlatformUidExists;

  /// No description provided for @enableLocationPermissionFromSettings.
  ///
  /// In en, this message translates to:
  /// **'Please enable location permission from settings.'**
  String get enableLocationPermissionFromSettings;

  /// No description provided for @locationPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Location permission is required to continue.'**
  String get locationPermissionRequired;

  /// No description provided for @failedToRequestLocationPermission.
  ///
  /// In en, this message translates to:
  /// **'Failed to request location permission.'**
  String get failedToRequestLocationPermission;

  /// No description provided for @validationenteremail.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email address'**
  String get validationenteremail;

  /// No description provided for @validationvalidemail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address'**
  String get validationvalidemail;

  /// No description provided for @validationenterpassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get validationenterpassword;

  /// No description provided for @validationcreateNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your new password'**
  String get validationcreateNewPassword;

  /// No description provided for @validationpasswordlength.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters long'**
  String get validationpasswordlength;

  /// No description provided for @validationpassworduppercase.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one uppercase letter'**
  String get validationpassworduppercase;

  /// No description provided for @validationpasswordlowercase.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one lowercase letter'**
  String get validationpasswordlowercase;

  /// No description provided for @validationpasswordnumber.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one number'**
  String get validationpasswordnumber;

  /// No description provided for @validationpasswordspecialchar.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one special character'**
  String get validationpasswordspecialchar;

  /// No description provided for @validationenterfullname.
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name'**
  String get validationenterfullname;

  /// No description provided for @validationfullnameinvalid.
  ///
  /// In en, this message translates to:
  /// **'Full name must contain only letters and spaces (2-50 characters)'**
  String get validationfullnameinvalid;

  /// No description provided for @validationentercontactno.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid contact no'**
  String get validationentercontactno;

  /// No description provided for @validationconfirmpassword.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get validationconfirmpassword;

  /// No description provided for @validationpasswordsnotmatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get validationpasswordsnotmatch;

  /// No description provided for @validationenterotp.
  ///
  /// In en, this message translates to:
  /// **'Please enter OTP'**
  String get validationenterotp;

  /// No description provided for @validationotplength.
  ///
  /// In en, this message translates to:
  /// **'OTP must be 4 digits'**
  String get validationotplength;

  /// No description provided for @validationotponlynumbers.
  ///
  /// In en, this message translates to:
  /// **'OTP must contain only numbers'**
  String get validationotponlynumbers;

  /// No description provided for @validationfieldempty.
  ///
  /// In en, this message translates to:
  /// **'Field cannot be empty'**
  String get validationfieldempty;

  /// No description provided for @pressAgainToExit.
  ///
  /// In en, this message translates to:
  /// **'Press again to exit'**
  String get pressAgainToExit;

  /// No description provided for @noInternetConnection.
  ///
  /// In en, this message translates to:
  /// **'No Internet Connection'**
  String get noInternetConnection;

  /// No description provided for @noInternetDescription.
  ///
  /// In en, this message translates to:
  /// **'You are currently offline. Please check your internet connection and try again.'**
  String get noInternetDescription;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get resendCode;

  /// No description provided for @otpVerificationDescription.
  ///
  /// In en, this message translates to:
  /// **'We\'ve sent a One-Time Password (OTP) to your phone number. Please enter the OTP to proceed with verifying your account.'**
  String get otpVerificationDescription;

  /// No description provided for @serverError.
  ///
  /// In en, this message translates to:
  /// **'Server Error'**
  String get serverError;

  /// No description provided for @attention.
  ///
  /// In en, this message translates to:
  /// **'Attention!'**
  String get attention;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @ohSnap.
  ///
  /// In en, this message translates to:
  /// **'Oh Snap!'**
  String get ohSnap;

  /// No description provided for @somethingWentWrongTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get somethingWentWrongTryAgain;

  /// No description provided for @noTripFound.
  ///
  /// In en, this message translates to:
  /// **'No Trip Found'**
  String get noTripFound;

  /// No description provided for @youAreCurrentlyOffline.
  ///
  /// In en, this message translates to:
  /// **'You are currently offline.'**
  String get youAreCurrentlyOffline;

  /// No description provided for @chooseAnOption.
  ///
  /// In en, this message translates to:
  /// **'Choose an option'**
  String get chooseAnOption;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @additionalComment.
  ///
  /// In en, this message translates to:
  /// **'Additional Comment'**
  String get additionalComment;

  /// No description provided for @enableNotifications.
  ///
  /// In en, this message translates to:
  /// **'Enable Notifications'**
  String get enableNotifications;

  /// No description provided for @notificationsAreDisabledEnableNotificationPermissionToReceiveAlerts.
  ///
  /// In en, this message translates to:
  /// **'Notifications are disabled. Enable notification permission to receive alerts.'**
  String
  get notificationsAreDisabledEnableNotificationPermissionToReceiveAlerts;

  /// No description provided for @privacyPolicyNotFound.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy not found'**
  String get privacyPolicyNotFound;

  /// No description provided for @termsAndConditionNotFound.
  ///
  /// In en, this message translates to:
  /// **'Terms and Condition not found'**
  String get termsAndConditionNotFound;

  /// No description provided for @tripIdNotFound.
  ///
  /// In en, this message translates to:
  /// **'Trip ID not found'**
  String get tripIdNotFound;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @pleaseUploadAtLeastOneImage.
  ///
  /// In en, this message translates to:
  /// **'Please upload at least one image'**
  String get pleaseUploadAtLeastOneImage;

  /// No description provided for @pleaseEnterAValid4DigitOtp.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid 4 digit OTP'**
  String get pleaseEnterAValid4DigitOtp;

  /// No description provided for @tripOrDeliveryDetailsMissing.
  ///
  /// In en, this message translates to:
  /// **'Trip or delivery details missing'**
  String get tripOrDeliveryDetailsMissing;

  /// No description provided for @pleaseEnterValidOtp.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid OTP'**
  String get pleaseEnterValidOtp;

  /// No description provided for @tripDetailNotFound.
  ///
  /// In en, this message translates to:
  /// **'Trip details not found'**
  String get tripDetailNotFound;

  /// No description provided for @pickUp.
  ///
  /// In en, this message translates to:
  /// **'Pick-Up'**
  String get pickUp;

  /// No description provided for @dropOff.
  ///
  /// In en, this message translates to:
  /// **'Drop-Off'**
  String get dropOff;

  /// No description provided for @arrivedAtPickup.
  ///
  /// In en, this message translates to:
  /// **'Arrived at Pickup Location'**
  String get arrivedAtPickup;

  /// No description provided for @arrivedAtDrop.
  ///
  /// In en, this message translates to:
  /// **'Arrived at Delivery Location'**
  String get arrivedAtDrop;

  /// No description provided for @customer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get customer;

  /// No description provided for @attachDocs.
  ///
  /// In en, this message translates to:
  /// **'Attach Documents'**
  String get attachDocs;

  /// No description provided for @senderOtpNotice.
  ///
  /// In en, this message translates to:
  /// **'Please enter the 4 digit OTP sent to the sender’s mobile number'**
  String get senderOtpNotice;

  /// No description provided for @receiverOtpNotice.
  ///
  /// In en, this message translates to:
  /// **'Enter 4 digit OTP sent to receiver’s number'**
  String get receiverOtpNotice;

  /// No description provided for @selectAddressDesc.
  ///
  /// In en, this message translates to:
  /// **'Select an address from below to start delivering on that address.'**
  String get selectAddressDesc;

  /// No description provided for @tripCompleted.
  ///
  /// In en, this message translates to:
  /// **'Trip Completed Successfully!'**
  String get tripCompleted;

  /// No description provided for @returnToHome.
  ///
  /// In en, this message translates to:
  /// **'Return to Home'**
  String get returnToHome;

  /// No description provided for @senderName.
  ///
  /// In en, this message translates to:
  /// **'Sender Name'**
  String get senderName;

  /// No description provided for @pickupDate.
  ///
  /// In en, this message translates to:
  /// **'Pickup Date'**
  String get pickupDate;

  /// No description provided for @pickupTime.
  ///
  /// In en, this message translates to:
  /// **'Pickup Time'**
  String get pickupTime;

  /// No description provided for @receiverNumber.
  ///
  /// In en, this message translates to:
  /// **'Receiver Number'**
  String get receiverNumber;

  /// No description provided for @orderType.
  ///
  /// In en, this message translates to:
  /// **'Order Type'**
  String get orderType;

  /// No description provided for @approximateWeight.
  ///
  /// In en, this message translates to:
  /// **'Approximate Weight'**
  String get approximateWeight;

  /// No description provided for @lengthWidthHeight.
  ///
  /// In en, this message translates to:
  /// **'Length x Width x Height'**
  String get lengthWidthHeight;

  /// No description provided for @deliveryProductDescription.
  ///
  /// In en, this message translates to:
  /// **'Delivery Product Description'**
  String get deliveryProductDescription;

  /// No description provided for @didntReceiveOtpResendOtp.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive OTP? Resend OTP'**
  String get didntReceiveOtpResendOtp;

  /// No description provided for @passwordChangedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully!'**
  String get passwordChangedSuccessfully;

  /// No description provided for @saveAddresses.
  ///
  /// In en, this message translates to:
  /// **'Save Addresses'**
  String get saveAddresses;

  /// No description provided for @onTheWay.
  ///
  /// In en, this message translates to:
  /// **'On The Way'**
  String get onTheWay;

  /// No description provided for @inDelivery.
  ///
  /// In en, this message translates to:
  /// **'In Delivery'**
  String get inDelivery;

  /// No description provided for @accepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get accepted;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelled;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @arrived.
  ///
  /// In en, this message translates to:
  /// **'Arrived'**
  String get arrived;

  /// No description provided for @hi.
  ///
  /// In en, this message translates to:
  /// **'Hi'**
  String get hi;

  /// No description provided for @say.
  ///
  /// In en, this message translates to:
  /// **'Say'**
  String get say;

  /// No description provided for @you.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get you;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @noTripFoundDescription.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any trips yet.'**
  String get noTripFoundDescription;

  /// No description provided for @contactNumber.
  ///
  /// In en, this message translates to:
  /// **'Contact Number'**
  String get contactNumber;

  /// No description provided for @tripId.
  ///
  /// In en, this message translates to:
  /// **'Trip ID'**
  String get tripId;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'ur'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
