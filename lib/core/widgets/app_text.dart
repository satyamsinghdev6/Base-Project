import '../../exports.dart';

class AppText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final TextAlign? align;
  final int? maxLines;
  final TextOverflow? overflow;

  const AppText._(
      this.text, {
        required this.style,
        this.align,
        this.maxLines,
        this.overflow,
      });

  // =====================================================
  // 🔥 STATIC SHORTCUTS (ULTRA CLEAN)
  // =====================================================

  factory AppText.h1(
      String text, {
        TextAlign? align,
        int? maxLines,
        TextOverflow? overflow,
        Color? color,
      }) {
    return AppText._(
      text,
      style: AppTextStyles.h1().copyWith(color: color),
      align: align,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  factory AppText.h2(
      String text, {
        TextAlign? align,
        Color? color,
      }) {
    return AppText._(
      text,
      style: AppTextStyles.h2().copyWith(color: color),
      align: align,
    );
  }

  factory AppText.body(
      String text, {
        TextAlign? align,
        Color? color,
        int? maxLines,
        TextOverflow? overflow,
      }) {
    return AppText._(
      text,
      style: AppTextStyles.body().copyWith(color: color),
      align: align,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  factory AppText.caption(
      String text, {
        TextAlign? align,
        Color? color,
      }) {
    return AppText._(
      text,
      style: AppTextStyles.caption().copyWith(color: color),
      align: align,
    );
  }

  factory AppText.button(
      String text, {
        TextAlign? align,
      }) {
    return AppText._(
      text,
      style: AppTextStyles.button(),
      align: align,
    );
  }

  // =====================================================
  // BUILD
  // =====================================================

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: style,
      textAlign: align,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}






class AppTextStyles {
  static TextStyle _base({
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color? color,
  }) {
    return TextStyle(
      fontSize: size.spx,
      fontWeight: weight,
      color: color ??
          (Get.isDarkMode ? Colors.white : Colors.black),
    );
  }

  // -------------------------------------------------
  // Headings
  // -------------------------------------------------
  static TextStyle h1() => _base(size: 26, weight: FontWeight.bold);
  static TextStyle h2() => _base(size: 22, weight: FontWeight.w600);
  static TextStyle h3() => _base(size: 18, weight: FontWeight.w600);

  // -------------------------------------------------
  // Body
  // -------------------------------------------------
  static TextStyle body() => _base(size: 14);
  static TextStyle bodyMedium() =>
      _base(size: 15, weight: FontWeight.w500);

  // -------------------------------------------------
  // Caption
  // -------------------------------------------------
  static TextStyle caption() =>
      _base(size: 12, weight: FontWeight.w400);

  // -------------------------------------------------
  // Button
  // -------------------------------------------------
  static TextStyle button() =>
      _base(size: 16, weight: FontWeight.w600, color: Colors.white);
}
