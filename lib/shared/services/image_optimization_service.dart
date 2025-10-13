import 'dart:typed_data';
import 'package:flutter/services.dart';

/// Service for optimizing image loading and caching
class ImageOptimizationService {
  static final Map<String, Uint8List> _imageCache = {};
  static const int _maxCacheSize = 50 * 1024 * 1024; // 50MB
  static int _currentCacheSize = 0;
  
  /// Load and cache image with optimization
  static Future<Uint8List> loadOptimizedImage(String assetPath) async {
    // Check cache first
    if (_imageCache.containsKey(assetPath)) {
      return _imageCache[assetPath]!;
    }
    
    try {
      // Load image data
      final data = await rootBundle.load(assetPath);
      final bytes = data.buffer.asUint8List();
      
      // Check cache size limit
      if (_currentCacheSize + bytes.length > _maxCacheSize) {
        _clearOldestCache();
      }
      
      // Cache the image
      _imageCache[assetPath] = bytes;
      _currentCacheSize += bytes.length;
      
      return bytes;
    } catch (e) {
      // Return empty bytes if image not found
      return Uint8List(0);
    }
  }
  
  /// Get cached image
  static Uint8List? getCachedImage(String assetPath) {
    return _imageCache[assetPath];
  }
  
  /// Clear specific image from cache
  static void clearImage(String assetPath) {
    if (_imageCache.containsKey(assetPath)) {
      _currentCacheSize -= _imageCache[assetPath]!.length;
      _imageCache.remove(assetPath);
    }
  }
  
  /// Clear all image cache
  static void clearAllCache() {
    _imageCache.clear();
    _currentCacheSize = 0;
  }
  
  /// Clear oldest cache entries
  static void _clearOldestCache() {
    if (_imageCache.isEmpty) return;
    
    // Remove oldest entry (simple FIFO)
    final oldestKey = _imageCache.keys.first;
    final oldestBytes = _imageCache.remove(oldestKey)!;
    _currentCacheSize -= oldestBytes.length;
  }
  
  /// Get cache statistics
  static Map<String, dynamic> getCacheStats() {
    return {
      'cachedImages': _imageCache.length,
      'cacheSize': _currentCacheSize,
      'maxCacheSize': _maxCacheSize,
      'cacheUsagePercent': (_currentCacheSize / _maxCacheSize * 100).round(),
    };
  }
  
  /// Preload critical images
  static Future<void> preloadCriticalImages() async {
    const criticalImages = [
      'assets/LuxView.png',
      // Add other critical images here
    ];
    
    for (final imagePath in criticalImages) {
      await loadOptimizedImage(imagePath);
    }
  }
}
