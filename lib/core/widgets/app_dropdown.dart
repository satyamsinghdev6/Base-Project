import '../../exports.dart';
import 'package:dropdown_search/dropdown_search.dart';
import '../constants/app_decorations.dart';

class AppDropdown<T> extends StatelessWidget {
  final List<T> items;
  final T? value;
  final String hint;
  final Function(T?) onChanged;
  final String Function(T)? itemAsString;

  const AppDropdown({
    super.key,
    required this.items,
    required this.value,
    required this.hint,
    required this.onChanged,
    this.itemAsString,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownSearch<T>(
      selectedItem: value,

      // ✅ NEW API (v6)
      items: (filter, loadProps) async => items,

      popupProps: PopupProps.menu(
        showSearchBox: true,
        searchFieldProps: TextFieldProps(
          decoration: AppDecorations.input(hint: "Search..."),
        ),
      ),

      decoratorProps: DropDownDecoratorProps(
        decoration: AppDecorations.input(hint: hint),
      ),

      itemAsString: itemAsString,

      onChanged: onChanged,
    );
  }
}
