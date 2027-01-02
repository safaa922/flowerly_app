abstract final class AppEndpoints {
  AppEndpoints._();

  static const String baseUrl = 'https://flower.elevateegy.com/api/v1/';

  // Authentication endpoints
  static const String login = 'auth/signin';
  static const String register = 'auth/signup';
  static const String verifyResetCode = 'auth/verifyResetCode';
  static const String forgotPassword = 'auth/forgotPassword';
  static const String resetPassword = 'auth/resetPassword';
  static const String changePassword = 'auth/change-password';
  static const String uploadPhoto = 'auth/upload-photo';
  static const String getLoggedUserData = 'auth/profile-data';
  static const String logout = 'auth/logout';
  static const String deleteMe = 'auth/deleteMe';
  static const String editProfile = 'auth/editProfile';
  

}