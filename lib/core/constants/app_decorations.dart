import '../../exports.dart';

class AppDecorations {
  static OutlineInputBorder _border(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(18.rpx),
      borderSide: BorderSide(color: color, width: 1.2),
    );
  }

  static InputDecoration input({
    required String hint,
    String? label,
    Widget? prefix,
    Widget? suffix,
  }) {
    return InputDecoration(
      hintText: hint,
      labelText: label,
      prefixIcon: prefix,
      suffixIcon: suffix,
      contentPadding: EdgeInsets.symmetric(
        horizontal: 5.wp,
        vertical: 1.8.hp,
      ),
      filled: true,
      fillColor: Get.isDarkMode
          ? Colors.white.withValues(alpha: 0.05)
          : Colors.grey.shade100,
      enabledBorder: _border(Colors.grey.shade300),
      focusedBorder: _border(Colors.blue),
      errorBorder: _border(Colors.red),
      focusedErrorBorder: _border(Colors.red),
    );
  }

  static BoxDecoration card({
    Color? color,
  }) {
    return BoxDecoration(
      color: color ??
          (Get.isDarkMode
              ? Colors.white.withValues(alpha: 0.05)
              : Colors.white),
      borderRadius: BorderRadius.circular(22.rpx),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.06),
          blurRadius: 12,
          offset: const Offset(0, 6),
        ),
      ],
    );
  }
}
