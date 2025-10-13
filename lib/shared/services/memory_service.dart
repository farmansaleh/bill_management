import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'asset_service.dart';

/// Service for managing memory usage and performance monitoring
class MemoryService {
  static int _memoryUsage = 0;
  static final List<String> _memoryLeaks = [];
  
  /// Track memory usage
  static void trackMemoryUsage(String operation, int bytes) {
    _memoryUsage += bytes;
    if (kDebugMode) {
      developer.log('Memory: $operation - ${bytes}B (Total: ${_memoryUsage}B)');
    }
  }
  
  /// Clear asset cache to free memory
  static void clearAssetCache() {
    AssetService.clearCache();
    _memoryUsage = 0;
    if (kDebugMode) {
      developer.log('Asset cache cleared - Memory freed');
    }
  }
  
  /// Clear unused resources
  static void clearUnusedResources() {
    // Clear image cache
    imageCache.clear();
    
    // Clear asset cache
    clearAssetCache();
    
    if (kDebugMode) {
      developer.log('Unused resources cleared');
    }
  }
  
  /// Get current memory usage
  static int get currentMemoryUsage => _memoryUsage;
  
  /// Check for memory leaks
  static List<String> get memoryLeaks => List.unmodifiable(_memoryLeaks);
  
  /// Report memory leak
  static void reportMemoryLeak(String description) {
    _memoryLeaks.add(description);
    if (kDebugMode) {
      developer.log('Memory leak detected: $description');
    }
  }
  
  /// Optimize memory usage
  static void optimizeMemory() {
    // Clear image cache if it's too large
    if (imageCache.currentSizeBytes > 50 * 1024 * 1024) { // 50MB
      imageCache.clear();
    }
    
    // Clear asset cache
    clearAssetCache();
    
    // Force garbage collection
    if (kDebugMode) {
      developer.log('Memory optimization completed');
    }
  }
}
