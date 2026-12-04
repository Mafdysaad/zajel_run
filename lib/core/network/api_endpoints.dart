class ApiEndpoints {
  ApiEndpoints._();

  // Authentication
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String me = '/auth/me';
  static const String changePassword = '/auth/change-password';
  static const String logoutAll = '/auth/logout-all';
  static const String forgotPassword = '/auth/forgot-password';
  static const String verifyResetOTp = '/auth/verify-reset-otp';
  static const String resetPassword = '/auth/reset-password';

  // Profile
  static const String profile = '/profile';
  static const String updateProfile = '/auth/profile';

  // Trips
  static const String trips = '/trips';
  static const String tripDetails = '/trips/details';

  // Bookings
  static const String bookings = '/bookings';
  static const String createBooking = '/bookings/create';
}
