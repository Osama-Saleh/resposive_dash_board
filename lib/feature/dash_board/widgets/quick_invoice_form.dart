import 'package:flutter/material.dart';
import 'package:responsive_dash_board/core/utils/app_text_style.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/currency_selector.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/title_with_custom_text_field.dart';

class QuickInvoiceForm extends StatelessWidget {
  const QuickInvoiceForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: TitleWithCustomTextField(
                title: 'Customer name',
                hintText: 'Type customer name',
              ),
            ),
            SizedBox(width: 20),
            Expanded(
              child: TitleWithCustomTextField(
                title: 'Customer Email',
                hintText: 'Type customer email',
              ),
            ),
          ],
        ),
        SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: TitleWithCustomTextField(
                title: 'Item name',
                hintText: 'Type customer name',
              ),
            ),
            SizedBox(width: 20),
            Expanded(
              child: Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Item mount', style: AppTextStyles.styleMedium16(context)),

                  CurrencySelector(),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
