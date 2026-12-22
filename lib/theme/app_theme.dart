import 'package:flutter/material.dart';

/// پالت رنگی و تم اختصاصی اپلیکیشن گلستان غدیر (غدیریون)
class GolestanColors {
  GolestanColors._();

  static const Color primaryGreen = Color(0xFF117A37);
  static const Color darkGreen = Color(0xFF0A4D21);
  static const Color deepEmerald = Color(0xFF073818);
  static const Color lightGreen = Color(0xFF28964D);
  static const Color mintSurface = Color(0xFFE9F5EC);
  static const Color softMint = Color(0xFFD5ECD9);
  static const Color gold = Color(0xFFD4AF37);
  static const Color warmGold = Color(0xFFF3C64F);
  static const Color creamGold = Color(0xFFFFF8E1);
  static const Color skyBlue = Color(0xFF4BA3D9);
  static const Color scaffoldBg = Color(0xFFF3F7F2);
  static const Color cardBg = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF18271D);
  static const Color textSecondary = Color(0xFF5A6D60);
  static const Color borderLight = Color(0xFFDCE6DE);
}

/// دسترسی سریع به فونت‌های فارسی اپلیکیشن
class GolestanFonts {
  GolestanFonts._();

  static const String uiFamily = 'Vazirmatn';
  static const String displayFamily = 'Lalezar';
  static const String calligraphyFamily = 'Gulzar';
  static const String naskhFamily = 'Amiri';

  /// تیترهای درشت و جذاب (فونت لاله‌زار)
  static TextStyle display({
    double fontSize = 22,
    Color color = GolestanColors.textPrimary,
    double? height,
    List<Shadow>? shadows,
  }) {
    return TextStyle(
      fontFamily: displayFamily,
      fontSize: fontSize,
      color: color,
      height: height,
      shadows: shadows,
    );
  }

  /// متن‌های هنری، شعارها و جملات معنوی (فونت گلزار)
  static TextStyle calligraphy({
    double fontSize = 15,
    Color color = GolestanColors.darkGreen,
    double? height,
  }) {
    return TextStyle(
      fontFamily: calligraphyFamily,
      fontSize: fontSize,
      color: color,
      height: height ?? 1.6,
    );
  }

  /// متن‌های رسمی، حدیث و بخش‌های فرهنگی (فونت امیری)
  static TextStyle naskh({
    double fontSize = 15,
    FontWeight fontWeight = FontWeight.w700,
    Color color = GolestanColors.textPrimary,
    double? height,
  }) {
    return TextStyle(
      fontFamily: naskhFamily,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height ?? 1.55,
    );
  }
}

/// تبدیل ارقام انگلیسی به فارسی برای نمایش یکدست در رابط کاربری
String toPersianDigits(String input) {
  const en = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
  const fa = ['۰', '۱', '۲', '۳', '۴', '۵', '۶', '۷', '۸', '۹'];
  var result = input;
  for (var i = 0; i < en.length; i++) {
    result = result.replaceAll(en[i], fa[i]);
  }
  return result;
}

/// فرمت‌دهی مبلغ به تومان با جداکننده هزارگان و ارقام فارسی
String formatToman(int amount) {
  final raw = amount.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < raw.length; i++) {
    final reverseIndex = raw.length - i;
    buffer.write(raw[i]);
    if (reverseIndex > 1 && reverseIndex % 3 == 1) {
      buffer.write('٬');
    }
  }
  return '${toPersianDigits(buffer.toString())} تومان';
}

class GolestanTheme {
  GolestanTheme._();

  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: GolestanColors.primaryGreen,
      primary: GolestanColors.primaryGreen,
      secondary: GolestanColors.gold,
      surface: GolestanColors.cardBg,
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: GolestanFonts.uiFamily,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: GolestanColors.scaffoldBg,
      appBarTheme: const AppBarTheme(
        backgroundColor: GolestanColors.primaryGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontFamily: GolestanFonts.displayFamily,
          fontSize: 20,
          color: Colors.white,
        ),
      ),
      cardTheme: CardThemeData(
        color: GolestanColors.cardBg,
        elevation: 2,
        shadowColor: GolestanColors.primaryGreen.withValues(alpha: 0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: GolestanColors.borderLight, width: 0.8),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: GolestanColors.primaryGreen,
          foregroundColor: Colors.white,
          elevation: 2,
          shadowColor: GolestanColors.primaryGreen.withValues(alpha: 0.35),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontFamily: GolestanFonts.uiFamily,
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: GolestanColors.primaryGreen,
          side: const BorderSide(color: GolestanColors.primaryGreen, width: 1.2),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontFamily: GolestanFonts.uiFamily,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: GolestanColors.mintSurface,
        selectedColor: GolestanColors.primaryGreen,
        labelStyle: const TextStyle(
          fontFamily: GolestanFonts.uiFamily,
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        labelStyle: const TextStyle(
          fontFamily: GolestanFonts.uiFamily,
          color: GolestanColors.textSecondary,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: GolestanColors.borderLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: GolestanColors.borderLight),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: GolestanColors.primaryGreen,
            width: 1.6,
          ),
        ),
      ),
    );
  }
}
