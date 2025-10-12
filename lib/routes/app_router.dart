import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/splash/screens/splash_screen.dart';
import '../features/dashboard/screens/dashboard_screen.dart';
import '../features/customers/screens/customer_list_screen.dart';
import '../features/products/screens/product_list_screen.dart';
import '../features/invoices/screens/invoice_list_screen.dart';
import '../features/invoices/screens/invoice_detail_screen.dart';
import '../features/invoices/screens/invoice_form_screen.dart';
import '../features/settings/screens/settings_screen.dart';

/// App routing configuration
class AppRouter {
  static const String splash = '/';
  static const String dashboard = '/dashboard';
  static const String customers = '/customers';
  static const String products = '/products';
  static const String invoices = '/invoices';
  static const String createInvoice = '/invoices/create';
  static const String invoiceDetail = '/invoices/detail';
  static const String settings = '/settings';
  static const String onboarding = '/onboarding';

  /// GoRouter configuration
  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      // Splash screen
      GoRoute(
        path: splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      
      // Dashboard
      GoRoute(
        path: dashboard,
        name: 'dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
      
      // Customers
      GoRoute(
        path: customers,
        name: 'customers',
        builder: (context, state) => const CustomerListScreen(),
      ),
      
      // Products
      GoRoute(
        path: products,
        name: 'products',
        builder: (context, state) => const ProductListScreen(),
      ),
      
      // Invoices
      GoRoute(
        path: invoices,
        name: 'invoices',
        builder: (context, state) => const InvoiceListScreen(),
      ),
      
      // Create Invoice
      GoRoute(
        path: createInvoice,
        name: 'createInvoice',
        builder: (context, state) => const InvoiceFormScreen(),
      ),
      
      // Invoice Detail
      GoRoute(
        path: '$invoiceDetail/:id',
        name: 'invoiceDetail',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return InvoiceDetailScreen(invoiceId: id);
        },
      ),
      
      // Settings
      GoRoute(
        path: settings,
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      
      // Onboarding
      GoRoute(
        path: onboarding,
        name: 'onboarding',
        builder: (context, state) => const DashboardScreen(), // TODO: Create onboarding screen
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            Text(
              'Page not found',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'The page you are looking for does not exist.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go(dashboard),
              child: const Text('Go to Dashboard'),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Route names for easy navigation
class RouteNames {
  static const String splash = '/';
  static const String dashboard = '/dashboard';
  static const String customers = '/customers';
  static const String products = '/products';
  static const String invoices = '/invoices';
  static const String createInvoice = '/invoices/create';
  static const String invoiceDetail = '/invoices/detail';
  static const String settings = '/settings';
  static const String onboarding = '/onboarding';
}

/// Navigation helper methods
class AppNavigation {
  /// Navigate to splash screen
  static void goToSplash(BuildContext context) {
    context.go(RouteNames.splash);
  }

  /// Navigate to dashboard
  static void goToDashboard(BuildContext context) {
    context.go(RouteNames.dashboard);
  }

  /// Navigate to customers
  static void goToCustomers(BuildContext context) {
    context.go(RouteNames.customers);
  }

  /// Navigate to products
  static void goToProducts(BuildContext context) {
    context.go(RouteNames.products);
  }

  /// Navigate to invoices
  static void goToInvoices(BuildContext context) {
    context.go(RouteNames.invoices);
  }

  /// Navigate to create invoice
  static void goToCreateInvoice(BuildContext context) {
    context.go(RouteNames.createInvoice);
  }

  /// Navigate to invoice detail
  static void goToInvoiceDetail(BuildContext context, String invoiceId) {
    context.go('${RouteNames.invoiceDetail}/$invoiceId');
  }

  /// Navigate to settings
  static void goToSettings(BuildContext context) {
    context.go(RouteNames.settings);
  }

  /// Navigate to onboarding
  static void goToOnboarding(BuildContext context) {
    context.go(RouteNames.onboarding);
  }

  /// Pop current screen
  static void pop(BuildContext context) {
    context.pop();
  }

  /// Pop until specific route
  static void popUntil(BuildContext context, String route) {
    Navigator.of(context).popUntil(ModalRoute.withName(route));
  }

  /// Check if can pop
  static bool canPop(BuildContext context) {
    return context.canPop();
  }
}
