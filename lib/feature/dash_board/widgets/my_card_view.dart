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
              child: LayoutBuilder(
                builder: (context, constraints) {
                  double scale = constraints.maxWidth / 420.0;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                          left: 31 * scale,
                          right: 42 * scale,
                          top: 16 * scale,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Name card',
                                  style: AppTextStyles.styleRegular16(context).copyWith(
                                    color: Colors.white,
                                    fontSize: 16 * scale,
                                  ),
                                ),
                                Text(
                                  'Syah Bandi',
                                  style: AppTextStyles.styleMedium20(context).copyWith(
                                    fontSize: 20 * scale,
                                  ),
                                ),
                              ],
                            ),
                            SvgPicture.asset(
                              AppImage.imagesGalary,
                              height: 24 * scale,
                            ),
                          ],
                        ),
                      ),
                      const Expanded(child: SizedBox()),
                      Padding(
                        padding: EdgeInsets.only(
                          right: 24 * scale,
                          bottom: 24 * scale,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '0918 8124 0042 8129',
                              style: AppTextStyles.styleSemiBold24(context).copyWith(
                                color: Colors.white,
                                fontSize: 24 * scale,
                              ),
                            ),
                            Text(
                              '12/20 - 124',
                              style: AppTextStyles.styleRegular16(context).copyWith(
                                color: Colors.white,
                                fontSize: 16 * scale,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}
