/// 📋 Form validation helpers - make sure everything's in order!
///
/// Just like Tom Nook checks your loan application, these validators
/// make sure your forms are filled out correctly! No typos allowed! 🦝✅
class ACUIValidators {
  ACUIValidators._();

  /// 📧 Email validator - is it a real email address?
  ///
  /// Example:
  /// ```dart
  /// ACUITextField(
  ///   onChanged: (value) {
  ///     if (!ACUIValidators.isValidEmail(value)) {
  ///       print('Oops! That doesn\'t look like an email!');
  ///     }
  ///   },
  /// );
  /// ```
  static bool isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }

  /// 📱 Phone validator - is it a real phone number?
  /// Accepts various formats: +1234567890, (123) 456-7890, etc.
  static bool isValidPhone(String phone) {
    // Remove all non-digit characters
    final digitsOnly = phone.replaceAll(RegExp(r'\D'), '');
    // Should be between 10-15 digits
    return digitsOnly.length >= 10 && digitsOnly.length <= 15;
  }

  /// 🔒 Password strength checker - is it strong enough?
  /// Returns 0 (weak) to 4 (super strong)!
  ///
  /// Example:
  /// ```dart
  /// final strength = ACUIValidators.passwordStrength('MyPassword123!');
  /// if (strength >= 3) {
  ///   print('Strong password! K.K. Slider approves! 🎸');
  /// }
  /// ```
  static int passwordStrength(String password) {
    if (password.isEmpty) return 0;

    var strength = 0;

    // Length check
    if (password.length >= 8) strength++;
    if (password.length >= 12) strength++;

    // Contains uppercase
    if (password.contains(RegExp(r'[A-Z]'))) strength++;

    // Contains lowercase
    if (password.contains(RegExp(r'[a-z]'))) strength++;

    // Contains number
    if (password.contains(RegExp(r'[0-9]'))) strength++;

    // Contains special character
    if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) strength++;

    return (strength / 6 * 4).round().clamp(0, 4);
  }

  /// 📏 Length validator - is it the right size?
  static bool isValidLength(String text, {int min = 0, int? max}) {
    if (text.length < min) return false;
    if (max != null && text.length > max) return false;
    return true;
  }

  /// 🔢 Number validator - is it actually a number?
  static bool isValidNumber(String text) {
    return double.tryParse(text) != null;
  }

  /// 💰 Bells validator - is it a valid amount of bells?
  /// Must be a positive number!
  static bool isValidBells(String amount) {
    final value = double.tryParse(amount);
    return value != null && value >= 0;
  }

  /// 🎯 URL validator - is it a real website address?
  static bool isValidUrl(String url) {
    final urlRegex = RegExp(
      r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$',
    );
    return urlRegex.hasMatch(url);
  }

  /// ✨ Required field validator - can't be empty!
  ///
  /// Example:
  /// ```dart
  /// final error = ACUIValidators.required(nameText);
  /// if (error != null) {
  ///   // Show error message
  /// }
  /// ```
  static String? required(String? value, {String? fieldName}) {
    if (value == null || value.trim().isEmpty) {
      return '${fieldName ?? "This field"} is required! 🌟';
    }
    return null;
  }

  /// 📧 Email field validator - for forms!
  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required! 📧';
    }
    if (!isValidEmail(value)) {
      return 'That doesn\'t look like a valid email! 🤔';
    }
    return null;
  }

  /// 🔒 Password field validator - for forms!
  static String? password(String? value, {int minLength = 8}) {
    if (value == null || value.isEmpty) {
      return 'Password is required! 🔒';
    }
    if (value.length < minLength) {
      return 'Password must be at least $minLength characters! 💪';
    }
    final strength = passwordStrength(value);
    if (strength < 2) {
      return 'Password is too weak! Add numbers or symbols! ⚡';
    }
    return null;
  }
}
