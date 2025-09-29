import 'package:flutter/cupertino.dart';
import 'package:supabase_test_app/core/extensions/font_extension.dart';
import 'package:supabase_test_app/core/extensions/text_extension.dart';
import 'package:supabase_test_app/core/theme/app_theme.dart';

class TitleInput extends StatelessWidget {
  final Widget inputWidget;
  final String title;

  const TitleInput({super.key, required this.inputWidget, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 6,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        '$title *'.s(20).w(TypeWeight.bold).c(context.colors.onPrimary),
        inputWidget,
      ],
    );
  }
}
