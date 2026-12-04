enum UserRole {
  passenger,
  driver,
  supervisor;

  static UserRole fromString(String value) {
    switch (value.toLowerCase()) {
      case 'client':
        return UserRole.passenger;

      case 'driver':
        return UserRole.driver;

      case 'supervisor':
        return UserRole.supervisor;

      default:
        throw FormatException('Unknown user role: $value');
    }
  }
}

enum OtpPurpose { register, resetPassword }
