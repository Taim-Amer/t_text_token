import 'package:flutter/material.dart';

class TTextConfig {
  TTextConfig._();

  static Color? _lightPrimary;
  static Color? _darkPrimary;
  static String? _fontFamily;
  static List<String>? _fontFamilyFallback;

  static void initialize({
    required Color lightPrimary,
    required Color darkPrimary,
    String? fontFamily = 'Nunito',
    List<String>? fontFamilyFallback = const ['Ramis'],
  }) {
    _lightPrimary = lightPrimary;
    _darkPrimary = darkPrimary;
    _fontFamily = fontFamily;
    _fontFamilyFallback = fontFamilyFallback;
  }

  static Color getPrimary(bool isDark) =>
      isDark ? (_darkPrimary ?? Colors.white) : (_lightPrimary ?? Colors.black);

  static String? get fontFamily => _fontFamily;
  static List<String>? get fontFamilyFallback => _fontFamilyFallback;
}