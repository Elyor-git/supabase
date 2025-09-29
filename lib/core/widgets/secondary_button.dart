import 'package:flutter/material.dart';
import 'package:supabase_test_app/core/extensions/font_extension.dart';
import 'package:supabase_test_app/core/extensions/text_extension.dart';
import 'package:supabase_test_app/core/theme/app_colors.dart';
import 'package:supabase_test_app/core/theme/app_theme.dart';



class SecondaryButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool loading;
  final String text;
  final double? weight;
  final double? height;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;

  const SecondaryButton({
    required this.onPressed,
    super.key,
    this.loading = false,
    required this.text,
    this.height,
    this.margin,
    this.padding,
    this.weight,
  });

  @override
  SafeArea build(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: margin,
        width: weight,
        height: height ?? 52,
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            padding: padding,
            elevation: 0,
            side: BorderSide(color: context.colors.stroke),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            foregroundColor: AppColors.vampireBlack,
            backgroundColor: context.colors.surface,
          ),
          child: loading
              ? CircularProgressIndicator(color: context.colors.onPrimary)
              : text.s(16).w(TypeWeight.semiBold),
        ),
      ),
    );
  }
}
