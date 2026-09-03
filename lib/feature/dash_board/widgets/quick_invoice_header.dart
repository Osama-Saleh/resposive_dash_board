import 'package:flutter/material.dart';
import 'package:responsive_dash_board/core/utils/app_text_style.dart';

class QuickInvoiceHeader extends StatelessWidget {
  const QuickInvoiceHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('Quick Invoice', style: AppTextStyles.styleSemiBold16(context)),
        Spacer(),
        Container(
          decoration: BoxDecoration(
            color: Color(0xffFAFAFA),
            shape: BoxShape.circle,
          ),
          padding: EdgeInsets.all(12),
          child: Icon(Icons.add, color: Color(0xff4EB7F2)),
        ),
      ],
    );
  }
}
