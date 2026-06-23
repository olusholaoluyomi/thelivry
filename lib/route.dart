import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/layout/home.dart';
import 'package:thelivry_mobile_app/layout/partner.dart';
import 'package:thelivry_mobile_app/screens/auth/account_locked.dart';
import 'package:thelivry_mobile_app/screens/auth/forgot_password.dart';
import 'package:thelivry_mobile_app/screens/auth/login.dart';
import 'package:thelivry_mobile_app/screens/auth/reset_password.dart';
import 'package:thelivry_mobile_app/screens/auth/reset_pw_success.dart';
import 'package:thelivry_mobile_app/screens/auth/signup.dart';
import 'package:thelivry_mobile_app/screens/auth/signup_success.dart';
import 'package:thelivry_mobile_app/screens/auth/verify.dart';
import 'package:thelivry_mobile_app/screens/auth/verify_creds.dart';
import 'package:thelivry_mobile_app/screens/getting_started.dart';
import 'package:thelivry_mobile_app/screens/map.dart';
// import 'package:thelivry_mobile_app/screens/partner/kyc.dart';
// import 'package:thelivry_mobile_app/screens/partner/kyc_availability.dart';
// import 'package:thelivry_mobile_app/screens/partner/kyc_detail_submitted.dart';
// import 'package:thelivry_mobile_app/screens/partner/kyc_detailsubmitted_popup.dart';
// import 'package:thelivry_mobile_app/screens/partner/kyc_id_documents.dart';
// import 'package:thelivry_mobile_app/screens/partner/kyc_list.dart';
// import 'package:thelivry_mobile_app/screens/partner/kyc_operation_area.dart';
// import 'package:thelivry_mobile_app/screens/partner/kyc_personal_details.dart';
// import 'package:thelivry_mobile_app/screens/partner/kyc_transportation_type.dart';
import 'package:thelivry_mobile_app/screens/user/notification.dart';
import 'package:thelivry_mobile_app/screens/profile/change_password.dart';
import 'package:thelivry_mobile_app/screens/profile/chat_support.dart';
import 'package:thelivry_mobile_app/screens/profile/faq.dart';
import 'package:thelivry_mobile_app/screens/profile/personal_info.dart';
import 'package:thelivry_mobile_app/screens/profile/support.dart';
import 'package:thelivry_mobile_app/screens/profile/switch_profile.dart';
// import 'package:thelivry_mobile_app/screens/user/search_driver.dart';

Map<String, Widget Function(BuildContext)> routes = <String, WidgetBuilder>{
  HomeLayout.route: (ctx) => const HomeLayout(),
  MapScreen.route: (ctx) => const MapScreen(),
  PartnerHomeLayout.route: (ctx) => const PartnerHomeLayout(),
  // KYCScreen.route: (ctx) => const KYCScreen(),
  // KYCListScreen.route: (ctx) => const KYCListScreen(),
  // KYCPersonalDetailsScreen.route: (ctx) => const KYCPersonalDetailsScreen(),
  // KYCIDDocumentsScreen.route: (ctx) => const KYCIDDocumentsScreen(),
  // KYCOperationAreaScreen.route: (ctx) => const KYCOperationAreaScreen(),
  // KYCTransportationTypeScreen.route: (ctx) =>
  //     const KYCTransportationTypeScreen(),
  LoginScreen.route: (ctx) => const LoginScreen(),
  GettingStarted.route: (ctx) => const GettingStarted(),
  SignUpScreen.route: (ctx) => const SignUpScreen(),
  VerifyCredentialsScreen.route: (ctx) => const VerifyCredentialsScreen(),
  VerifyScreen.route: (ctx) => const VerifyScreen(),
  SignupSuccessScreen.route: (ctx) => const SignupSuccessScreen(),
  AccountLockedScreen.route: (ctx) => const AccountLockedScreen(),
  ForgotPasswordScreen.route: (ctx) => const ForgotPasswordScreen(),
  ResetPasswordScreen.route: (ctx) => const ResetPasswordScreen(),
  ResetPWSuccessScreen.route: (ctx) => const ResetPWSuccessScreen(),
  NotificationScreen.route: (ctx) => const NotificationScreen(),
  SwitchProfileScreen.route: (ctx) => const SwitchProfileScreen(),
  SupportScreen.route: (ctx) => const SupportScreen(),
  ChatSupportScreen.route: (ctx) => const ChatSupportScreen(),
  FAQScreen.route: (ctx) => const FAQScreen(),
  PersonalInfoScreen.route: (ctx) => const PersonalInfoScreen(),
  ChangePasswordScreen.route: (ctx) => const ChangePasswordScreen(),
  // KycDetailSubmittedScreen.route: (ctx) => const KycDetailSubmittedScreen(),
  // KycDetailSubmittedPopup.route: (ctx) => const KycDetailSubmittedPopup(),
  // KycAvailability.route: (ctx) => const KycAvailability(),
  // SearchDriver.route: (ctx) => const SearchDriver(),
};
