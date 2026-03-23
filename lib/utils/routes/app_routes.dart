import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/features/authentication/views/screens/account_verification_screen.dart';
import 'package:seer_app_driver_side/features/authentication/views/screens/create_password_screen.dart';
import 'package:seer_app_driver_side/features/authentication/views/screens/enable_location_screen.dart';
import 'package:seer_app_driver_side/features/authentication/views/screens/otp_verification_screen.dart';
import 'package:seer_app_driver_side/features/authentication/views/screens/forgot_pass_screen.dart';
import 'package:seer_app_driver_side/features/authentication/views/screens/login_screen.dart';
import 'package:seer_app_driver_side/features/booking_section/views/screens/booking_detail_screen.dart';
import 'package:seer_app_driver_side/features/booking_section/views/screens/booking_map_screen.dart';
import 'package:seer_app_driver_side/features/bottom_bar/view/bottom_bar.dart';
import 'package:seer_app_driver_side/features/chatting/views/screens/chat_details_screen.dart';
import 'package:seer_app_driver_side/features/chatting/model/chat_model.dart';
import 'package:seer_app_driver_side/features/onboardign/view/onboarding_screen.dart';
import 'package:seer_app_driver_side/features/profile/views/screens/change_language_screen.dart';
import 'package:seer_app_driver_side/features/profile/views/screens/change_password_screen.dart';
import 'package:seer_app_driver_side/features/profile/views/screens/feedback_screen.dart';
import 'package:seer_app_driver_side/features/profile/views/screens/help_support_screen.dart';
import 'package:seer_app_driver_side/features/profile/views/screens/my_profile_screen.dart';
import 'package:seer_app_driver_side/features/profile/views/screens/notification_screen.dart';
import 'package:seer_app_driver_side/features/profile/views/screens/privacy_policy_screen.dart';
import 'package:seer_app_driver_side/features/profile/views/screens/terms_and_condition_screen.dart';
import 'package:seer_app_driver_side/features/splash/splashScreen/views/splash_screen_view.dart';
import 'package:seer_app_driver_side/utils/components/back_button_handler/back_button_handler.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';

class AppRouter {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();
  static Widget _wrapWithBackButtonHandler(Widget child) {
    return BackButtonHandler(child: child);
  }

  static Page _buildTransitionPage(
    BuildContext context,
    GoRouterState state,
    Widget child,
  ) {
    return CustomTransitionPage(
      key: state.pageKey,
      transitionDuration: const Duration(milliseconds: 350),
      child: _wrapWithBackButtonHandler(child),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curvedAnimation = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );

        return FadeTransition(
          opacity: curvedAnimation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.08, 0.0), // slide from right
              end: Offset.zero,
            ).animate(curvedAnimation),
            child: ScaleTransition(
              scale: Tween<double>(
                begin: 0.96,
                end: 1.0,
              ).animate(curvedAnimation),
              child: child,
            ),
          ),
        );
      },
    );
  }

  static GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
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
        pageBuilder: (context, state) {
          final origin = state.extra as String;

          return _buildTransitionPage(
            context,
            state,
            ForgotPassScreen(origin: origin),
          );
        },
      ),

      GoRoute(
        name: RouteConstants.createPassword,
        path: AppRoutes.createPassword,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          final origin = extra['origin'] as String;
          final phoneNumber = extra['phoneNumber'] as String;
          return _buildTransitionPage(
            context,
            state,
            CreatePasswordScreen(origin: origin, phoneNumber: phoneNumber),
          );
        },
      ),
      GoRoute(
        name: RouteConstants.otpVerification,
        path: AppRoutes.otpVerification,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          final origin = extra['origin'] as String;
          final phoneNumber = extra['phoneNumber'] as String;
          return _buildTransitionPage(
            context,
            state,
            OtpVerificationScreen(origin: origin, phoneNumber: phoneNumber),
          );
        },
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
        pageBuilder: (context, state) {
          final chatData = state.extra as ChatModel;
          return _buildTransitionPage(
            context,
            state,
            ChatDetailsScreen(chatData: chatData),
          );
        },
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
        pageBuilder: (context, state) {
          final bookingId = state.extra as String?;
          return _buildTransitionPage(
            context,
            state,
            BookingDetailScreen(bookingId: bookingId),
          );
        },
      ),
      GoRoute(
        name: RouteConstants.bookingMapDetail,
        path: AppRoutes.bookingMapDetail,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, BookingMapScreen()),
      ),
      GoRoute(
        name: RouteConstants.changeLanguage,
        path: AppRoutes.changeLanguage,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, ChangeLanguageScreen()),
      ),
    ],
  );
}
