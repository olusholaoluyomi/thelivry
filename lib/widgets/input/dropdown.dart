import 'package:flutter/material.dart';

class Dropdown<T> extends FormField<T> {
  Dropdown({
    super.key,
    super.validator,
    T? initialSelection,
    required List<DropdownMenuEntry<T>> dropdownMenuEntries,
    void Function(T?)? onSelected,
    String? hintText,
    AutovalidateMode super.autovalidateMode = AutovalidateMode.disabled,
  }) : super(
          initialValue: initialSelection,
          builder: (FormFieldState<T> state) {
            return DropdownMenu<T>(
              initialSelection: state.value ?? initialSelection,
              dropdownMenuEntries: dropdownMenuEntries,
              hintText: hintText,
              errorText: state.errorText, // shows validation error
              width: double.infinity,
              onSelected: (val) {
                state.didChange(val); // updates form field state
                onSelected?.call(val);
              },
              inputDecorationTheme: const InputDecorationTheme(
                filled: true,
                fillColor: Color(0xFFF5F5F5),
                contentPadding: EdgeInsets.all(20),
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFFE54335)),
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ),
              menuStyle: MenuStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.white),
                elevation: const WidgetStatePropertyAll(6),
                padding: const WidgetStatePropertyAll(
                  EdgeInsets.symmetric(vertical: 8),
                ),
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                shadowColor: const WidgetStatePropertyAll(Colors.black26),
              ),
            );
          },
        );
}
