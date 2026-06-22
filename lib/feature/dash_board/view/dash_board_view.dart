import 'package:flutter/material.dart';
import 'package:responsive_dash_board/core/const/adaptive_layout_widget.dart';
import 'package:responsive_dash_board/feature/dash_board/view/desk_top_view.dart';

class DashBoardView extends StatelessWidget {
  const DashBoardView({super.key});

  @override
  Widget build(BuildContext context) {
    return AdaptiveLayoutWidget(
      desktopLayout: (context) {
        return DeskTopView();
      },
      mobileLayout: (context) {
        return Text('mobileLayout');
      },
      tabletLayout: (context) {
        return Text('tabletLayout');
      },
    );
  }
}
