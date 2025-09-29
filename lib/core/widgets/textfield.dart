import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_test_app/core/theme/app_theme.dart';

class CustomTextField extends StatelessWidget {
  final BuildContext context;
  final EdgeInsetsGeometry? margin;
  final TextEditingController? controller;
  final TextCapitalization textCapitalization;
  final String? hintText;
  final String? errorText;
  final bool autoFocus;
  final Widget? prefixWidget;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? suffixWidget;
  final bool obscureText;
  final int maxLines;
  final bool filled;
  final Color? filledColor;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool hideKeyboard;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;

  const CustomTextField({
    super.key,
    required this.context,
    this.margin,
    this.controller,
    this.hintText,
    this.prefixWidget,
    this.suffixWidget,
    this.filledColor,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.errorText,
    this.filled = true,
    this.maxLines = 1,
    this.validator,
    this.autoFocus = false,
    this.obscureText = false,
    this.hideKeyboard = false,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    final focusedBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: context.colors.secondary),
    );

    final errorBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: context.colors.error),
    );

    return Container(
      margin: margin,
      child: TextFormField(
        controller: controller,
        autofocus: autoFocus,
        inputFormatters: inputFormatters,
        textCapitalization: textCapitalization,
        keyboardType: keyboardType,
        obscureText: obscureText,
        maxLines: maxLines,
        textInputAction: textInputAction,
        onTapOutside: (_) =>
            hideKeyboard ? null : FocusManager.instance.primaryFocus?.unfocus(),
        onChanged: onChanged,
        validator: validator,
        style: TextStyle(
          fontSize: 16,
          color: context.colors.onPrimary,
          fontWeight: FontWeight.w600,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            fontSize: 16,
            color: context.colors.onSurface,
            fontWeight: FontWeight.w400,
          ),
          errorText: errorText,
          errorStyle: TextStyle(
            fontSize: 16,
            color: context.colors.error,
            fontWeight: FontWeight.w400,
          ),
          filled: filled,
          fillColor: filledColor ?? context.colors.surface,
          border: focusedBorder,
          enabledBorder: focusedBorder,
          focusedBorder: focusedBorder,
          errorBorder: errorBorder,
        ),
      ),
    );
  }
}
