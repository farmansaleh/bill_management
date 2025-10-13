import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

/// Service for monitoring app performance and metrics
class PerformanceService {
  static final Map<String, DateTime> _startTimes = {};
  static final Map<String, Duration> _durations = {};
  
  /// Start timing an operation
  static void startTiming(String operation) {
    _startTimes[operation] = DateTime.now();
    if (kDebugMode) {
      developer.log('⏱️ Started timing: $operation');
    }
  }
  
  /// End timing an operation
  static Duration endTiming(String operation) {
    final startTime = _startTimes.remove(operation);
    if (startTime == null) {
      if (kDebugMode) {
        developer.log('❌ No start time found for: $operation');
      }
      return Duration.zero;
    }
    
    final duration = DateTime.now().difference(startTime);
    _durations[operation] = duration;
    
    if (kDebugMode) {
      developer.log('⏱️ Completed: $operation in ${duration.inMilliseconds}ms');
    }
    
    return duration;
  }
  
  /// Get duration for an operation
  static Duration? getDuration(String operation) {
    return _durations[operation];
  }
  
  /// Get all performance metrics
  static Map<String, Duration> getAllMetrics() {
    return Map.unmodifiable(_durations);
  }
  
  /// Clear all metrics
  static void clearMetrics() {
    _startTimes.clear();
    _durations.clear();
  }
  
  /// Log performance summary
  static void logPerformanceSummary() {
    if (kDebugMode) {
      developer.log('📊 Performance Summary:');
      _durations.forEach((operation, duration) {
        developer.log('  $operation: ${duration.inMilliseconds}ms');
      });
    }
  }
  
  /// Check if operation is slow (>100ms)
  static bool isSlowOperation(String operation) {
    final duration = _durations[operation];
    return duration != null && duration.inMilliseconds > 100;
  }
  
  /// Get slow operations
  static List<String> getSlowOperations() {
    return _durations.entries
        .where((entry) => entry.value.inMilliseconds > 100)
        .map((entry) => entry.key)
        .toList();
  }
}
