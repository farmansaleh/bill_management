import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import '../../../shared/services/database_service.dart';

part 'splash_provider.freezed.dart';

/// Splash screen state management with optimized initialization
class SplashNotifier extends StateNotifier<SplashState> {
  SplashNotifier() : super(const SplashState.initial());

  /// Navigate to the next screen after splash with background initialization
  Future<void> navigateToNextScreen(BuildContext context) async {
    state = const SplashState.loading();
    
    try {
      // Wait for database initialization if not already done
      if (!DatabaseService.isInitialized) {
        await DatabaseService.waitForInitialization();
      }
      
      // Reduced delay for faster navigation
      await Future.delayed(const Duration(milliseconds: 500));
      
      state = const SplashState.completed();
      
      if (context.mounted) {
        // Navigate to main navigation using GoRouter
        context.go('/main');
      }
    } catch (e) {
      state = SplashState.error(e.toString());
      
      if (context.mounted) {
        // Navigate to main navigation on error using GoRouter
        context.go('/main');
      }
    }
  }
}

/// Splash screen state
@freezed
class SplashState with _$SplashState {
  const factory SplashState.initial() = _Initial;
  const factory SplashState.loading() = _Loading;
  const factory SplashState.completed() = _Completed;
  const factory SplashState.error(String message) = _Error;
}

/// Splash provider
final splashProvider = StateNotifierProvider<SplashNotifier, SplashState>(
  (ref) => SplashNotifier(),
);