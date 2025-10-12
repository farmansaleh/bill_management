import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/services/database_service.dart';

/// Dashboard state management
class DashboardNotifier extends StateNotifier<DashboardState> {
  DashboardNotifier() : super(const DashboardState.initial()) {
    _loadDashboardData();
  }

  /// Load dashboard data
  Future<void> _loadDashboardData() async {
    state = const DashboardState.loading();
    
    try {
      // Get statistics from database
      final stats = DatabaseService.getStats();
      
      // Calculate additional metrics
      final totalCustomers = stats['customers'] ?? 0;
      final totalProducts = stats['products'] ?? 0;
      final totalInvoices = stats['invoices'] ?? 0;
      
      // Calculate total revenue (simplified)
      double totalRevenue = 0.0;
      final invoices = DatabaseService.invoicesBox.values;
      for (final invoice in invoices) {
        totalRevenue += invoice.totalAmount;
      }
      
      state = DashboardState.loaded(
        totalCustomers: totalCustomers,
        totalProducts: totalProducts,
        totalInvoices: totalInvoices,
        totalRevenue: totalRevenue,
      );
    } catch (e) {
      state = DashboardState.error(e.toString());
    }
  }

  /// Refresh dashboard data
  Future<void> refresh() async {
    await _loadDashboardData();
  }
}

/// Dashboard state
sealed class DashboardState {
  const DashboardState();

  const factory DashboardState.initial() = DashboardInitial;
  const factory DashboardState.loading() = DashboardLoading;
  const factory DashboardState.loaded({
    required int totalCustomers,
    required int totalProducts,
    required int totalInvoices,
    required double totalRevenue,
  }) = DashboardLoaded;
  const factory DashboardState.error(String message) = DashboardError;
}

class DashboardInitial extends DashboardState {
  const DashboardInitial();
}

class DashboardLoading extends DashboardState {
  const DashboardLoading();
}

class DashboardLoaded extends DashboardState {
  const DashboardLoaded({
    required this.totalCustomers,
    required this.totalProducts,
    required this.totalInvoices,
    required this.totalRevenue,
  });

  final int totalCustomers;
  final int totalProducts;
  final int totalInvoices;
  final double totalRevenue;
}

class DashboardError extends DashboardState {
  const DashboardError(this.message);
  final String message;
}

/// Dashboard provider
final dashboardProvider = StateNotifierProvider<DashboardNotifier, DashboardState>(
  (ref) => DashboardNotifier(),
);
