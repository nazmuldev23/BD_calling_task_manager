class ApiUrls {
  static const String baseUrl =
      'https://task-management-nu-wheat-23.vercel.app/api/v1';

  // Authentication API
  static const String login = '$baseUrl/auth/signin';

  static const String signUp = '$baseUrl/auth/signup';

  static const String verifyOtp = '$baseUrl/auth/verify-otp';

  static const String forgotPassword = '$baseUrl/auth/forgot-password';

  static const String termsAndCondition = '$baseUrl/terms-and-conditions';

  static const String privacyPolicy = '$baseUrl/privacy-policy';

  static const String aboutUs = '$baseUrl/about-us';

  static const String tasks = "$baseUrl/tasks";

  static const String profile = "$baseUrl/user/profile";
  //
  // static const String resetPassword = '$baseUrl/reset-password';
}