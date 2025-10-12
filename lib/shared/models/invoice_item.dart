import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';
import 'product.dart';

part 'invoice_item.freezed.dart';
part 'invoice_item.g.dart';

/// Invoice item model for individual line items
@freezed
@HiveType(typeId: 10)
class InvoiceItem with _$InvoiceItem {
  const factory InvoiceItem({
    @HiveField(0) required String id,
    @HiveField(1) required Product product,
    @HiveField(2) required double quantity,
    @HiveField(3) required double unitPrice,
    @HiveField(4) @Default(0.0) double width,
    @HiveField(5) @Default(0.0) double height,
    @HiveField(6) @Default(0.0) double area,
    @HiveField(7) @Default(0.0) double discount,
    @HiveField(8) @Default(0.0) double taxRate,
    @HiveField(9) @Default(0.0) double taxAmount,
    @HiveField(10) @Default(0.0) double totalAmount,
    @HiveField(11) String? description,
    @HiveField(12) String? notes,
    @HiveField(13) @Default(InvoiceItemStatus.active) InvoiceItemStatus status,
    @HiveField(14) required DateTime createdAt,
    @HiveField(15) required DateTime updatedAt,
  }) = _InvoiceItem;

  factory InvoiceItem.fromJson(Map<String, dynamic> json) => _$InvoiceItemFromJson(json);
}

/// Invoice item status enumeration
@HiveType(typeId: 11)
enum InvoiceItemStatus {
  @HiveField(0)
  active,
  @HiveField(1)
  removed,
  @HiveField(2)
  modified,
}

/// Invoice item extension methods
extension InvoiceItemExtension on InvoiceItem {
  /// Get formatted quantity
  String get formattedQuantity {
    return quantity.toStringAsFixed(2);
  }

  /// Get formatted unit price
  String get formattedUnitPrice {
    return '₹${unitPrice.toStringAsFixed(2)}';
  }

  /// Get formatted total amount
  String get formattedTotalAmount {
    return '₹${totalAmount.toStringAsFixed(2)}';
  }

  /// Get formatted area
  String get formattedArea {
    return '${area.toStringAsFixed(2)} sq ft';
  }

  /// Get formatted dimensions
  String get formattedDimensions {
    if (width > 0 && height > 0) {
      return '${width}" × ${height}"';
    }
    return 'N/A';
  }

  /// Get formatted discount
  String get formattedDiscount {
    if (discount > 0) {
      return '₹${discount.toStringAsFixed(2)}';
    }
    return 'No discount';
  }

  /// Get formatted discount percentage
  String get formattedDiscountPercentage {
    if (discount > 0 && totalAmount > 0) {
      final percentage = (discount / (totalAmount + discount)) * 100;
      return '${percentage.toStringAsFixed(1)}%';
    }
    return '0%';
  }

  /// Get formatted tax amount
  String get formattedTaxAmount {
    return '₹${taxAmount.toStringAsFixed(2)}';
  }

  /// Get formatted tax rate
  String get formattedTaxRate {
    return '${taxRate.toStringAsFixed(2)}%';
  }

  /// Get product name
  String get productName {
    return product.name;
  }

  /// Get product category
  String get productCategory {
    return 'Product';
  }

  /// Get product unit
  String get productUnit {
    return 'piece';
  }

  /// Get product SKU
  String get productSku {
    return 'N/A';
  }

  /// Get product material
  String get productMaterial {
    return 'N/A';
  }

  /// Get product finish
  String get productFinish {
    return 'N/A';
  }

  /// Get item description
  String get itemDescription {
    if (description != null && description!.isNotEmpty) {
      return description!;
    }
    return 'No description available';
  }

  /// Get item notes
  String get itemNotes {
    return notes ?? '';
  }

  /// Get status display name
  String get statusDisplayName {
    switch (status) {
      case InvoiceItemStatus.active:
        return 'Active';
      case InvoiceItemStatus.removed:
        return 'Removed';
      case InvoiceItemStatus.modified:
        return 'Modified';
    }
  }

  /// Check if item is active
  bool get isActive => status == InvoiceItemStatus.active;

  /// Check if item is removed
  bool get isRemoved => status == InvoiceItemStatus.removed;

  /// Check if item is modified
  bool get isModified => status == InvoiceItemStatus.modified;

  /// Get total area (for aluminum fabrication)
  double get totalArea {
    if (width > 0 && height > 0) {
      return (width * height * quantity) / 144; // Convert to square feet
    }
    return area * quantity;
  }

  /// Get formatted total area
  String get formattedTotalArea {
    return '${totalArea.toStringAsFixed(2)} sq ft';
  }

  /// Get line item summary
  String get summary {
    return '$productName × $formattedQuantity = $formattedTotalAmount';
  }

  /// Get detailed line item summary
  String get detailedSummary {
    final parts = <String>[];
    
    parts.add('$productName ($productCategory)');
    parts.add('Qty: $formattedQuantity $productUnit');
    
    if (width > 0 && height > 0) {
      parts.add('Size: $formattedDimensions');
    }
    
    parts.add('Price: $formattedUnitPrice');
    
    if (discount > 0) {
      parts.add('Discount: $formattedDiscount');
    }
    
    parts.add('Total: $formattedTotalAmount');
    
    return parts.join(' • ');
  }

  /// Calculate subtotal (before tax and discount)
  double get subtotal {
    return quantity * unitPrice;
  }

  /// Calculate amount after discount
  double get amountAfterDiscount {
    return subtotal - discount;
  }

  /// Calculate tax amount
  double get calculatedTaxAmount {
    return amountAfterDiscount * (taxRate / 100);
  }

  /// Calculate total amount
  double get calculatedTotalAmount {
    return amountAfterDiscount + calculatedTaxAmount;
  }

  /// Get item specifications
  String get specifications {
    final specs = <String>[];
    
    if (width > 0 && height > 0) {
      specs.add('Dimensions: $formattedDimensions');
    }
    
    return specs.join(' • ');
  }

  /// Get item display name with specifications
  String get displayNameWithSpecs {
    final parts = <String>[productName];
    
    if (width > 0 && height > 0) {
      parts.add('($formattedDimensions)');
    }
    
    return parts.join(' ');
  }

  /// Check if item has dimensions
  bool get hasDimensions {
    return width > 0 && height > 0;
  }

  /// Check if item has discount
  bool get hasDiscount {
    return discount > 0;
  }

  /// Check if item has tax
  bool get hasTax {
    return taxRate > 0;
  }

  /// Get item weight (if available)
  double get itemWeight {
    return 0.0;
  }

  /// Get formatted item weight
  String get formattedItemWeight {
    if (itemWeight > 0) {
      return '${itemWeight.toStringAsFixed(2)} lbs';
    }
    return 'N/A';
  }
}
