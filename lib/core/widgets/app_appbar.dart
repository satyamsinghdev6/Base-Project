import '../../exports.dart';

class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool centerTitle;
  final Gradient? gradient;

  const AppAppBar({
    super.key,
    required this.title,
    this.actions,
    this.centerTitle = true,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
        style: TextStyle(fontSize: 18.spx),
      ),
      centerTitle: centerTitle,
      actions: actions,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: gradient ??
              const LinearGradient(
                colors: [Colors.blue, Colors.purple],
              ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(8.hp);
}
