import '../../core/utils/number_utils.dart';

/// Helper class for invoice and pricing calculations
class CalculationHelper {
  /// Calculate line item subtotal
  static double calculateLineSubtotal({
    required double quantity,
    required double unitPrice,
  }) {
    return AppNumberUtils.roundToTwo(quantity * unitPrice);
  }

  /// Calculate line item total with discount and tax
  static double calculateLineTotal({
    required double quantity,
    required double unitPrice,
    double discountAmount = 0,
    double taxRate = 0,
  }) {
    final subtotal = calculateLineSubtotal(
      quantity: quantity,
      unitPrice: unitPrice,
    );
    
    final afterDiscount = subtotal - discountAmount;
    final taxAmount = (afterDiscount * taxRate) / 100;
    
    return AppNumberUtils.roundToTwo(afterDiscount + taxAmount);
  }

  /// Calculate invoice subtotal from items
  static double calculateInvoiceSubtotal(List<double> itemAmounts) {
    if (itemAmounts.isEmpty) return 0.0;
    return AppNumberUtils.roundToTwo(
      itemAmounts.reduce((sum, amount) => sum + amount),
    );
  }

  /// Calculate discount amount from percentage
  static double calculateDiscountAmount({
    required double subtotal,
    required double discountPercentage,
  }) {
    return AppNumberUtils.roundToTwo((subtotal * discountPercentage) / 100);
  }

  /// Calculate tax amount
  static double calculateTaxAmount({
    required double amountAfterDiscount,
    required double taxRate,
  }) {
    return AppNumberUtils.roundToTwo((amountAfterDiscount * taxRate) / 100);
  }

  /// Calculate invoice total
  static double calculateInvoiceTotal({
    required double subtotal,
    double discountAmount = 0,
    double taxAmount = 0,
  }) {
    return AppNumberUtils.roundToTwo(subtotal - discountAmount + taxAmount);
  }

  /// Calculate complete invoice amounts
  static InvoiceCalculation calculateInvoice({
    required List<InvoiceLineItem> items,
    double discountPercentage = 0,
    double taxRate = 0,
  }) {
    // Calculate subtotal from all items
    final subtotal = items.fold<double>(
      0,
      (sum, item) => sum + item.totalAmount,
    );

    // Calculate discount
    final discountAmount = calculateDiscountAmount(
      subtotal: subtotal,
      discountPercentage: discountPercentage,
    );

    // Calculate amount after discount
    final amountAfterDiscount = subtotal - discountAmount;

    // Calculate tax
    final taxAmount = calculateTaxAmount(
      amountAfterDiscount: amountAfterDiscount,
      taxRate: taxRate,
    );

    // Calculate total
    final total = amountAfterDiscount + taxAmount;

    return InvoiceCalculation(
      subtotal: AppNumberUtils.roundToTwo(subtotal),
      discountAmount: AppNumberUtils.roundToTwo(discountAmount),
      taxAmount: AppNumberUtils.roundToTwo(taxAmount),
      total: AppNumberUtils.roundToTwo(total),
    );
  }

  /// Calculate area in square feet from dimensions in inches
  static double calculateSquareFeet({
    required double widthInches,
    required double heightInches,
    double quantity = 1,
  }) {
    final areaPerUnit = (widthInches * heightInches) / 144; // Convert to sq ft
    return AppNumberUtils.roundToTwo(areaPerUnit * quantity);
  }

  /// Calculate unit price from total and quantity
  static double calculateUnitPrice({
    required double totalAmount,
    required double quantity,
  }) {
    if (quantity == 0) return 0;
    return AppNumberUtils.roundToTwo(totalAmount / quantity);
  }

  /// Calculate quantity from total and unit price
  static double calculateQuantity({
    required double totalAmount,
    required double unitPrice,
  }) {
    if (unitPrice == 0) return 0;
    return AppNumberUtils.roundToTwo(totalAmount / unitPrice);
  }

  /// Calculate profit margin
  static double calculateProfitMargin({
    required double sellingPrice,
    required double cost,
  }) {
    if (sellingPrice == 0) return 0;
    return AppNumberUtils.roundToTwo(((sellingPrice - cost) / sellingPrice) * 100);
  }

  /// Calculate markup percentage
  static double calculateMarkup({
    required double sellingPrice,
    required double cost,
  }) {
    if (cost == 0) return 0;
    return AppNumberUtils.roundToTwo(((sellingPrice - cost) / cost) * 100);
  }

  /// Calculate selling price from cost and markup
  static double calculateSellingPriceFromMarkup({
    required double cost,
    required double markupPercentage,
  }) {
    return AppNumberUtils.roundToTwo(cost * (1 + markupPercentage / 100));
  }

  /// Calculate selling price from cost and margin
  static double calculateSellingPriceFromMargin({
    required double cost,
    required double marginPercentage,
  }) {
    if (marginPercentage >= 100) return 0;
    return AppNumberUtils.roundToTwo(cost / (1 - marginPercentage / 100));
  }

  /// Calculate payment amount for installment
  static double calculateInstallmentAmount({
    required double totalAmount,
    required int numberOfInstallments,
  }) {
    if (numberOfInstallments == 0) return 0;
    return AppNumberUtils.roundToTwo(totalAmount / numberOfInstallments);
  }

  /// Calculate balance remaining
  static double calculateBalanceRemaining({
    required double totalAmount,
    required double amountPaid,
  }) {
    return AppNumberUtils.roundToTwo(totalAmount - amountPaid);
  }

  /// Calculate payment percentage
  static double calculatePaymentPercentage({
    required double amountPaid,
    required double totalAmount,
  }) {
    if (totalAmount == 0) return 0;
    return AppNumberUtils.roundToTwo((amountPaid / totalAmount) * 100);
  }

  /// Calculate days until due
  static int calculateDaysUntilDue({
    required DateTime issueDate,
    required int paymentTerms,
  }) {
    final dueDate = issueDate.add(Duration(days: paymentTerms));
    final now = DateTime.now();
    return dueDate.difference(now).inDays;
  }

  /// Check if invoice is overdue
  static bool isOverdue({
    required DateTime issueDate,
    required int paymentTerms,
  }) {
    return calculateDaysUntilDue(
      issueDate: issueDate,
      paymentTerms: paymentTerms,
    ) < 0;
  }

  /// Calculate late fee
  static double calculateLateFee({
    required double amount,
    required int daysOverdue,
    double dailyRate = 0.05, // 0.05% per day default
  }) {
    if (daysOverdue <= 0) return 0;
    return AppNumberUtils.roundToTwo(amount * (dailyRate / 100) * daysOverdue);
  }

  /// Calculate compound discount
  static double calculateCompoundDiscount({
    required double amount,
    required List<double> discountPercentages,
  }) {
    double result = amount;
    for (final discount in discountPercentages) {
      result = result * (1 - discount / 100);
    }
    return AppNumberUtils.roundToTwo(amount - result);
  }

  /// Prorate amount for partial period
  static double prorateAmount({
    required double amount,
    required int totalDays,
    required int usedDays,
  }) {
    if (totalDays == 0) return 0;
    return AppNumberUtils.roundToTwo((amount / totalDays) * usedDays);
  }
}

/// Model for invoice line item calculation
class InvoiceLineItem {
  final double quantity;
  final double unitPrice;
  final double totalAmount;

  InvoiceLineItem({
    required this.quantity,
    required this.unitPrice,
    required this.totalAmount,
  });

  factory InvoiceLineItem.calculate({
    required double quantity,
    required double unitPrice,
  }) {
    return InvoiceLineItem(
      quantity: quantity,
      unitPrice: unitPrice,
      totalAmount: CalculationHelper.calculateLineSubtotal(
        quantity: quantity,
        unitPrice: unitPrice,
      ),
    );
  }
}

/// Model for complete invoice calculation result
class InvoiceCalculation {
  final double subtotal;
  final double discountAmount;
  final double taxAmount;
  final double total;

  InvoiceCalculation({
    required this.subtotal,
    required this.discountAmount,
    required this.taxAmount,
    required this.total,
  });

  double get amountAfterDiscount => subtotal - discountAmount;

  @override
  String toString() {
    return 'InvoiceCalculation(subtotal: $subtotal, discount: $discountAmount, tax: $taxAmount, total: $total)';
  }
}


