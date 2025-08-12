import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTheme {
  //Renk paleti
  static const Color peach      = Color(0xFFFCD8CD);
  static const Color blushPink  = Color(0xFFFEEBF6);
  static const Color lavender   = Color(0xFFEBD6FB);
  static const Color indigo     = Color(0xFF687FE5);
  static const Color lemon      = Color(0xFFFFFACA);
  static const Color sky        = Color(0xFFE7F6FF);

  // Metin renkleri
  static const Color textPrimary = Color(0xFF232323);
  static const Color textOnLight = Color(0xFF232323);
  static const Color textOnDark  = Color(0xFFFFFFFF);

  // DM Sans ortak
  static const String _font = 'DM Sans';

  // ========== Başlıklar ==========
  // H1 (60)
  static final TextStyle h1Light   = TextStyle(fontFamily: _font, fontSize: 60.sp, fontWeight: FontWeight.w300, color: textPrimary);
  static final TextStyle h1Regular = TextStyle(fontFamily: _font, fontSize: 60.sp, fontWeight: FontWeight.w400, color: textPrimary);
  static final TextStyle h1Medium  = TextStyle(fontFamily: _font, fontSize: 60.sp, fontWeight: FontWeight.w500, color: textPrimary);
  static final TextStyle h1Bold    = TextStyle(fontFamily: _font, fontSize: 60.sp, fontWeight: FontWeight.w700, color: textPrimary);

  // H2 (48)
  static final TextStyle h2Light   = TextStyle(fontFamily: _font, fontSize: 48.sp, fontWeight: FontWeight.w300, color: textPrimary);
  static final TextStyle h2Regular = TextStyle(fontFamily: _font, fontSize: 48.sp, fontWeight: FontWeight.w400, color: textPrimary);
  static final TextStyle h2Medium  = TextStyle(fontFamily: _font, fontSize: 48.sp, fontWeight: FontWeight.w500, color: textPrimary);
  static final TextStyle h2Bold    = TextStyle(fontFamily: _font, fontSize: 48.sp, fontWeight: FontWeight.w700, color: textPrimary);

  // H3 (40)
  static final TextStyle h3Light   = TextStyle(fontFamily: _font, fontSize: 40.sp, fontWeight: FontWeight.w300, color: textPrimary);
  static final TextStyle h3Regular = TextStyle(fontFamily: _font, fontSize: 40.sp, fontWeight: FontWeight.w400, color: textPrimary);
  static final TextStyle h3Medium  = TextStyle(fontFamily: _font, fontSize: 40.sp, fontWeight: FontWeight.w500, color: textPrimary);
  static final TextStyle h3Bold    = TextStyle(fontFamily: _font, fontSize: 40.sp, fontWeight: FontWeight.w700, color: textPrimary);

  // H4 (30)
  static final TextStyle h4Light   = TextStyle(fontFamily: _font, fontSize: 30.sp, fontWeight: FontWeight.w300, color: textPrimary);
  static final TextStyle h4Regular = TextStyle(fontFamily: _font, fontSize: 30.sp, fontWeight: FontWeight.w400, color: textPrimary);
  static final TextStyle h4Medium  = TextStyle(fontFamily: _font, fontSize: 30.sp, fontWeight: FontWeight.w500, color: textPrimary);
  static final TextStyle h4Bold    = TextStyle(fontFamily: _font, fontSize: 30.sp, fontWeight: FontWeight.w700, color: textPrimary);

  // H5 (25)
  static final TextStyle h5Light   = TextStyle(fontFamily: _font, fontSize: 25.sp, fontWeight: FontWeight.w300, color: textPrimary);
  static final TextStyle h5Regular = TextStyle(fontFamily: _font, fontSize: 25.sp, fontWeight: FontWeight.w400, color: textPrimary);
  static final TextStyle h5Medium  = TextStyle(fontFamily: _font, fontSize: 25.sp, fontWeight: FontWeight.w500, color: textPrimary);
  static final TextStyle h5Bold    = TextStyle(fontFamily: _font, fontSize: 25.sp, fontWeight: FontWeight.w700, color: textPrimary);

  // H6 (20)
  static final TextStyle h6Light   = TextStyle(fontFamily: _font, fontSize: 20.sp, fontWeight: FontWeight.w300, color: textPrimary);
  static final TextStyle h6Regular = TextStyle(fontFamily: _font, fontSize: 20.sp, fontWeight: FontWeight.w400, color: textPrimary);
  static final TextStyle h6Medium  = TextStyle(fontFamily: _font, fontSize: 20.sp, fontWeight: FontWeight.w500, color: textPrimary);
  static final TextStyle h6Bold    = TextStyle(fontFamily: _font, fontSize: 20.sp, fontWeight: FontWeight.w700, color: textPrimary);

  // ========== Body ==========
  // body (16)
  static final TextStyle bodyLight   = TextStyle(fontFamily: _font, fontSize: 16.sp, fontWeight: FontWeight.w300, color: textPrimary);
  static final TextStyle bodyRegular = TextStyle(fontFamily: _font, fontSize: 16.sp, fontWeight: FontWeight.w400, color: textPrimary);
  static final TextStyle bodyMedium  = TextStyle(fontFamily: _font, fontSize: 16.sp, fontWeight: FontWeight.w500, color: textPrimary);
  static final TextStyle bodyBold    = TextStyle(fontFamily: _font, fontSize: 16.sp, fontWeight: FontWeight.w700, color: textPrimary);

  // body2 (14)
  static final TextStyle body2Light   = TextStyle(fontFamily: _font, fontSize: 14.sp, fontWeight: FontWeight.w300, color: textPrimary);
  static final TextStyle body2Regular = TextStyle(fontFamily: _font, fontSize: 14.sp, fontWeight: FontWeight.w400, color: textPrimary);
  static final TextStyle body2Medium  = TextStyle(fontFamily: _font, fontSize: 14.sp, fontWeight: FontWeight.w500, color: textPrimary);
  static final TextStyle body2Bold    = TextStyle(fontFamily: _font, fontSize: 14.sp, fontWeight: FontWeight.w700, color: textPrimary);

  // caption (12)
  static final TextStyle captionLight   = TextStyle(fontFamily: _font, fontSize: 12.sp, fontWeight: FontWeight.w300, color: textPrimary);
  static final TextStyle captionRegular = TextStyle(fontFamily: _font, fontSize: 12.sp, fontWeight: FontWeight.w400, color: textPrimary);
  static final TextStyle captionMedium  = TextStyle(fontFamily: _font, fontSize: 12.sp, fontWeight: FontWeight.w500, color: textPrimary);
  static final TextStyle captionBold    = TextStyle(fontFamily: _font, fontSize: 12.sp, fontWeight: FontWeight.w700, color: textPrimary);
}
