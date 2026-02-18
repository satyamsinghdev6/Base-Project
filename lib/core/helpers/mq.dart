
import '../../exports.dart';

class MQ {
  static double get width => Get.width;
  static double get height => Get.height;

  /// Percentage width
  static double w(double percent) => width * percent;

  /// Percentage height
  static double h(double percent) => height * percent;

  /// Safe area padding
  static double get top => MediaQuery.of(Get.context!).padding.top;
  static double get bottom => MediaQuery.of(Get.context!).padding.bottom;

  /// Responsive breakpoints
  static bool get isMobile => width < 600;
  static bool get isTablet => width >= 600 && width < 1024;
  static bool get isDesktop => width >= 1024;
}
