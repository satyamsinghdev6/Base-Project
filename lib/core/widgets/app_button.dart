import '../../exports.dart';

enum ButtonType { primary, outline, danger, gradient }

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final ButtonType type;
  final bool isLoading;

  /// Override
  final Gradient? gradient;
  final Color? color;
  final double? height;

  const AppButton({
    super.key,
    required this.text,
    required this.onTap,
    this.type = ButtonType.primary,
    this.isLoading = false,
    this.gradient,
    this.color,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = color ?? _getColor();

    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: Container(
        height: height ?? 6.hp,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.rpx),
          color: type == ButtonType.gradient ? null : bgColor,
          gradient: type == ButtonType.gradient
              ? gradient ??
              const LinearGradient(
                colors: [Colors.blue, Colors.purple],
              )
              : null,
          border: type == ButtonType.outline
              ? Border.all(color: bgColor)
              : null,
        ),
        child: isLoading
            ? const CircularProgressIndicator(color: Colors.white)
            : Text(
          text,
          style: TextStyle(
            fontSize: 16.spx,
            color: type == ButtonType.outline
                ? bgColor
                : Colors.white,
          ),
        ),
      ),
    );
  }

  Color _getColor() {
    switch (type) {
      case ButtonType.primary:
        return Colors.blue;
      case ButtonType.outline:
        return Colors.blue;
      case ButtonType.danger:
        return Colors.red;
      case ButtonType.gradient:
        return Colors.transparent;
    }
  }
}
