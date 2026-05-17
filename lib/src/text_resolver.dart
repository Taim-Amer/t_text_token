import 'package:flutter/material.dart';
import 'enums.dart';
import 'text_config.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TTextResolver {
  const TTextResolver._();

  static TextStyle resolve(BuildContext context, TTextToken token) {
    final tokenName = token.name;

    final size = double.parse(RegExp(r's(\d+)').firstMatch(tokenName)!.group(1)!);
    final weightNumber = int.parse(RegExp(r'w(\d+)').firstMatch(tokenName)!.group(1)!);

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return TextStyle(
      fontSize: size.sp,
      fontWeight: FontWeight.values.firstWhere((e) => e.value == weightNumber),
      color: TTextConfig.getPrimary(isDark),
      fontFamily: TTextConfig.fontFamily,
      fontFamilyFallback: TTextConfig.fontFamilyFallback,
    );
  }
}