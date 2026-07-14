class Validators {
  static String? required(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? minLength(String? value, int min, String fieldName) {
    if (value != null && value.trim().length < min) {
      return '$fieldName must be at least $min characters';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone number is required';
    }
    final phoneRegex = RegExp(r'^(0|\+84)[3-9][0-9]{8,9}$');
    if (!phoneRegex.hasMatch(value.trim())) {
      return 'Please enter a valid phone number (10-11 digits)';
    }
    return null;
  }

  static String? validateTaxCode(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Tax code is required';
    }
    final taxRegex = RegExp(r'^\d{10,13}$');
    if (!taxRegex.hasMatch(value.trim())) {
      return 'Tax code must be 10-13 digits';
    }
    return null;
  }

  static String? validateInstitutionName(String? value) {
    final requiredErr = required(value, 'Institution name');
    if (requiredErr != null) return requiredErr;
    return minLength(value!, 2, 'Institution name');
  }

  static String? validateLegalRepName(String? value) {
    final requiredErr = required(value, 'Legal representative name');
    if (requiredErr != null) return requiredErr;
    return minLength(value!, 2, 'Legal representative name');
  }

  static String? validateRegistrantName(String? value) {
    final requiredErr = required(value, 'Registrant name');
    if (requiredErr != null) return requiredErr;
    return minLength(value!, 2, 'Registrant name');
  }

  static String? validateAddress(String? value) {
    return required(value, 'Address');
  }
}
