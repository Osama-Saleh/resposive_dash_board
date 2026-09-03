import 'package:flutter/material.dart';
import 'package:responsive_dash_board/core/utils/app_text_style.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/custom_text_form_field.dart';

class TitleWithCustomTextField extends StatelessWidget {
  final String title, hintText;
  const TitleWithCustomTextField({
    super.key,
    required this.title,
    required this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.styleMedium16(context)),
        CustomTextFormFiled(hintText: hintText),
      ],
    );
  }
}
