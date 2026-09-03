import 'package:flutter/material.dart';
import 'package:responsive_dash_board/core/const/adaptive_layout_widget.dart';
import 'package:responsive_dash_board/core/utils/size_config.dart';
import 'package:responsive_dash_board/feature/dash_board/view/desk_top_view.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/dash_board_tablet.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/mobile_lay_out_view.dart';

class DashBoardView extends StatelessWidget {
  const DashBoardView({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    return AdaptiveLayoutWidget(
      desktopLayout: (context) {
        return DeskTopView();
      },
      mobileLayout: (context) {
        return MobileLayOutView();
      },
      tabletLayout: (context) {
        return DashBoardTablet();
      },
    );
  }
}
