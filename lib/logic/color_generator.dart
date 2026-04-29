import 'dart:math';

import 'package:flutter/material.dart';

/// A class that generates random colors.
class ColorGenerator {
  /// The random number generator.

  final Random _random;
  /// The constructor for the ColorGenerator class.
  ColorGenerator({Random? random}) : _random = random ?? Random();


  /// Generates a full RGB color space value (256^3 = 16,777,216 colors).
  Color generate() {

    const int rgbChannelMaxExclusive = 256;
    const double fullyOpaqueAlpha = 1;

    return Color.fromRGBO(
      _random.nextInt(rgbChannelMaxExclusive),
      _random.nextInt(rgbChannelMaxExclusive),
      _random.nextInt(rgbChannelMaxExclusive),
      fullyOpaqueAlpha,
    );
  }
}
