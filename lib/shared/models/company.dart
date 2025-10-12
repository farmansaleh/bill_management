import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'company.freezed.dart';
part 'company.g.dart';

/// Company model for LuxView business information
@freezed
@HiveType(typeId: 12)
class Company with _$Company {
  const factory Company({
    @HiveField(0) required String id,
    @HiveField(1) required String name,
    @HiveField(2) String? legalName,
    @HiveField(3) String? tagline,
    @HiveField(4) String? description,
    @HiveField(5) String? email,
    @HiveField(6) String? phone,
    @HiveField(7) String? website,
    @HiveField(8) String? address,
    @HiveField(9) String? city,
    @HiveField(10) String? state,
    @HiveField(11) String? zipCode,
    @HiveField(12) String? country,
    @HiveField(13) String? taxId,
    @HiveField(14) String? registrationNumber,
    @HiveField(15) String? logoUrl,
    @HiveField(16) String? logoPath,
    @HiveField(17) @Default(CompanyType.llc) CompanyType type,
    @HiveField(18) @Default(CompanyStatus.active) CompanyStatus status,
    @HiveField(19) required DateTime createdAt,
    @HiveField(20) required DateTime updatedAt,
    @HiveField(21) String? bankName,
    @HiveField(22) String? bankAccount,
    @HiveField(23) String? bankRouting,
    @HiveField(24) String? termsAndConditions,
    @HiveField(25) String? privacyPolicy,
    @HiveField(26) @Default(30) int defaultPaymentTerms,
    @HiveField(27) @Default(0.0) double defaultTaxRate,
    @HiveField(28) String? currency,
    @HiveField(29) String? timezone,
    @HiveField(30) String? language,
  }) = _Company;

  factory Company.fromJson(Map<String, dynamic> json) => _$CompanyFromJson(json);
}

/// Company type enumeration
@HiveType(typeId: 13)
enum CompanyType {
  @HiveField(0)
  soleProprietorship,
  @HiveField(1)
  partnership,
  @HiveField(2)
  llc,
  @HiveField(3)
  corporation,
  @HiveField(4)
  sCorporation,
  @HiveField(5)
  nonprofit,
}

/// Company status enumeration
@HiveType(typeId: 14)
enum CompanyStatus {
  @HiveField(0)
  active,
  @HiveField(1)
  inactive,
  @HiveField(2)
  suspended,
  @HiveField(3)
  dissolved,
}

/// Company extension methods
extension CompanyExtension on Company {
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
    
    return parts.join(', ');
  }

  /// Get display name
  String get displayName {
    return legalName ?? name;
  }

  /// Get short name
  String get shortName {
    return name;
  }

  /// Get contact information
  String get contactInfo {
    final parts = <String>[];
    
    if (phone != null && phone!.isNotEmpty) {
      parts.add(phone!);
    }
    if (email != null && email!.isNotEmpty) {
      parts.add(email!);
    }
    if (website != null && website!.isNotEmpty) {
      parts.add(website!);
    }
    
    return parts.join(' • ');
  }

  /// Get company type display name
  String get typeDisplayName {
    switch (type) {
      case CompanyType.soleProprietorship:
        return 'Sole Proprietorship';
      case CompanyType.partnership:
        return 'Partnership';
      case CompanyType.llc:
        return 'LLC';
      case CompanyType.corporation:
        return 'Corporation';
      case CompanyType.sCorporation:
        return 'S-Corporation';
      case CompanyType.nonprofit:
        return 'Non-Profit';
    }
  }

  /// Get status display name
  String get statusDisplayName {
    switch (status) {
      case CompanyStatus.active:
        return 'Active';
      case CompanyStatus.inactive:
        return 'Inactive';
      case CompanyStatus.suspended:
        return 'Suspended';
      case CompanyStatus.dissolved:
        return 'Dissolved';
    }
  }

  /// Check if company is active
  bool get isActive => status == CompanyStatus.active;

  /// Get formatted tax ID
  String get formattedTaxId {
    if (taxId != null && taxId!.isNotEmpty) {
      return 'Tax ID: $taxId';
    }
    return 'Tax ID: Not provided';
  }

  /// Get formatted registration number
  String get formattedRegistrationNumber {
    if (registrationNumber != null && registrationNumber!.isNotEmpty) {
      return 'Reg: $registrationNumber';
    }
    return 'Reg: Not provided';
  }

  /// Get formatted payment terms
  String get formattedPaymentTerms {
    return 'Net $defaultPaymentTerms days';
  }

  /// Get formatted tax rate
  String get formattedTaxRate {
    return '${defaultTaxRate.toStringAsFixed(2)}%';
  }

  /// Get currency symbol
  String get currencySymbol {
    switch (currency?.toLowerCase()) {
      case 'usd':
        return '\$';
      case 'eur':
        return '€';
      case 'gbp':
        return '£';
      case 'jpy':
        return '¥';
      case 'cad':
        return 'C\$';
      case 'aud':
        return 'A\$';
      default:
        return '\$';
    }
  }

  /// Get company header for invoices
  String get invoiceHeader {
    final parts = <String>[];
    
    parts.add(displayName);
    
    if (tagline != null && tagline!.isNotEmpty) {
      parts.add(tagline!);
    }
    
    if (fullAddress.isNotEmpty) {
      parts.add(fullAddress);
    }
    
    if (contactInfo.isNotEmpty) {
      parts.add(contactInfo);
    }
    
    return parts.join('\n');
  }

  /// Get company footer for invoices
  String get invoiceFooter {
    final parts = <String>[];
    
    if (termsAndConditions != null && termsAndConditions!.isNotEmpty) {
      parts.add('Terms: $termsAndConditions');
    }
    
    if (formattedPaymentTerms.isNotEmpty) {
      parts.add('Payment: $formattedPaymentTerms');
    }
    
    if (formattedTaxId.isNotEmpty) {
      parts.add(formattedTaxId);
    }
    
    return parts.join(' • ');
  }

  /// Get company summary
  String get summary {
    return '$displayName • $fullAddress • $contactInfo';
  }

  /// Check if company has complete information
  bool get isComplete {
    return name.isNotEmpty &&
           email != null &&
           email!.isNotEmpty &&
           phone != null &&
           phone!.isNotEmpty &&
           address != null &&
           address!.isNotEmpty;
  }

  /// Get missing information
  List<String> get missingInformation {
    final missing = <String>[];
    
    if (email == null || email!.isEmpty) {
      missing.add('Email');
    }
    if (phone == null || phone!.isEmpty) {
      missing.add('Phone');
    }
    if (address == null || address!.isEmpty) {
      missing.add('Address');
    }
    if (city == null || city!.isEmpty) {
      missing.add('City');
    }
    if (state == null || state!.isEmpty) {
      missing.add('State');
    }
    if (zipCode == null || zipCode!.isEmpty) {
      missing.add('ZIP Code');
    }
    if (taxId == null || taxId!.isEmpty) {
      missing.add('Tax ID');
    }
    
    return missing;
  }

  /// Get company logo path
  String get logoPathValue {
    return logoPath ?? logoUrl ?? '';
  }

  /// Check if company has logo
  bool get hasLogo {
    return (logoPath?.isNotEmpty ?? false) || (logoUrl?.isNotEmpty ?? false);
  }

  /// Get default settings
  Map<String, dynamic> get defaultSettings {
    return {
      'paymentTerms': defaultPaymentTerms,
      'taxRate': defaultTaxRate,
      'currency': currency ?? 'USD',
      'timezone': timezone ?? 'America/New_York',
      'language': language ?? 'en',
    };
  }

  /// Get business hours (placeholder for future implementation)
  String get businessHours {
    return 'Monday - Friday: 9:00 AM - 6:00 PM\nSaturday: 10:00 AM - 4:00 PM\nSunday: Closed';
  }

  /// Get company description for marketing
  String get marketingDescription {
    if (description != null && description!.isNotEmpty) {
      return description!;
    }
    return 'Professional aluminum fabrication services for residential and commercial projects.';
  }

  /// Get social media links (placeholder for future implementation)
  Map<String, String> get socialMediaLinks {
    return {
      'website': website ?? '',
      'email': email ?? '',
      'phone': phone ?? '',
    };
  }
}
