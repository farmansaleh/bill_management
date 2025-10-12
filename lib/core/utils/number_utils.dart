import 'dart:math' as math;
import 'package:intl/intl.dart';

/// Number utility functions for the LuxView Billing app
class AppNumberUtils {
  /// Format number as currency (e.g., ₹1,234.56)
  static String formatCurrency(double amount, {String symbol = '₹', int decimals = 2}) {
    final formatter = NumberFormat('#,##0.${'0' * decimals}', 'en_US');
    return '$symbol${formatter.format(amount)}';
  }

  /// Format number with commas (e.g., 1,234.56)
  static String formatNumber(double number, {int decimals = 2}) {
    final formatter = NumberFormat('#,##0.${'0' * decimals}', 'en_US');
    return formatter.format(number);
  }

  /// Format number as percentage (e.g., 12.5%)
  static String formatPercentage(double value, {int decimals = 1}) {
    return '${value.toStringAsFixed(decimals)}%';
  }

  /// Format number as integer with commas (e.g., 1,234)
  static String formatInteger(int number) {
    final formatter = NumberFormat('#,##0', 'en_US');
    return formatter.format(number);
  }

  /// Parse currency string to double
  static double? parseCurrency(String value) {
    try {
      // Remove currency symbol and commas
      final cleaned = value.replaceAll(RegExp(r'[^\d.]'), '');
      return double.parse(cleaned);
    } catch (e) {
      return null;
    }
  }

  /// Calculate percentage
  static double calculatePercentage(double value, double total) {
    if (total == 0) return 0;
    return (value / total) * 100;
  }

  /// Calculate percentage of a value
  static double percentageOf(double percentage, double value) {
    return (percentage / 100) * value;
  }

  /// Calculate tax amount
  static double calculateTax(double amount, double taxRate) {
    return (amount * taxRate) / 100;
  }

  /// Calculate discount amount
  static double calculateDiscount(double amount, double discountPercentage) {
    return (amount * discountPercentage) / 100;
  }

  /// Calculate amount after discount
  static double applyDiscount(double amount, double discountPercentage) {
    return amount - calculateDiscount(amount, discountPercentage);
  }

  /// Calculate amount after tax
  static double applyTax(double amount, double taxRate) {
    return amount + calculateTax(amount, taxRate);
  }

  /// Calculate total with tax and discount
  static double calculateTotal({
    required double subtotal,
    double discountPercentage = 0,
    double taxRate = 0,
  }) {
    final afterDiscount = applyDiscount(subtotal, discountPercentage);
    return applyTax(afterDiscount, taxRate);
  }

  /// Round to decimal places
  static double roundTo(double value, int decimals) {
    final mod = math.pow(10.0, decimals).toDouble();
    return (value * mod).round() / mod;
  }

  /// Round to 2 decimal places
  static double roundToTwo(double value) {
    return roundTo(value, 2);
  }

  /// Format file size (bytes to KB, MB, GB)
  static String formatFileSize(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    } else if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    } else if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    } else {
      return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
    }
  }

  /// Format compact number (e.g., 1.2K, 3.4M)
  static String formatCompact(double number) {
    if (number < 1000) {
      return number.toStringAsFixed(0);
    } else if (number < 1000000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    } else if (number < 1000000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else {
      return '${(number / 1000000000).toStringAsFixed(1)}B';
    }
  }

  /// Check if number is valid
  static bool isValidNumber(String value) {
    try {
      double.parse(value);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Check if number is positive
  static bool isPositive(double value) {
    return value > 0;
  }

  /// Check if number is negative
  static bool isNegative(double value) {
    return value < 0;
  }

  /// Get absolute value
  static double abs(double value) {
    return value.abs();
  }

  /// Calculate average
  static double average(List<double> numbers) {
    if (numbers.isEmpty) return 0;
    return numbers.reduce((a, b) => a + b) / numbers.length;
  }

  /// Calculate sum
  static double sum(List<double> numbers) {
    if (numbers.isEmpty) return 0;
    return numbers.reduce((a, b) => a + b);
  }

  /// Find maximum
  static double max(List<double> numbers) {
    if (numbers.isEmpty) return 0;
    return numbers.reduce((a, b) => a > b ? a : b);
  }

  /// Find minimum
  static double min(List<double> numbers) {
    if (numbers.isEmpty) return 0;
    return numbers.reduce((a, b) => a < b ? a : b);
  }

  /// Format area (square feet)
  static String formatArea(double area) {
    return '${formatNumber(area)} sq ft';
  }

  /// Format dimensions
  static String formatDimensions(double width, double height, {String unit = '"'}) {
    return '${formatNumber(width)}$unit × ${formatNumber(height)}$unit';
  }

  /// Calculate area
  static double calculateArea(double width, double height) {
    return width * height;
  }

  /// Convert inches to feet
  static double inchesToFeet(double inches) {
    return inches / 12;
  }

  /// Convert feet to inches
  static double feetToInches(double feet) {
    return feet * 12;
  }

  /// Calculate square feet from inches
  static double squareFeet(double widthInches, double heightInches) {
    return (widthInches * heightInches) / 144;
  }

  /// Format as ordinal (1st, 2nd, 3rd, etc.)
  static String ordinal(int number) {
    if (number % 100 >= 11 && number % 100 <= 13) {
      return '${number}th';
    }
    switch (number % 10) {
      case 1:
        return '${number}st';
      case 2:
        return '${number}nd';
      case 3:
        return '${number}rd';
      default:
        return '${number}th';
    }
  }

  /// Clamp value between min and max
  static double clamp(double value, double min, double max) {
    if (value < min) return min;
    if (value > max) return max;
    return value;
  }

  /// Linear interpolation
  static double lerp(double start, double end, double t) {
    return start + (end - start) * t;
  }
}

/// Extension on num for convenient number utilities
extension NumExtensions on num {
  /// Format as currency
  String get currency => AppNumberUtils.formatCurrency(toDouble());

  /// Format as percentage
  String get percentage => AppNumberUtils.formatPercentage(toDouble());

  /// Format with commas
  String get formatted => AppNumberUtils.formatNumber(toDouble());

  /// Format as compact number
  String get compact => AppNumberUtils.formatCompact(toDouble());

  /// Round to 2 decimal places
  double get roundToTwo => AppNumberUtils.roundToTwo(toDouble());
}

