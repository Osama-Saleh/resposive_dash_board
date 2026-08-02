import 'dart:ui';

import 'package:expandable_page_view/expandable_page_view.dart';
import 'package:flutter/material.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/my_card_view.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class MyCardsPages extends StatelessWidget {
  MyCardsPages({super.key});
  late PageController pageController = PageController();
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ScrollConfiguration(
          behavior: ScrollConfiguration.of(context).copyWith(
            dragDevices: {
              PointerDeviceKind.touch,
              PointerDeviceKind.mouse,
              PointerDeviceKind.trackpad,
            },
          ),
          child: ExpandablePageView.builder(
            scrollDirection: Axis.horizontal,
            controller: pageController,
            itemCount: 3,
            itemBuilder: (context, index) {
              return MyCardView();
            },
          ),
        ),
        SizedBox(height: 10),
        Align(
          alignment: AlignmentGeometry.bottomLeft,
          child: SmoothPageIndicator(
            controller: pageController,
            count: 3,
            effect: ExpandingDotsEffect(),
          ),
        ),
      ],
    );
  }
}
