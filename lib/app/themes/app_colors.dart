
import '../../exports.dart';


class AppColors {
  // ======================================================
  // 🔵 BRAND COLORS
  // ======================================================

  static const primary = Color(0xFF2563EB);
  static const primaryDark = Color(0xFF1E40AF);

  static const secondary = Color(0xFF9333EA);

  // ======================================================
  // 🟢 STATUS COLORS
  // ======================================================

  static const success = Color(0xFF16A34A);
  static const error = Color(0xFFDC2626);
  static const warning = Color(0xFFF59E0B);
  static const info = Color(0xFF0EA5E9);

  // ======================================================
  // 🎨 BACKGROUND COLORS
  // ======================================================

  static Color get background =>
      Get.isDarkMode ? const Color(0xFF121212) : const Color(0xFFF9FAFB);

  static Color get surface =>
      Get.isDarkMode ? const Color(0xFF1E1E1E) : Colors.white;

  static Color get card =>
      Get.isDarkMode ? const Color(0xFF1F2937) : Colors.white;

  // ======================================================
  // 📝 TEXT COLORS
  // ======================================================

  static Color get textPrimary =>
      Get.isDarkMode ? Colors.white : const Color(0xFF111827);

  static Color get textSecondary =>
      Get.isDarkMode ? Colors.white70 : const Color(0xFF6B7280);

  static Color get hint =>
      Get.isDarkMode ? Colors.white54 : const Color(0xFF9CA3AF);

  // ======================================================
  // 🧱 BORDER & DIVIDER
  // ======================================================

  static Color get border =>
      Get.isDarkMode ? Colors.white12 : const Color(0xFFE5E7EB);

  static Color get divider =>
      Get.isDarkMode ? Colors.white10 : const Color(0xFFD1D5DB);

  // ======================================================
  // ⚪ DISABLED
  // ======================================================

  static Color get disabled =>
      Get.isDarkMode ? Colors.white30 : const Color(0xFFBDBDBD);

  // ======================================================
  // 🌫 SHADOW
  // ======================================================

  static Color get shadow =>
      Colors.black.withValues(alpha:Get.isDarkMode ? 0.4 : 0.08);
}
