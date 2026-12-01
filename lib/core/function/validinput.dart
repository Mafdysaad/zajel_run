class Validators {
  static String? validateEmailOrPhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email or phone number is required';
    }

    final input = value.trim();

    // Email validation
    final emailRegex = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$');

    // Egyptian phone number validation
    final phoneRegex = RegExp(r'^(01)[0125][0-9]{8}$');

    if (emailRegex.hasMatch(input) || phoneRegex.hasMatch(input)) {
      return null;
    }

    return 'Enter a valid email or phone number';
  }

  static String? validInput(
    String? value,
    int max,
    int min,
    String type, {
    String? comparing,
  }) {
    final input = value?.trim() ?? '';

    // Username Validation
    if (type == 'username') {
      if (input.isEmpty) {
        return 'Please enter your username';
      }

      if (!RegExp(r'^[a-zA-Z0-9_]+$').hasMatch(input)) {
        return 'Username can contain only letters, numbers and underscore';
      }
    }

    // Email Validation
    if (type == 'email') {
      if (input.isEmpty) {
        return 'Please enter your email';
      }

      if (!RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(input)) {
        return 'Please enter a valid email';
      }
    }

    // Phone Validation
    if (type == 'phone') {
      if (input.isEmpty) {
        return 'Please enter your phone number';
      }

      if (!RegExp(r'^\+?[0-9]{7,15}$').hasMatch(input)) {
        return 'Please enter a valid phone number';
      }
    }
    //login password
    if (type == 'loginPassword') {
      if (input.isEmpty) {
        return 'Please enter your password';
      }
    }

    // Password Validation
    if (type == 'password') {
      if (input.isEmpty) {
        return 'Please enter your password';
      }

      if (input.length < min) {
        return 'Password must be at least $min characters';
      }

      if (input.length > max) {
        return 'Password must not exceed $max characters';
      }

      final passwordRegex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).+$');

      if (!passwordRegex.hasMatch(input)) {
        return 'Password must contain uppercase, lowercase and a number';
      }
    }

    // Confirm Password Validation
    if (type == 'confirmPassword') {
      if (input.isEmpty) {
        return 'Please confirm your password';
      }

      if (input != comparing) {
        return 'Passwords do not match';
      }
    }

    // General Length Validation
    if (input.isEmpty) {
      return 'This field is required';
    }

    if (input.length < min) {
      return 'Minimum length is $min characters';
    }

    if (input.length > max) {
      return 'Maximum length is $max characters';
    }

    return null;
  }
}
