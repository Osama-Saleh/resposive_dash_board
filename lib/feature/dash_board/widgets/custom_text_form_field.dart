import 'package:flutter/material.dart';
import 'package:responsive_dash_board/core/utils/app_text_style.dart';

class CustomTextFormFiled extends StatelessWidget {
  final String hintText;
  const CustomTextFormFiled({
    required this.hintText,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: AppTextStyles.styleRegular16(context).copyWith(
          color: Color(0xffAAAAAA),
        ),
        fillColor: Color(0xffFAFAFA),
        filled: true,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Color(0xffFAFAFA)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Color(0xffFAFAFA)),
        ),
        // border: OutlineInputBorder(),
      ),
    );
  }
}
