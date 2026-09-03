import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:responsive_dash_board/core/utils/app_images.dart';
import 'package:responsive_dash_board/core/utils/app_text_style.dart';
import 'package:responsive_dash_board/feature/dash_board/data_source/model/user_info_model.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/user_info_list_tile.dart';

class LatestTransaction extends StatelessWidget {
  const LatestTransaction({super.key});
  static List<UserInfoModel> userInfoModelList = [
    UserInfoModel(
      image: AppImage.imagesAvatar1,
      title: 'Madrani Andi',
      subtitle: 'Madraniadi20@gmail',
    ),
    UserInfoModel(
      image: AppImage.imagesAvatar2,
      title: 'Josua Nunito',
      subtitle: 'Josh Nunito@gmail.com',
    ),
    UserInfoModel(
      image: AppImage.imagesAvatar3,
      title: 'John Doe',
      subtitle: 'JohnDoe@gmail.com',
    ),
    UserInfoModel(
      image: AppImage.imagesAvatar3,
      title: 'John Doe',
      subtitle: 'JohnDoe@gmail.com',
    ),
    UserInfoModel(
      image: AppImage.imagesAvatar3,
      title: 'John Doe',
      subtitle: 'JohnDoe@gmail.com',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Latest Transaction', style: AppTextStyles.styleSemiBold16(context)),
        SizedBox(height: 12),
        ScrollConfiguration(
          behavior: ScrollConfiguration.of(context).copyWith(
            dragDevices: {
              PointerDeviceKind.touch,
              PointerDeviceKind.mouse,
              PointerDeviceKind.trackpad,
            },
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: IntrinsicHeight(
              child: Row(
                children: userInfoModelList
                    .map(
                      (e) => IntrinsicWidth(
                        child: UserInfoListTile(
                          image: e.image,
                          title: e.title,
                          subtitle: e.subtitle,
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
