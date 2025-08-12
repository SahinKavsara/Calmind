import 'package:flutter/material.dart';

/// Kullanım:
/// final ts = AppTextStyles.of(context);
/// Text('Başlık', style: ts.heading2Bold);
class AppTextStyles {
  AppTextStyles._(this._scheme);

  final ColorScheme _scheme;

  /// Kısayol
  factory AppTextStyles.of(BuildContext context) =>
      AppTextStyles._(Theme.of(context).colorScheme);

  // Font ailesi
  static const String _font = 'DM Sans';

  // -------------------------------
  // Heading 1 (60)
  // -------------------------------
  TextStyle get heading1Light   => TextStyle(fontFamily: _font, fontSize: 60, fontWeight: FontWeight.w300, color: _scheme.onSurface);
  TextStyle get heading1Regular => TextStyle(fontFamily: _font, fontSize: 60, fontWeight: FontWeight.w400, color: _scheme.onSurface);
  TextStyle get heading1Medium  => TextStyle(fontFamily: _font, fontSize: 60, fontWeight: FontWeight.w500, color: _scheme.onSurface);
  TextStyle get heading1Bold    => TextStyle(fontFamily: _font, fontSize: 60, fontWeight: FontWeight.w700, color: _scheme.onSurface);

  // -------------------------------
  // Heading 2 (48)
  // -------------------------------
  TextStyle get heading2Light   => TextStyle(fontFamily: _font, fontSize: 48, fontWeight: FontWeight.w300, color: _scheme.onSurface);
  TextStyle get heading2Regular => TextStyle(fontFamily: _font, fontSize: 48, fontWeight: FontWeight.w400, color: _scheme.onSurface);
  TextStyle get heading2Medium  => TextStyle(fontFamily: _font, fontSize: 48, fontWeight: FontWeight.w500, color: _scheme.onSurface);
  TextStyle get heading2Bold    => TextStyle(fontFamily: _font, fontSize: 48, fontWeight: FontWeight.w700, color: _scheme.onSurface);

  // -------------------------------
  // Heading 3 (40)
  // -------------------------------
  TextStyle get heading3Light   => TextStyle(fontFamily: _font, fontSize: 40, fontWeight: FontWeight.w300, color: _scheme.onSurface);
  TextStyle get heading3Regular => TextStyle(fontFamily: _font, fontSize: 40, fontWeight: FontWeight.w400, color: _scheme.onSurface);
  TextStyle get heading3Medium  => TextStyle(fontFamily: _font, fontSize: 40, fontWeight: FontWeight.w500, color: _scheme.onSurface);
  TextStyle get heading3Bold    => TextStyle(fontFamily: _font, fontSize: 40, fontWeight: FontWeight.w700, color: _scheme.onSurface);

  // -------------------------------
  // Heading 4 (30)
  // -------------------------------
  TextStyle get heading4Light   => TextStyle(fontFamily: _font, fontSize: 30, fontWeight: FontWeight.w300, color: _scheme.onSurface);
  TextStyle get heading4Regular => TextStyle(fontFamily: _font, fontSize: 30, fontWeight: FontWeight.w400, color: _scheme.onSurface);
  TextStyle get heading4Medium  => TextStyle(fontFamily: _font, fontSize: 30, fontWeight: FontWeight.w500, color: _scheme.onSurface);
  TextStyle get heading4Bold    => TextStyle(fontFamily: _font, fontSize: 30, fontWeight: FontWeight.w700, color: _scheme.onSurface);

  // -------------------------------
  // Heading 5 (25)
  // -------------------------------
  TextStyle get heading5Light   => TextStyle(fontFamily: _font, fontSize: 25, fontWeight: FontWeight.w300, color: _scheme.onSurface);
  TextStyle get heading5Regular => TextStyle(fontFamily: _font, fontSize: 25, fontWeight: FontWeight.w400, color: _scheme.onSurface);
  TextStyle get heading5Medium  => TextStyle(fontFamily: _font, fontSize: 25, fontWeight: FontWeight.w500, color: _scheme.onSurface);
  TextStyle get heading5Bold    => TextStyle(fontFamily: _font, fontSize: 25, fontWeight: FontWeight.w700, color: _scheme.onSurface);

  // -------------------------------
  // Heading 6 (20)
  // -------------------------------
  TextStyle get heading6Light   => TextStyle(fontFamily: _font, fontSize: 20, fontWeight: FontWeight.w300, color: _scheme.onSurface);
  TextStyle get heading6Regular => TextStyle(fontFamily: _font, fontSize: 20, fontWeight: FontWeight.w400, color: _scheme.onSurface);
  TextStyle get heading6Medium  => TextStyle(fontFamily: _font, fontSize: 20, fontWeight: FontWeight.w500, color: _scheme.onSurface);
  TextStyle get heading6Bold    => TextStyle(fontFamily: _font, fontSize: 20, fontWeight: FontWeight.w700, color: _scheme.onSurface);

  // -------------------------------
  // Body (16)
  // -------------------------------
  TextStyle get bodyLight       => TextStyle(fontFamily: _font, fontSize: 16, fontWeight: FontWeight.w300, color: _scheme.onSurface);
  TextStyle get bodyRegular     => TextStyle(fontFamily: _font, fontSize: 16, fontWeight: FontWeight.w400, color: _scheme.onSurface);
  TextStyle get bodyMedium      => TextStyle(fontFamily: _font, fontSize: 16, fontWeight: FontWeight.w500, color: _scheme.onSurface);
  TextStyle get bodyBold        => TextStyle(fontFamily: _font, fontSize: 16, fontWeight: FontWeight.w700, color: _scheme.onSurface);

  // -------------------------------
  // Body 2 (14)
  // -------------------------------
  TextStyle get body2Light      => TextStyle(fontFamily: _font, fontSize: 14, fontWeight: FontWeight.w300, color: _scheme.onSurface);
  TextStyle get body2Regular    => TextStyle(fontFamily: _font, fontSize: 14, fontWeight: FontWeight.w400, color: _scheme.onSurface);
  TextStyle get body2Medium     => TextStyle(fontFamily: _font, fontSize: 14, fontWeight: FontWeight.w500, color: _scheme.onSurface);
  TextStyle get body2Bold       => TextStyle(fontFamily: _font, fontSize: 14, fontWeight: FontWeight.w700, color: _scheme.onSurface);

  // -------------------------------
  // Caption (12)
  // -------------------------------
  TextStyle get captionLight    => TextStyle(fontFamily: _font, fontSize: 12, fontWeight: FontWeight.w300, color: _scheme.onSurfaceVariant);
  TextStyle get captionRegular  => TextStyle(fontFamily: _font, fontSize: 12, fontWeight: FontWeight.w400, color: _scheme.onSurfaceVariant);
  TextStyle get captionMedium   => TextStyle(fontFamily: _font, fontSize: 12, fontWeight: FontWeight.w500, color: _scheme.onSurfaceVariant);
  TextStyle get captionBold     => TextStyle(fontFamily: _font, fontSize: 12, fontWeight: FontWeight.w700, color: _scheme.onSurfaceVariant);
}

/// Daha ergonomik kullanım için BuildContext extension
extension AppTextStylesX on BuildContext {
  AppTextStyles get textStyles => AppTextStyles.of(this);
}
