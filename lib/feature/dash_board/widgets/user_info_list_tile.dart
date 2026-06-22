import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_dash_board/core/utils/app_text_style.dart';

class UserInfoListTile extends StatelessWidget {
  String image, title, subtitle;
  UserInfoListTile({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color:const Color(0xffFAFAFA),
      child: ListTile(
        leading: SvgPicture.asset(image),
        title: Text(title, style: AppTextStyles.styleSemiBold16),
        subtitle: Text(title, style: AppTextStyles.styleRegular12),
      ),
    );
  }
}
