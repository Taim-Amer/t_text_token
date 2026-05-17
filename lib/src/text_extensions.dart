import 'package:flutter/material.dart';
import 'enums.dart';
import 'text_resolver.dart';

extension TContextText on BuildContext {
  TextStyle tStyle(TTextToken token) => TTextResolver.resolve(this, token);
}

extension TStringText on String {
  Text asText({
    required BuildContext context,
    TTextToken token = TTextToken.s14w400,
    Color? color,
    TextAlign? align,
    int? maxLines,
    TextOverflow? overflow,
    TextDecoration? decoration,
    double? height,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    TextDirection? direction,
    StrutStyle? strutStyle,
    TextWidthBasis? textWidthBasis,
    Locale? locale,
    TextHeightBehavior? textHeightBehavior,
    TextScaler? textScaler,
  }) {
    final base = TTextResolver.resolve(context, token);
    final double? responsiveFontSize = _calculateResponsiveFontSize(context, base.fontSize);
    final double calculatedHeight = height ?? base.height ?? 1.2;

    final style = base.copyWith(
      fontSize: responsiveFontSize,
      color: color ?? base.color,
      decoration: decoration,
      height: calculatedHeight,
      fontWeight: fontWeight ?? base.fontWeight,
      fontStyle: fontStyle,
    );

    return Text(
      this,
      style: style,
      textAlign: align,
      maxLines: maxLines,
      overflow: overflow,
      textDirection: direction,
      strutStyle: strutStyle,
      textWidthBasis: textWidthBasis,
      locale: locale,
      textHeightBehavior: textHeightBehavior,
      textScaler: textScaler ?? MediaQuery.textScalerOf(context).clamp(minScaleFactor: 0.8, maxScaleFactor: 1.2),
    );
  }

  SelectableText asSelectable({
    required BuildContext context,
    TTextToken token = TTextToken.s14w400,
    Color? color,
    TextAlign? align,
    int? maxLines,
    TextDecoration? decoration,
    double? height,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    TextDirection? direction,
    StrutStyle? strutStyle,
    TextWidthBasis? textWidthBasis,
    TextHeightBehavior? textHeightBehavior,
    TextScaler? textScaler,
    EditableTextContextMenuBuilder? contextMenuBuilder,
    TextSelectionControls? selectionControls,
    FocusNode? focusNode,
    bool showCursor = false,
    bool autofocus = false,
    SelectionChangedCallback? onSelectionChanged,
    ScrollPhysics? scrollPhysics,
  }) {
    final base = TTextResolver.resolve(context, token);
    final double? responsiveFontSize = _calculateResponsiveFontSize(context, base.fontSize);
    final double calculatedHeight = height ?? base.height ?? 1.2;

    final style = base.copyWith(
      fontSize: responsiveFontSize,
      color: color ?? base.color,
      decoration: decoration,
      height: calculatedHeight,
      fontWeight: fontWeight ?? base.fontWeight,
      fontStyle: fontStyle,
    );

    return SelectableText(
      this,
      style: style,
      textAlign: align,
      maxLines: maxLines,
      textDirection: direction,
      strutStyle: strutStyle,
      textWidthBasis: textWidthBasis,
      textHeightBehavior: textHeightBehavior,
      textScaler: textScaler ?? MediaQuery.textScalerOf(context).clamp(minScaleFactor: 0.8, maxScaleFactor: 1.2),
      contextMenuBuilder: contextMenuBuilder,
      selectionControls: selectionControls,
      focusNode: focusNode,
      showCursor: showCursor,
      autofocus: autofocus,
      onSelectionChanged: onSelectionChanged,
      scrollPhysics: scrollPhysics,
    );
  }

  RichText asRich({
    required BuildContext context,
    TTextToken token = TTextToken.s14w400,
    List<InlineSpan> children = const [],
    Color? color,
    TextAlign? align,
    TextOverflow overflow = TextOverflow.clip,
    int? maxLines,
    TextDirection? direction,
    StrutStyle? strutStyle,
    TextWidthBasis? textWidthBasis,
    Locale? locale,
    TextHeightBehavior? textHeightBehavior,
    TextScaler? textScaler,
  }) {
    final base = TTextResolver.resolve(context, token);
    final double? responsiveFontSize = _calculateResponsiveFontSize(context, base.fontSize);
    final double calculatedHeight = base.height ?? 1.2;

    final style = base.copyWith(
      fontSize: responsiveFontSize,
      color: color ?? base.color,
      height: calculatedHeight,
    );

    return RichText(
      text: TextSpan(text: this, style: style, children: children),
      textAlign: align ?? TextAlign.start,
      overflow: overflow,
      maxLines: maxLines,
      textDirection: direction,
      strutStyle: strutStyle,
      locale: locale,
      textHeightBehavior: textHeightBehavior,
      textWidthBasis: textWidthBasis ?? TextWidthBasis.parent,
      textScaler: textScaler ?? MediaQuery.textScalerOf(context).clamp(minScaleFactor: 0.8, maxScaleFactor: 1.2),
    );
  }

  Text trText({
    required BuildContext context,
    TTextToken token = TTextToken.s14w400,
    Color? color,
    TextAlign? align,
    int? maxLines,
    TextOverflow? overflow,
  }) {
    return asText(
      context: context,
      token: token,
      color: color,
      align: align,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  TextSpan span({
    required BuildContext context,
    TTextToken token = TTextToken.s14w400,
    Color? color,
    List<InlineSpan> children = const [],
    TextDecoration? decoration,
    double? height,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
  }) {
    final base = TTextResolver.resolve(context, token);
    final double? responsiveFontSize = _calculateResponsiveFontSize(context, base.fontSize);
    final double calculatedHeight = height ?? base.height ?? 1.2;

    return TextSpan(
      text: this,
      style: base.copyWith(
        fontSize: responsiveFontSize,
        color: color ?? base.color,
        decoration: decoration,
        height: calculatedHeight,
        fontWeight: fontWeight ?? base.fontWeight,
        fontStyle: fontStyle,
      ),
      children: children,
    );
  }

  double? _calculateResponsiveFontSize(BuildContext ctx, double? baseFontSize) {
    if (baseFontSize == null) return null;
    final double screenWidth = MediaQuery.of(ctx).size.width;
    double scaleFactor = (screenWidth / 360.0).clamp(0.8, 1.2);
    return baseFontSize * scaleFactor;
  }
}

extension TStringQuickGetX on String {
  Text s24w700(BuildContext context) => asText(context: context, token: TTextToken.s24w700);
  Text s16w400(BuildContext context) => asText(context: context, token: TTextToken.s16w400);
  Text s14w700(BuildContext context) => asText(context: context, token: TTextToken.s14w700);
  Text s12w400(BuildContext context) => asText(context: context, token: TTextToken.s12w400);
  Text s16w700(BuildContext context) => asText(context: context, token: TTextToken.s16w700);
  Text s14w400(BuildContext context) => asText(context: context, token: TTextToken.s14w400);

  Text s17w400(BuildContext context) => _asQuickText(context: context, token: TTextToken.s16w400, fontSizeFactor: 17/16);
  Text s17w700(BuildContext context) => _asQuickText(context: context, token: TTextToken.s16w700, fontSizeFactor: 17/16);
}

extension _TStringInternalText on String {
  Text _asQuickText({required BuildContext context, required TTextToken token, double fontSizeFactor = 1.0}) {
    final base = TTextResolver.resolve(context, token);
    final double screenWidth = MediaQuery.of(context).size.width;
    double scaleFactor = (screenWidth / 360.0).clamp(0.8, 1.2);

    final double finalSize = (base.fontSize ?? 14.0) * fontSizeFactor * scaleFactor;

    return Text(
      this,
      style: base.copyWith(fontSize: finalSize, height: base.height ?? 1.2),
    );
  }
}