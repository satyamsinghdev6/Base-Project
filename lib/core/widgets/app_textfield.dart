
import '../../exports.dart';
import '../constants/app_decorations.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;

  /// Optional
  final String? label;
  final bool isPassword;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final Widget? prefix;
  final Widget? suffix;
  final int maxLines;
  final bool enabled;

  /// Override Decoration
  final InputDecoration? decoration;

  const AppTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.label,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.prefix,
    this.suffix,
    this.maxLines = 1,
    this.enabled = true,
    this.decoration,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 1.hp),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword,
        keyboardType: keyboardType,
        validator: validator,
        maxLines: maxLines,
        enabled: enabled,
        style: TextStyle(fontSize: 15.spx),
        decoration: decoration ??
            AppDecorations.input(
              hint: hint,
              label: label,
              prefix: prefix,
              suffix: suffix,
            ),
      ),
    );
  }
}

