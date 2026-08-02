import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:responsive_dash_board/core/utils/app_images.dart';
import 'package:responsive_dash_board/core/utils/app_text_style.dart';

class MyCardView extends StatelessWidget {
  const MyCardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(right: 10),

          child: AspectRatio(
            aspectRatio: 100 / 50,
            child: Container(
              decoration: BoxDecoration(
                color: Color(0xff4eb7f2),
                image: DecorationImage(
                  fit: BoxFit.fill,
                  image: AssetImage(AppImage.imagesImagesBackgroundCard),
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  ListTile(
                    title: Text(
                      'Name card',
                      style: AppTextStyles.styleRegular16.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    subtitle: Text(
                      'Syah Bandi',
                      style: AppTextStyles.styleMedium20,
                    ),
                    trailing: SvgPicture.asset(AppImage.imagesGalary),
                  ),
                  Expanded(child: SizedBox()),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Align(
                      alignment: AlignmentGeometry.bottomEnd,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '0918 8124 0042 8129',
                            style: AppTextStyles.styleSemiBold24.copyWith(
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            '12/20 - 124',
                            style: AppTextStyles.styleRegular16.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
