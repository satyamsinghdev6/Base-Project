import '../../exports.dart';
import '../constants/app_decorations.dart';

class AppContainer extends StatelessWidget {
  final Widget child;

  /// Optional Overrides
  final EdgeInsets? padding;
  final Color? color;
  final BorderRadius? borderRadius;
  final List<BoxShadow>? boxShadow;
  final Border? border;
  final double? width;
  final double? height;
  final VoidCallback? onTap;

  const AppContainer({
    super.key,
    required this.child,
    this.padding,
    this.color,
    this.borderRadius,
    this.boxShadow,
    this.border,
    this.width,
    this.height,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final defaultDecoration = AppDecorations.card(color: color);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        padding: padding ?? EdgeInsets.all(5.wp),
        decoration: defaultDecoration.copyWith(
          borderRadius:
          borderRadius ?? defaultDecoration.borderRadius,
          boxShadow: boxShadow ?? defaultDecoration.boxShadow,
          border: border ?? defaultDecoration.border,
        ),
        child: child,
      ),
    );
  }
}


