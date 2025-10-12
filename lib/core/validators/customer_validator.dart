/// Validator class for customer data
class CustomerValidator {
  // Private constructor to prevent instantiation
  CustomerValidator._();

  /// Validates mobile number format
  /// Accepts: +1234567890, 1234567890, +91 12345 67890, etc.
  /// Minimum 10 digits required
  static bool isValidMobile(String mobile) {
    if (mobile.isEmpty) return false;
    
    // Remove all non-digit characters except +
    final cleaned = mobile.replaceAll(RegExp(r'[^\d+]'), '');
    
    // Check if it has at least 10 digits
    final digits = cleaned.replaceAll('+', '');
    return digits.length >= 10;
  }

  /// Validates email format
  /// Uses RFC 5322 compliant regex (simplified)
  static bool isValidEmail(String email) {
    if (email.isEmpty) return false;
    
    return RegExp(
      r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$",
    ).hasMatch(email);
  }

  /// Validates customer name
  /// Name should be at least 2 characters and contain only letters, spaces, and common characters
  static bool isValidName(String name) {
    if (name.trim().isEmpty) return false;
    if (name.trim().length < 2) return false;
    
    // Allow letters, spaces, dots, apostrophes, hyphens
    return RegExp(r"^[a-zA-Z\s.\-']+$").hasMatch(name);
  }

  /// Validates customer name with length requirements
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Customer name is required';
    }
    
    if (value.trim().length < 2) {
      return 'Name must be at least 2 characters';
    }
    
    if (value.trim().length > 100) {
      return 'Name must not exceed 100 characters';
    }
    
    if (!isValidName(value)) {
      return 'Name can only contain letters, spaces, and common characters';
    }
    
    return null;
  }

  /// Validates mobile number with detailed error message
  static String? validateMobile(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Mobile number is required';
    }
    
    if (!isValidMobile(value)) {
      return 'Please enter a valid mobile number (minimum 10 digits)';
    }
    
    return null;
  }

  /// Validates email with detailed error message
  static String? validateEmail(String? value) {
    // Email is optional, so null or empty is valid
    if (value == null || value.trim().isEmpty) {
      return null;
    }
    
    if (!isValidEmail(value)) {
      return 'Please enter a valid email address';
    }
    
    return null;
  }

  /// Validates notes field
  static String? validateNotes(String? value) {
    // Notes are optional
    if (value == null || value.trim().isEmpty) {
      return null;
    }
    
    if (value.length > 500) {
      return 'Notes must not exceed 500 characters';
    }
    
    return null;
  }

  /// Clean/normalize mobile number
  /// Removes spaces, dashes, parentheses but keeps + for country code
  static String cleanMobile(String mobile) {
    return mobile.replaceAll(RegExp(r'[\s\-\(\)]'), '');
  }

  /// Clean/normalize email
  /// Converts to lowercase and trims whitespace
  static String cleanEmail(String email) {
    return email.trim().toLowerCase();
  }

  /// Clean/normalize name
  /// Trims whitespace and capitalizes first letter of each word
  static String cleanName(String name) {
    final trimmed = name.trim();
    return trimmed.split(' ')
        .where((word) => word.isNotEmpty)
        .map((word) => word[0].toUpperCase() + word.substring(1).toLowerCase())
        .join(' ');
  }
}

