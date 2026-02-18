import '../../exports.dart';

extension ResponsiveExtension on num {
  /// Percentage width
  double get wp => MQ.w(this / 100);

  /// Percentage height
  double get hp => MQ.h(this / 100);

  /// Scaled font
  double get spx => toDouble().sp;

  /// Radius
  double get rpx => toDouble().r;

  /// Width scaling
  double get wpx => toDouble().w;

  /// Height scaling
  double get hpx => toDouble().h;
}
