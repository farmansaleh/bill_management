import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';
import 'customer.dart';
import 'invoice_item.dart';
import 'specification.dart';

part 'invoice.freezed.dart';
part 'invoice.g.dart';

/// Invoice model for LuxView billing system
@freezed
@HiveType(typeId: 7)
class Invoice with _$Invoice {
  const factory Invoice({
    @HiveField(0) required String id,
    @HiveField(1) required String invoiceNumber,
    @HiveField(2) required Customer customer,
    @HiveField(3) required List<InvoiceItem> items,
    @HiveField(4) required DateTime issueDate,
    @HiveField(7) @Default(0.0) double subtotal,
    @HiveField(8) @Default(0.0) double taxRate,
    @HiveField(9) @Default(0.0) double taxAmount,
    @HiveField(10) @Default(0.0) double discountAmount,
    @HiveField(11) @Default(0.0) double totalAmount,
    @HiveField(12) String? notes,
    @HiveField(13) String? terms,
    @HiveField(14) String? paymentTerms,
    @HiveField(16) String? paymentMethod,
    @HiveField(17) String? reference,
    @HiveField(18) required DateTime createdAt,
    @HiveField(19) required DateTime updatedAt,
    @HiveField(20) @Default(0) int revision,
    @HiveField(21) String? pdfPath,
    @HiveField(22) @Default([]) List<Specification> specifications,
    @HiveField(23) String? deliveryAddress,
  }) = _Invoice;

  factory Invoice.fromJson(Map<String, dynamic> json) => _$InvoiceFromJson(json);
}

/// Invoice extension methods
extension InvoiceExtension on Invoice {
  /// Get formatted invoice number
  String get formattedInvoiceNumber {
    return 'INV-${invoiceNumber.padLeft(6, '0')}';
  }

  /// Get formatted issue date
  String get formattedIssueDate {
    return '${issueDate.day}/${issueDate.month}/${issueDate.year}';
  }

  /// Get formatted total amount
  String get formattedTotalAmount {
    return '₹${totalAmount.toStringAsFixed(2)}';
  }

  /// Get formatted subtotal
  String get formattedSubtotal {
    return '₹${subtotal.toStringAsFixed(2)}';
  }

  /// Get formatted tax amount
  String get formattedTaxAmount {
    return '₹${taxAmount.toStringAsFixed(2)}';
  }

  /// Get formatted discount amount
  String get formattedDiscountAmount {
    return '₹${discountAmount.toStringAsFixed(2)}';
  }

  /// Get total items count
  int get totalItems {
    return items.length;
  }

  /// Get total quantity
  int get totalQuantity {
    return items.fold(0, (sum, item) => sum + item.quantity.toInt());
  }

  /// Get total area (for aluminum fabrication)
  double get totalArea {
    return items.fold(0.0, (sum, item) => sum + item.totalArea);
  }

  /// Get formatted total area
  String get formattedTotalArea {
    return '${totalArea.toStringAsFixed(2)} sq ft';
  }

  /// Get customer display name
  String get customerDisplayName {
    return customer.displayName;
  }

  /// Get customer contact info
  String get customerContactInfo {
    return customer.contactInfo;
  }

  /// Get invoice summary
  String get summary {
    return '${formattedInvoiceNumber} • ${customerDisplayName} • ${formattedTotalAmount}';
  }

  /// Get invoice age in days
  int get ageInDays {
    final now = DateTime.now();
    return now.difference(issueDate).inDays;
  }

  /// Get next invoice number (for new invoices)
  static String generateInvoiceNumber() {
    final now = DateTime.now();
    final year = now.year.toString().substring(2);
    final month = now.month.toString().padLeft(2, '0');
    final day = now.day.toString().padLeft(2, '0');
    final timestamp = now.millisecondsSinceEpoch.toString().substring(8);
    return '$year$month$day$timestamp';
  }
}
