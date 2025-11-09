class InputValidators {
  static String? validateFirstName(String value) {
    if (value.trim().isEmpty) return 'First name is required';
    final nameRegExp = RegExp(r'^[A-Za-z\s]{2,}$');
    if (!nameRegExp.hasMatch(value)) return 'Enter a valid name (min 2 letters)';
    return null;
  }

   static String? validateEmail(String value) {
    if (value.trim().isEmpty) return 'Email is required';
    final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$');
    if (!emailRegExp.hasMatch(value)) return 'Enter a valid email address';
    return null;
  }

  static String? validatePassword(String value) {
    if (value.isEmpty) return 'Password is required';
    if (value.length < 6) return 'Password must be at least 6 characters long';
    final passwordRegExp = RegExp(r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{6,}$');
    if (!passwordRegExp.hasMatch(value)) {
      return 'Password must include at least one letter and one number';
    }
    return null;
  }

  static String? validateConfirmPassword(String value, String originalPassword) {
    if (value.isEmpty) return 'Confirm your password';
    if (value != originalPassword) return 'Passwords do not match';
    return null;
  }
}
