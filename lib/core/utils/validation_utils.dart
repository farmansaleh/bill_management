/// Validation utility functions for the LuxView Billing app
class ValidationUtils {
  /// Validate email address
  static bool isValidEmail(String? email) {
    if (email == null || email.isEmpty) return false;
    
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }

  /// Validate phone number (flexible format)
  static bool isValidPhone(String? phone) {
    if (phone == null || phone.isEmpty) return false;
    
    // Remove common separators
    final cleaned = phone.replaceAll(RegExp(r'[\s\-\(\)\+]'), '');
    
    // Check if it's all digits and has reasonable length (7-15 digits)
    return RegExp(r'^\d{7,15}$').hasMatch(cleaned);
  }

  /// Validate US phone number
  static bool isValidUSPhone(String? phone) {
    if (phone == null || phone.isEmpty) return false;
    
    final cleaned = phone.replaceAll(RegExp(r'[\s\-\(\)\+]'), '');
    return RegExp(r'^1?\d{10}$').hasMatch(cleaned);
  }

  /// Validate required field
  static String? validateRequired(String? value, {String fieldName = 'Field'}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  /// Validate email field
  static String? validateEmail(String? value, {bool required = true}) {
    if (!required && (value == null || value.isEmpty)) {
      return null;
    }
    
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    
    if (!isValidEmail(value)) {
      return 'Please enter a valid email address';
    }
    
    return null;
  }

  /// Validate phone field
  static String? validatePhone(String? value, {bool required = true}) {
    if (!required && (value == null || value.isEmpty)) {
      return null;
    }
    
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    
    if (!isValidPhone(value)) {
      return 'Please enter a valid phone number';
    }
    
    return null;
  }

  /// Validate minimum length
  static String? validateMinLength(
    String? value,
    int minLength, {
    String? fieldName,
  }) {
    if (value == null || value.isEmpty) {
      return null;
    }
    
    if (value.length < minLength) {
      return '${fieldName ?? 'Field'} must be at least $minLength characters';
    }
    
    return null;
  }

  /// Validate maximum length
  static String? validateMaxLength(
    String? value,
    int maxLength, {
    String? fieldName,
  }) {
    if (value == null || value.isEmpty) {
      return null;
    }
    
    if (value.length > maxLength) {
      return '${fieldName ?? 'Field'} must not exceed $maxLength characters';
    }
    
    return null;
  }

  /// Validate number
  static String? validateNumber(String? value, {bool required = true}) {
    if (!required && (value == null || value.isEmpty)) {
      return null;
    }
    
    if (value == null || value.isEmpty) {
      return 'Please enter a number';
    }
    
    if (double.tryParse(value) == null) {
      return 'Please enter a valid number';
    }
    
    return null;
  }

  /// Validate positive number
  static String? validatePositiveNumber(String? value, {bool required = true}) {
    if (!required && (value == null || value.isEmpty)) {
      return null;
    }
    
    final numberError = validateNumber(value, required: required);
    if (numberError != null) return numberError;
    
    final number = double.tryParse(value!);
    if (number != null && number <= 0) {
      return 'Please enter a positive number';
    }
    
    return null;
  }

  /// Validate number range
  static String? validateNumberRange(
    String? value,
    double min,
    double max, {
    bool required = true,
  }) {
    if (!required && (value == null || value.isEmpty)) {
      return null;
    }
    
    final numberError = validateNumber(value, required: required);
    if (numberError != null) return numberError;
    
    final number = double.tryParse(value!);
    if (number != null && (number < min || number > max)) {
      return 'Please enter a number between $min and $max';
    }
    
    return null;
  }

  /// Validate integer
  static String? validateInteger(String? value, {bool required = true}) {
    if (!required && (value == null || value.isEmpty)) {
      return null;
    }
    
    if (value == null || value.isEmpty) {
      return 'Please enter a number';
    }
    
    if (int.tryParse(value) == null) {
      return 'Please enter a whole number';
    }
    
    return null;
  }

  /// Validate URL
  static bool isValidUrl(String? url) {
    if (url == null || url.isEmpty) return false;
    
    final urlRegex = RegExp(
      r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$',
    );
    return urlRegex.hasMatch(url);
  }

  /// Validate ZIP code
  static bool isValidZipCode(String? zipCode) {
    if (zipCode == null || zipCode.isEmpty) return false;
    
    // US ZIP code: 5 digits or 5+4 format
    return RegExp(r'^\d{5}(-\d{4})?$').hasMatch(zipCode);
  }

  /// Validate tax ID / EIN
  static bool isValidTaxId(String? taxId) {
    if (taxId == null || taxId.isEmpty) return false;
    
    // US EIN format: XX-XXXXXXX
    final cleaned = taxId.replaceAll(RegExp(r'[\s\-]'), '');
    return RegExp(r'^\d{9}$').hasMatch(cleaned);
  }

  /// Validate invoice number format
  static bool isValidInvoiceNumber(String? invoiceNumber) {
    if (invoiceNumber == null || invoiceNumber.isEmpty) return false;
    
    // Allow alphanumeric with dashes and underscores
    return RegExp(r'^[A-Z0-9\-_]+$', caseSensitive: false).hasMatch(invoiceNumber);
  }

  /// Validate currency amount
  static String? validateCurrency(String? value, {bool required = true}) {
    if (!required && (value == null || value.isEmpty)) {
      return null;
    }
    
    if (value == null || value.isEmpty) {
      return 'Please enter an amount';
    }
    
    // Remove currency symbols and commas
    final cleaned = value.replaceAll(RegExp(r'[\$,]'), '');
    
    final number = double.tryParse(cleaned);
    if (number == null) {
      return 'Please enter a valid amount';
    }
    
    if (number < 0) {
      return 'Amount cannot be negative';
    }
    
    return null;
  }

  /// Validate percentage
  static String? validatePercentage(String? value, {bool required = true}) {
    if (!required && (value == null || value.isEmpty)) {
      return null;
    }
    
    final rangeError = validateNumberRange(value, 0, 100, required: required);
    if (rangeError != null) {
      return 'Please enter a percentage between 0 and 100';
    }
    
    return null;
  }

  /// Validate date is not in past
  static String? validateFutureDate(DateTime? date) {
    if (date == null) {
      return 'Please select a date';
    }
    
    if (date.isBefore(DateTime.now())) {
      return 'Date must be in the future';
    }
    
    return null;
  }

  /// Validate date is not in future
  static String? validatePastDate(DateTime? date) {
    if (date == null) {
      return 'Please select a date';
    }
    
    if (date.isAfter(DateTime.now())) {
      return 'Date must be in the past';
    }
    
    return null;
  }

  /// Validate date range
  static String? validateDateRange(DateTime? startDate, DateTime? endDate) {
    if (startDate == null || endDate == null) {
      return 'Please select both dates';
    }
    
    if (endDate.isBefore(startDate)) {
      return 'End date must be after start date';
    }
    
    return null;
  }

  /// Check if string contains only letters
  static bool isAlpha(String value) {
    return RegExp(r'^[a-zA-Z]+$').hasMatch(value);
  }

  /// Check if string contains only alphanumeric characters
  static bool isAlphanumeric(String value) {
    return RegExp(r'^[a-zA-Z0-9]+$').hasMatch(value);
  }

  /// Check if string contains only digits
  static bool isNumeric(String value) {
    return RegExp(r'^\d+$').hasMatch(value);
  }

  /// Validate password strength
  static String? validatePassword(String? value, {
    int minLength = 8,
    bool requireUppercase = true,
    bool requireLowercase = true,
    bool requireDigit = true,
    bool requireSpecialChar = true,
  }) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    
    if (value.length < minLength) {
      return 'Password must be at least $minLength characters';
    }
    
    if (requireUppercase && !RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Password must contain at least one uppercase letter';
    }
    
    if (requireLowercase && !RegExp(r'[a-z]').hasMatch(value)) {
      return 'Password must contain at least one lowercase letter';
    }
    
    if (requireDigit && !RegExp(r'\d').hasMatch(value)) {
      return 'Password must contain at least one digit';
    }
    
    if (requireSpecialChar && !RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
      return 'Password must contain at least one special character';
    }
    
    return null;
  }

  /// Validate matching fields (e.g., password confirmation)
  static String? validateMatch(String? value, String? matchValue, {
    String fieldName = 'Field',
    String matchFieldName = 'field',
  }) {
    if (value != matchValue) {
      return '$fieldName must match $matchFieldName';
    }
    return null;
  }
}


