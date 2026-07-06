import 'package:flutter/material.dart';
import 'package:responsive_dash_board/feature/dash_board/view/dash_board_view.dart';

void main() {
  runApp(const DashBoard());
}

class DashBoard extends StatelessWidget {
  const DashBoard({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: Color(0xffF7F9FA)),

      home: DashBoardView(),
    );
  }
}
