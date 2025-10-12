import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'customer.freezed.dart';
part 'customer.g.dart';

/// Customer model for LuxView billing system
@freezed
@HiveType(typeId: 0)
class Customer with _$Customer {
  const factory Customer({
    @HiveField(0) required String id,
    @HiveField(1) required String name,
    @HiveField(2) required String mobile,
    @HiveField(3) String? email,
    @HiveField(4) String? notes,
    @HiveField(5) @Default(CustomerStatus.active) CustomerStatus status,
    @HiveField(6) required DateTime createdAt,
    @HiveField(7) required DateTime updatedAt,
    @HiveField(8) @Default(0) int totalInvoices,
    @HiveField(9) @Default(0.0) double totalAmount,
    @HiveField(10) String? address,
    @HiveField(11) String? city,
    @HiveField(12) String? state,
    @HiveField(13) String? zipCode,
    @HiveField(14) String? country,
  }) = _Customer;

  factory Customer.fromJson(Map<String, dynamic> json) => _$CustomerFromJson(json);
}

/// Customer status enumeration
@HiveType(typeId: 1)
enum CustomerStatus {
  @HiveField(0)
  active,
  @HiveField(1)
  inactive,
  @HiveField(2)
  suspended,
}

/// Customer extension methods
extension CustomerExtension on Customer {
  /// Get display name
  String get displayName {
    return name;
  }

  /// Get contact information
  String get contactInfo {
    final parts = <String>[];
    
    if (mobile.isNotEmpty) {
      parts.add(mobile);
    }
    if (email != null && email!.isNotEmpty) {
      parts.add(email!);
    }
    
    return parts.join(' • ');
  }

  /// Check if customer has complete information
  bool get isComplete {
    return name.isNotEmpty && mobile.isNotEmpty;
  }

  /// Get status display name
  String get statusDisplayName {
    switch (status) {
      case CustomerStatus.active:
        return 'Active';
      case CustomerStatus.inactive:
        return 'Inactive';
      case CustomerStatus.suspended:
        return 'Suspended';
    }
  }

  /// Check if customer is active
  bool get isActive => status == CustomerStatus.active;

  /// Get formatted total amount
  String get formattedTotalAmount {
    return '₹${totalAmount.toStringAsFixed(2)}';
  }

  /// Get full address as a single string
  String get fullAddress {
    final parts = <String>[];
    
    if (address != null && address!.isNotEmpty) {
      parts.add(address!);
    }
    if (city != null && city!.isNotEmpty) {
      parts.add(city!);
    }
    if (state != null && state!.isNotEmpty) {
      parts.add(state!);
    }
    if (zipCode != null && zipCode!.isNotEmpty) {
      parts.add(zipCode!);
    }
    if (country != null && country!.isNotEmpty) {
      parts.add(country!);
    }
    
    return parts.isEmpty ? 'No address provided' : parts.join(', ');
  }

  /// Check if customer has address
  bool get hasAddress {
    return address != null && address!.isNotEmpty;
  }

  /// Get phone (alias for mobile for compatibility)
  String? get phone => mobile;
}
