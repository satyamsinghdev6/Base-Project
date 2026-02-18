import 'dart:core';

class AppValidators {
  // ==========================================================
  // 🔹 REQUIRED FIELD
  // ==========================================================

  static String? required(String? value, {String field = "Field"}) {
    if (value == null || value.trim().isEmpty) {
      return "$field is required";
    }
    return null;
  }

  // ==========================================================
  // 🔹 EMAIL
  // ==========================================================

  static final RegExp _emailRegExp =
  RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

  static String? email(String? value,
      {bool isRequired = true}) {
    final v = value?.trim() ?? '';

    if (!isRequired && v.isEmpty) return null;

    if (v.isEmpty) return "Email is required";

    if (!_emailRegExp.hasMatch(v)) {
      return "Invalid email format";
    }

    return null;
  }

  // ==========================================================
  // 🔹 PHONE (8–15 DIGITS)
  // ==========================================================

  static String? phone(String? value,
      {bool isRequired = true}) {
    final v = value?.trim() ?? '';

    if (!isRequired && v.isEmpty) return null;

    if (v.isEmpty) return "Phone number is required";

    final digits = v.replaceAll('+', '');

    if (digits.length < 8 || digits.length > 15) {
      return "Phone number must be 8–15 digits";
    }

    return null;
  }

  // ==========================================================
  // 🔹 MOBILE REGEX (Strict)
  // ==========================================================

  static final RegExp _mobileRegExp = RegExp(
    r'^(?:\+?\d{1,3})?[\s-]?\(?\d{3}\)?[\s-]?\d{3}[\s-]?\d{4}$',
  );

  static String? mobile(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Mobile number is required";
    }

    if (!_mobileRegExp.hasMatch(value)) {
      return "Invalid mobile number format";
    }

    return null;
  }

  // ==========================================================
  // 🔹 PASSWORD (Strong)
  // ==========================================================

  static String? password(String? value,
      {int minLength = 6,
        bool requireUppercase = false,
        bool requireNumber = false,
        bool requireSpecialChar = false}) {
    final v = value ?? '';

    if (v.isEmpty) return "Password is required";

    if (v.length < minLength) {
      return "Password must be at least $minLength characters";
    }

    if (requireUppercase &&
        !RegExp(r'[A-Z]').hasMatch(v)) {
      return "Must include uppercase letter";
    }

    if (requireNumber &&
        !RegExp(r'\d').hasMatch(v)) {
      return "Must include a number";
    }

    if (requireSpecialChar &&
        !RegExp(r'[!@#\$&*~]').hasMatch(v)) {
      return "Must include special character";
    }

    return null;
  }

  // ==========================================================
  // 🔹 ZIP CODE
  // ==========================================================

  static String? zipCode(String? value,
      {bool isRequired = true,
        int minLength = 5,
        int maxLength = 6}) {
    final v = value?.trim() ?? '';

    if (!isRequired && v.isEmpty) return null;

    if (v.isEmpty) return "Zip code is required";

    if (!RegExp(r'^\d+$').hasMatch(v)) {
      return "Zip code must contain digits only";
    }

    if (v.length < minLength) {
      return "Minimum $minLength digits required";
    }

    if (v.length > maxLength) {
      return "Maximum $maxLength digits allowed";
    }

    return null;
  }



}
