import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:responsive_dash_board/feature/dash_board/data_source/model/all_expenses_item_model.dart';

class AllExpensesItemHeader extends StatelessWidget {
  const AllExpensesItemHeader({
    super.key,
    required this.expensesItemModel,
    this.color,
    this.imageColor,
    this.backgroundImageColor,
  });
  final AllExpensesItemModel expensesItemModel;
  final Color? color, imageColor, backgroundImageColor;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: backgroundImageColor ?? Color(0xffFAFAFA),
            shape: BoxShape.circle,
          ),
          child: SvgPicture.asset(
            expensesItemModel.image,
            colorFilter: ColorFilter.mode(
              imageColor ?? Color(0xff4EB7F2),
              BlendMode.srcIn,
            ),
          ),
        ),
        Spacer(),
        Flexible(
          child: Transform.rotate(
            angle: 3.1,
            child: Icon(Icons.arrow_back_ios_new_rounded, color: color),
          ),
        ),
      ],
    );
  }
}
