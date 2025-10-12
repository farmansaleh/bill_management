import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provider for managing the main navigation tab index
final navigationIndexProvider = StateProvider<int>((ref) => 0);

/// Navigation tab indices
class NavigationIndex {
  static const int dashboard = 0;
  static const int customers = 1;
  static const int products = 2;
  static const int invoices = 3;
  static const int reports = 4;
}


