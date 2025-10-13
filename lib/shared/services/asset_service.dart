import 'package:flutter/services.dart';
import 'package:pdf/widgets.dart' as pw;

/// Service for lazy loading of assets to improve startup performance
class AssetService {
  static Uint8List? _logoData;
  static pw.Font? _fontData;
  static pw.Font? _fontBoldData;
  
  /// Get logo data with lazy loading
  static Future<Uint8List> getLogo() async {
    if (_logoData == null) {
      try {
        final data = await rootBundle.load('assets/LuxView.png');
        _logoData = data.buffer.asUint8List();
      } catch (e) {
        // Return empty data if logo not found
        _logoData = Uint8List(0);
      }
    }
    return _logoData!;
  }
  
  /// Get font data with lazy loading
  static Future<pw.Font> getFont() async {
    _fontData ??= pw.Font.helvetica();
    return _fontData!;
  }
  
  /// Get bold font data with lazy loading
  static Future<pw.Font> getFontBold() async {
    _fontBoldData ??= pw.Font.helveticaBold();
    return _fontBoldData!;
  }
  
  /// Clear cached assets to free memory
  static void clearCache() {
    _logoData = null;
    _fontData = null;
    _fontBoldData = null;
  }
  
  /// Check if assets are cached
  static bool get hasCachedAssets => 
      _logoData != null || _fontData != null || _fontBoldData != null;
}
