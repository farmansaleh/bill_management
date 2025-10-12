import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/models/company.dart';
import '../../../shared/services/company_service.dart';

/// State notifier for company management
class CompanyNotifier extends StateNotifier<AsyncValue<Company>> {
  CompanyNotifier() : super(const AsyncValue.loading()) {
    _loadCompany();
  }

  /// Load company data
  Future<void> _loadCompany() async {
    state = const AsyncValue.loading();
    try {
      final company = CompanyService.getOrCreateDefaultCompany();
      state = AsyncValue.data(company);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  /// Update company information
  Future<void> updateCompany(Company company) async {
    state = const AsyncValue.loading();
    try {
      // Validate before saving
      final errors = CompanyService.validateCompany(company);
      if (errors.isNotEmpty) {
        throw Exception('Validation error: ${errors.values.first}');
      }

      final updatedCompany = company.copyWith(updatedAt: DateTime.now());
      await CompanyService.saveCompany(updatedCompany);
      state = AsyncValue.data(updatedCompany);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }

  /// Update a single field
  Future<void> updateField(String field, dynamic value) async {
    try {
      await CompanyService.updateCompanyField(field, value);
      await _loadCompany();
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }

  /// Delete company profile
  Future<void> deleteCompany() async {
    state = const AsyncValue.loading();
    try {
      await CompanyService.deleteCompany();
      final newCompany = CompanyService.getOrCreateDefaultCompany();
      state = AsyncValue.data(newCompany);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }

  /// Reload company data
  Future<void> reload() async {
    await _loadCompany();
  }

  /// Get completion percentage
  int getCompletionPercentage() {
    return CompanyService.getCompletionPercentage();
  }
}

/// Provider for company state management
final companyNotifierProvider =
    StateNotifierProvider<CompanyNotifier, AsyncValue<Company>>((ref) {
  return CompanyNotifier();
});

/// Provider for company completion percentage
final companyCompletionProvider = Provider<int>((ref) {
  final companyAsync = ref.watch(companyNotifierProvider);
  return companyAsync.when(
    data: (_) => CompanyService.getCompletionPercentage(),
    loading: () => 0,
    error: (_, __) => 0,
  );
});

/// Provider for checking if company profile exists
final hasCompanyProvider = Provider<bool>((ref) {
  final companyAsync = ref.watch(companyNotifierProvider);
  return companyAsync.when(
    data: (company) => company.name != 'My Business' || CompanyService.hasCompany(),
    loading: () => false,
    error: (_, __) => false,
  );
});

