import '../../exports.dart';

class AppForm extends StatefulWidget {
  final Widget child;
  final GlobalKey<FormState>? formKey;

  const AppForm({
    super.key,
    required this.child,
    this.formKey,
  });

  @override
  State<AppForm> createState() => _AppFormState();
}

class _AppFormState extends State<AppForm> {
  late final GlobalKey<FormState> _key;

  @override
  void initState() {
    _key = widget.formKey ?? GlobalKey<FormState>();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _key,
      child: widget.child,
    );
  }
}
