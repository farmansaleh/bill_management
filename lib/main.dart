import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'core/theme/app_theme.dart';
import 'features/splash/screens/splash_screen.dart';
import 'features/navigation/screens/main_navigation_screen.dart';
import 'shared/services/database_service.dart';
import 'shared/services/company_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Start app immediately with loading state
  runApp(const ProviderScope(child: LuxViewApp()));
  
  // Initialize services in background for better startup performance
  _initializeServicesInBackground();
}

/// Initialize services in background to avoid blocking app startup
Future<void> _initializeServicesInBackground() async {
  try {
    // Initialize database in background
    await DatabaseService.initialize();
    
    // Initialize company service in background
    await CompanyService.initialize();
    
    // Services are now ready - app can continue with full functionality
    debugPrint('✅ Background services initialized successfully');
  } catch (e) {
    // Handle initialization errors gracefully
    debugPrint('❌ Error initializing background services: $e');
  }
}

// Router configuration
final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/main',
      builder: (context, state) => const MainNavigationScreen(),
    ),
  ],
);

/// LuxView Billing Application
class LuxViewApp extends StatelessWidget {
  const LuxViewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'LuxView Window System',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      routerConfig: _router,
    );
  }
}
