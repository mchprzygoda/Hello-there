import 'package:flutter/material.dart';

/// A class that formats colors.
class ColorFormatter {
  /// Formats the color as a hex string.
  static String toHex(Color color) {
    final int rgbValue = color.toARGB32() & 0x00FFFFFF;
    const int hexRadix = 16;
    const int rgbHexLength = 6;

    return '#${rgbValue.toRadixString(hexRadix).toUpperCase().padLeft
    (rgbHexLength, '0')}';
  }

  /// Formats the color as an RGB string.
  static String toRgb(Color color) {
    final int r = (color.r * 255).round();
    final int g = (color.g * 255).round();
    final int b = (color.b * 255).round();

    return 'RGB($r, $g, $b)';
  }
}
