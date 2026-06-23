import 'package:flutter/material.dart';

String? notNull(String? value) {
  if (value == null || value.isEmpty || value.trim().length <= 1) {
    return 'Required';
  }
  return null;
}

class Input extends StatelessWidget {
  final TextEditingController? controller;
  final String? initialValue;
  final String? hintText;
  final String? labelText;
  final int? maxLength;
  final int? maxLines;
  final int? minLines;
  final bool obscureText;
  final bool readOnly;
  final bool underline;
  final TextInputType? keyboardType;
  final TextAlign textAlign;
  final void Function(String)? onChanged;
  final void Function(String?)? onSaved;
  final String? Function(String?)? validator;
  final Widget? prefixIcon;
  final Widget? prefix;
  final Widget? suffixIcon;
  final Color? fillColor;
  final Widget? suffix;
  final TextInputAction? textInputAction;
  final FocusNode? focusNode;
  final TextStyle? style;

  const Input({
    super.key,
    this.controller,
    this.focusNode,
    this.maxLength,
    this.fillColor,
    this.initialValue,
    this.hintText,
    this.maxLines,
    this.minLines,
    this.labelText,
    this.obscureText = false,
    this.readOnly = false,
    this.underline = false,
    this.keyboardType,
    this.textAlign = TextAlign.start,
    this.onChanged,
    this.onSaved,
    this.validator,
    this.prefixIcon,
    this.prefix,
    this.suffixIcon,
    this.suffix,
    this.textInputAction,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      minLines: minLines,
      readOnly: readOnly,
      initialValue: initialValue,
      controller: controller,
      focusNode: focusNode,
      obscureText: obscureText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      textAlign: textAlign,
      onChanged: onChanged,
      maxLength: maxLength,
      style: style ?? const TextStyle(fontSize: 16),
      decoration: InputDecoration(
        prefixIcon: prefixIcon,
        prefix: prefix,
        suffixIcon: suffixIcon,
        suffix: suffix,
        filled: true,
        fillColor: fillColor ??
            (underline ? Colors.transparent : const Color(0xFFF5F5F5)),
        contentPadding: underline ? null : const EdgeInsets.all(20),
        border: underline
            ? null
            : const OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
        focusedBorder: underline
            ? const UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFE5E6E5)),
              )
            : null,
        enabledBorder: underline
            ? const UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFE5E6E5)),
              )
            : null,
        hintText: hintText,
        labelText: labelText,
        counterText: '',
        errorBorder: underline
            ? const UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFE54335)),
              )
            : const OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFE54335)),
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
      ),
      validator: validator,
      onSaved: onSaved,
      maxLines: maxLines ?? 1, // ✅ Prevent null error
    );
  }
}
