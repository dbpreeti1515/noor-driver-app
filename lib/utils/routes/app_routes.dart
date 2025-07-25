import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/features/authentication/views/screens/account_verification_screen.dart';
import 'package:seer_app_driver_side/features/authentication/views/screens/create_password_screen.dart';
import 'package:seer_app_driver_side/features/authentication/views/screens/enable_location_screen.dart';
import 'package:seer_app_driver_side/features/authentication/views/screens/forget_otp_verification_screen.dart';
import 'package:seer_app_driver_side/features/authentication/views/screens/forgot_pass_screen.dart';
import 'package:seer_app_driver_side/features/authentication/views/screens/login_screen.dart';
import 'package:seer_app_driver_side/features/booking_section/views/screens/booking_detail_screen.dart';
import 'package:seer_app_driver_side/features/booking_section/views/screens/booking_map_screen.dart';
import 'package:seer_app_driver_side/features/bottom_bar/view/bottom_bar.dart';
import 'package:seer_app_driver_side/features/chatting/views/screens/chat_details_screen.dart';
import 'package:seer_app_driver_side/features/onboardign/view/onboarding_screen.dart';
import 'package:seer_app_driver_side/features/profile/views/change_password_screen.dart';
import 'package:seer_app_driver_side/features/profile/views/feedback_screen.dart';
import 'package:seer_app_driver_side/features/profile/views/help_support_screen.dart';
import 'package:seer_app_driver_side/features/profile/views/my_profile_screen.dart';
import 'package:seer_app_driver_side/features/profile/views/notification_screen.dart';
import 'package:seer_app_driver_side/features/profile/views/privacy_policy_screen.dart';
import 'package:seer_app_driver_side/features/profile/views/terms_and_condition_screen.dart';
import 'package:seer_app_driver_side/features/splash/splashScreen/views/splash_screen_view.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';

class AppRouter {
  static Page _buildTransitionPage(
    BuildContext context,
    GoRouterState state,
    Widget child,
  ) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }

  static GoRouter router = GoRouter(
    routes: [
      GoRoute(
        name: RouteConstants.initialRoute,
        path: AppRoutes.initialRoute,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, SplashScreen()),
      ),
      GoRoute(
        name: RouteConstants.login,
        path: AppRoutes.login,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, LoginScreen()),
      ),

      GoRoute(
        name: RouteConstants.onboarding,
        path: AppRoutes.onboarding,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, OnboardingScreen()),
      ),

      GoRoute(
        name: RouteConstants.forgotPass,
        path: AppRoutes.forgotPass,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, ForgotPassScreen()),
      ),

      GoRoute(
        name: RouteConstants.createPassword,
        path: AppRoutes.createPassword,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, CreatePasswordScreen()),
      ),
      GoRoute(
        name: RouteConstants.forgetOtpVerification,
        path: AppRoutes.forgetOtpVerification,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              ForgetOtpVerificationScreen(),
            ),
      ),
      GoRoute(
        name: RouteConstants.enableLocation,
        path: AppRoutes.enableLocation,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, EnableLocationScreen()),
      ),
      GoRoute(
        name: RouteConstants.accountVerification,
        path: AppRoutes.accountVerification,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              AccountVerificationScreen(),
            ),
      ),
      GoRoute(
        name: RouteConstants.bottomBar,
        path: AppRoutes.bottomBar,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, BottomBarScreen()),
      ),
      GoRoute(
        name: RouteConstants.chatDetail,
        path: AppRoutes.chatDetail,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, ChatDetailsScreen()),
      ),
      GoRoute(
        name: RouteConstants.myProfile,
        path: AppRoutes.myProfile,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, MyProfileScreen()),
      ),
      GoRoute(
        name: RouteConstants.changePassword,
        path: AppRoutes.changePassword,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, ChangePasswordScreen()),
      ),
      GoRoute(
        name: RouteConstants.privacyPolicy,
        path: AppRoutes.privacyPolicy,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, PrivacyPolicyScreen()),
      ),
      GoRoute(
        name: RouteConstants.termsAndCondition,
        path: AppRoutes.termsAndCondition,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, TermsAndConditionScreen()),
      ),
      GoRoute(
        name: RouteConstants.notification,
        path: AppRoutes.notification,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, NotificationScreen()),
      ),
      GoRoute(
        name: RouteConstants.helpSupport,
        path: AppRoutes.helpSupport,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, HelpSupportScreen()),
      ),
      GoRoute(
        name: RouteConstants.feedback,
        path: AppRoutes.feedback,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, FeedbackScreen()),
      ),
      GoRoute(
        name: RouteConstants.bookingDetailScreen,
        path: AppRoutes.bookingDetailScreen,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, BookingDetailScreen()),
      ),
      GoRoute(
        name: RouteConstants.bookingMapDetail,
        path: AppRoutes.bookingMapDetail,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, BookingMapScreen()),
      ),
      // GoRoute(
      //   name: RouteConstants.otpVerification,
      //   path: AppRoutes.otpVerification,
      //   pageBuilder:
      //       (context, state) =>
      //           _buildTransitionPage(context, state, OtpVerificationScreen()),
      // ),
      // GoRoute(
      //   name: RouteConstants.deliveryDashboard,
      //   path: AppRoutes.deliveryDashboard,
      //   pageBuilder:
      //       (context, state) =>
      //           _buildTransitionPage(context, state, DeliveryDashboard()),
      // ),
      // GoRoute(
      //   name: RouteConstants.reviewBooking,
      //   path: AppRoutes.reviewBooking,
      //   pageBuilder:
      //       (context, state) =>
      //           _buildTransitionPage(context, state, ReviewBookingScreen()),
      // ),
      // GoRoute(
      //   name: RouteConstants.homeReviewBooking,
      //   path: AppRoutes.homeReviewBooking,
      //   pageBuilder:
      //       (context, state) =>
      //           _buildTransitionPage(context, state, HomeReviewBookingScreen()),
      // ),
      // GoRoute(
      //   name: RouteConstants.homescreen,
      //   path: AppRoutes.homescreen,
      //   pageBuilder:
      //       (context, state) =>
      //           _buildTransitionPage(context, state, Homescreen()),
      // ),
      // GoRoute(
      //   name: RouteConstants.profile,
      //   path: AppRoutes.profile,
      //   pageBuilder:
      //       (context, state) =>
      //           _buildTransitionPage(context, state, ProfileScreen()),
      // ),

      // GoRoute(
      //   name: RouteConstants.marketBottomBar,
      //   path: AppRoutes.marketBottomBar,
      //   pageBuilder:
      //       (context, state) =>
      //           _buildTransitionPage(context, state, MarketBottomBar()),
      // ),
      // // Market Place screens
      // GoRoute(
      //   name: RouteConstants.marketDashboard,
      //   path: AppRoutes.marketDashboard,
      //   pageBuilder:
      //       (context, state) =>
      //           _buildTransitionPage(context, state, MarketDashboard()),
      // ),
      // GoRoute(
      //   name: RouteConstants.productDetail,
      //   path: AppRoutes.productDetail,
      //   pageBuilder:
      //       (context, state) =>
      //           _buildTransitionPage(context, state, MarketProductDetail()),
      // ),

      // GoRoute(
      //   name: RouteConstants.marketCategory,
      //   path: AppRoutes.marketCategory,
      //   pageBuilder:
      //       (context, state) =>
      //           _buildTransitionPage(context, state, MarketCategoryScreen()),
      // ),
      // GoRoute(
      //   name: RouteConstants.marketChatting,
      //   path: AppRoutes.marketChatting,
      //   pageBuilder:
      //       (context, state) =>
      //           _buildTransitionPage(context, state, MarketChattingScreen()),
      // ),
      // GoRoute(
      //   name: RouteConstants.searchProduct,
      //   path: AppRoutes.searchProduct,
      //   pageBuilder:
      //       (context, state) =>
      //           _buildTransitionPage(context, state, SearchProduct()),
      // ),

      // //-------------------------seller side------------------------
      // GoRoute(
      //   name: RouteConstants.sellerBottomBar,
      //   path: AppRoutes.sellerBottomBar,
      //   pageBuilder:
      //       (context, state) =>
      //           _buildTransitionPage(context, state, SellerBottomBar()),
      // ),
      // GoRoute(
      //   name: RouteConstants.addProduct,
      //   path: AppRoutes.addProduct,
      //   pageBuilder:
      //       (context, state) =>
      //           _buildTransitionPage(context, state, AddProductScreen()),
      // ),
      // GoRoute(
      //   name: RouteConstants.sellerScreen,
      //   path: AppRoutes.sellerScreen,
      //   pageBuilder:
      //       (context, state) =>
      //           _buildTransitionPage(context, state, SellerScreen()),
      // ),
      // GoRoute(
      //   name: RouteConstants.sellerregistration1,
      //   path: AppRoutes.sellerregistration1,
      //   pageBuilder:
      //       (context, state) => _buildTransitionPage(
      //         context,
      //         state,
      //         SellerRegistration1Screen(),
      //       ),
      // ),
      // GoRoute(
      //   name: RouteConstants.sellerregistration2,
      //   path: AppRoutes.sellerregistration2,
      //   pageBuilder:
      //       (context, state) => _buildTransitionPage(
      //         context,
      //         state,
      //         SellerRegistration2BusinessScreen(),
      //       ),
      // ),
      // GoRoute(
      //   name: RouteConstants.sellerregistration3,
      //   path: AppRoutes.sellerregistration3,
      //   pageBuilder:
      //       (context, state) => _buildTransitionPage(
      //         context,
      //         state,
      //         SellerRegistration3VerifyScreen(),
      //       ),
      // ),
      // GoRoute(
      //   name: RouteConstants.sellerregistration4,
      //   path: AppRoutes.sellerregistration4,
      //   pageBuilder:
      //       (context, state) => _buildTransitionPage(
      //         context,
      //         state,
      //         SellerRegistration4TaxScreen(),
      //       ),
      // ),
      // GoRoute(
      //   name: RouteConstants.emptyNotifications,
      //   path: AppRoutes.emptyNotifications,
      //   pageBuilder:
      //       (context, state) =>
      //           _buildTransitionPage(context, state, Notifications()),
      // ),
    ],
  );
}
