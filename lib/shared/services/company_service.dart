import 'package:hive_flutter/hive_flutter.dart';
import '../models/company.dart';

/// Service for managing company/business information
class CompanyService {
  static const String _boxName = 'company';
  static Box<Company>? _box;
  static const String _defaultCompanyId = 'default_company';

  /// Initialize the company service
  static Future<void> initialize() async {
    _box = await Hive.openBox<Company>(_boxName);
  }

  /// Get the Hive box
  static Box<Company> get box {
    if (_box == null) {
      throw Exception('CompanyService not initialized. Call initialize() first.');
    }
    return _box!;
  }

  /// Get the company profile (there's only one company per app)
  static Company? getCompany() {
    return box.get(_defaultCompanyId);
  }

  /// Create or update company profile
  static Future<Company> saveCompany(Company company) async {
    await box.put(_defaultCompanyId, company);
    return company;
  }

  /// Check if company profile exists
  static bool hasCompany() {
    return box.containsKey(_defaultCompanyId);
  }

  /// Delete company profile
  static Future<void> deleteCompany() async {
    await box.delete(_defaultCompanyId);
  }

  /// Get default company (creates one if doesn't exist)
  static Company getOrCreateDefaultCompany() {
    final existing = getCompany();
    if (existing != null) return existing;

    // Create default company
    final defaultCompany = Company(
      id: _defaultCompanyId,
      name: 'My Business',
      legalName: 'My Business Legal Name',
      tagline: 'Professional Services',
      email: 'business@example.com',
      phone: '+1234567890',
      address: '123 Business Street',
      city: 'Business City',
      state: 'State',
      zipCode: '12345',
      country: 'Country',
      defaultPaymentTerms: 30,
      defaultTaxRate: 0.0,
      currency: 'INR',
      termsAndConditions: 'Payment due within 30 days. Late payments may incur additional charges.',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    box.put(_defaultCompanyId, defaultCompany);
    return defaultCompany;
  }

  /// Update company field
  static Future<void> updateCompanyField(String field, dynamic value) async {
    final company = getCompany();
    if (company == null) return;

    Company updated;
    switch (field) {
      case 'name':
        updated = company.copyWith(name: value as String);
        break;
      case 'legalName':
        updated = company.copyWith(legalName: value as String?);
        break;
      case 'tagline':
        updated = company.copyWith(tagline: value as String?);
        break;
      case 'email':
        updated = company.copyWith(email: value as String?);
        break;
      case 'phone':
        updated = company.copyWith(phone: value as String?);
        break;
      case 'address':
        updated = company.copyWith(address: value as String?);
        break;
      case 'city':
        updated = company.copyWith(city: value as String?);
        break;
      case 'state':
        updated = company.copyWith(state: value as String?);
        break;
      case 'zipCode':
        updated = company.copyWith(zipCode: value as String?);
        break;
      case 'country':
        updated = company.copyWith(country: value as String?);
        break;
      case 'taxId':
        updated = company.copyWith(taxId: value as String?);
        break;
      case 'defaultTaxRate':
        updated = company.copyWith(defaultTaxRate: value as double);
        break;
      case 'defaultPaymentTerms':
        updated = company.copyWith(defaultPaymentTerms: value as int);
        break;
      case 'termsAndConditions':
        updated = company.copyWith(termsAndConditions: value as String?);
        break;
      default:
        return;
    }

    updated = updated.copyWith(updatedAt: DateTime.now());
    await saveCompany(updated);
  }

  /// Validate company information
  static Map<String, String?> validateCompany(Company company) {
    final errors = <String, String?>{};

    if (company.name.isEmpty) {
      errors['name'] = 'Business name is required';
    }

    if (company.email != null && company.email!.isNotEmpty) {
      if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(company.email!)) {
        errors['email'] = 'Invalid email format';
      }
    }

    if (company.phone != null && company.phone!.isNotEmpty) {
      if (company.phone!.length < 10) {
        errors['phone'] = 'Phone number too short';
      }
    }

    return errors;
  }

  /// Export company data as JSON
  static Map<String, dynamic>? exportCompanyData() {
    final company = getCompany();
    return company?.toJson();
  }

  /// Import company data from JSON
  static Future<Company?> importCompanyData(Map<String, dynamic> json) async {
    try {
      final company = Company.fromJson(json);
      await saveCompany(company);
      return company;
    } catch (e) {
      return null;
    }
  }

  /// Get company completion percentage
  static int getCompletionPercentage() {
    final company = getCompany();
    if (company == null) return 0;

    int completedFields = 0;
    const int totalFields = 10;

    if (company.name.isNotEmpty) completedFields++;
    if (company.email != null && company.email!.isNotEmpty) completedFields++;
    if (company.phone != null && company.phone!.isNotEmpty) completedFields++;
    if (company.address != null && company.address!.isNotEmpty) completedFields++;
    if (company.city != null && company.city!.isNotEmpty) completedFields++;
    if (company.state != null && company.state!.isNotEmpty) completedFields++;
    if (company.zipCode != null && company.zipCode!.isNotEmpty) completedFields++;
    if (company.taxId != null && company.taxId!.isNotEmpty) completedFields++;
    if (company.termsAndConditions != null && company.termsAndConditions!.isNotEmpty) completedFields++;
    if (company.defaultTaxRate > 0) completedFields++;

    return ((completedFields / totalFields) * 100).round();
  }
}

