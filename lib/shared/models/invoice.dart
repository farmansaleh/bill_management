import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';
import 'customer.dart';
import 'product.dart';
import 'invoice_item.dart';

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
    @HiveField(5) DateTime? dueDate,
    @HiveField(6) @Default(PaymentStatus.pending) PaymentStatus paymentStatus,
    @HiveField(7) @Default(0.0) double subtotal,
    @HiveField(8) @Default(0.0) double taxRate,
    @HiveField(9) @Default(0.0) double taxAmount,
    @HiveField(10) @Default(0.0) double discountAmount,
    @HiveField(11) @Default(0.0) double totalAmount,
    @HiveField(12) String? notes,
    @HiveField(13) String? terms,
    @HiveField(14) String? paymentTerms,
    @HiveField(15) DateTime? paidDate,
    @HiveField(16) String? paymentMethod,
    @HiveField(17) String? reference,
    @HiveField(18) required DateTime createdAt,
    @HiveField(19) required DateTime updatedAt,
    @HiveField(20) @Default(0) int revision,
    @HiveField(21) String? pdfPath,
  }) = _Invoice;

  factory Invoice.fromJson(Map<String, dynamic> json) => _$InvoiceFromJson(json);
}

/// Payment status enumeration
@HiveType(typeId: 8)
enum PaymentStatus {
  @HiveField(0)
  pending,
  @HiveField(1)
  partial,
  @HiveField(2)
  paid,
  @HiveField(3)
  overdue,
  @HiveField(4)
  cancelled,
  @HiveField(5)
  refunded,
}

/// Invoice extension methods
extension InvoiceExtension on Invoice {
  /// Get formatted invoice number
  String get formattedInvoiceNumber {
    return 'INV-${invoiceNumber.padLeft(6, '0')}';
  }


  /// Get payment status display name
  String get paymentStatusDisplayName {
    switch (paymentStatus) {
      case PaymentStatus.pending:
        return 'Pending';
      case PaymentStatus.partial:
        return 'Partial';
      case PaymentStatus.paid:
        return 'Paid';
      case PaymentStatus.overdue:
        return 'Overdue';
      case PaymentStatus.cancelled:
        return 'Cancelled';
      case PaymentStatus.refunded:
        return 'Refunded';
    }
  }

  /// Check if invoice is paid
  bool get isPaid => paymentStatus == PaymentStatus.paid;


  /// Get formatted issue date
  String get formattedIssueDate {
    return '${issueDate.day}/${issueDate.month}/${issueDate.year}';
  }

  /// Get formatted due date
  String get formattedDueDate {
    if (dueDate == null) return 'No due date';
    return '${dueDate!.day}/${dueDate!.month}/${dueDate!.year}';
  }

  /// Check if invoice is overdue
  bool get isOverdue {
    if (dueDate == null || isPaid) return false;
    return DateTime.now().isAfter(dueDate!);
  }

  /// Get days until due (negative if overdue)
  int get daysUntilDue {
    if (dueDate == null) return 0;
    return dueDate!.difference(DateTime.now()).inDays;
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


  /// Get payment status color (for UI)
  String get paymentStatusColor {
    switch (paymentStatus) {
      case PaymentStatus.pending:
        return 'orange';
      case PaymentStatus.partial:
        return 'blue';
      case PaymentStatus.paid:
        return 'green';
      case PaymentStatus.overdue:
        return 'red';
      case PaymentStatus.cancelled:
        return 'grey';
      case PaymentStatus.refunded:
        return 'purple';
    }
  }

  /// Check if invoice can be edited
  bool get canBeEdited {
    return !isPaid;
  }

  /// Check if invoice can be paid
  bool get canBePaid {
    return !isPaid;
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
