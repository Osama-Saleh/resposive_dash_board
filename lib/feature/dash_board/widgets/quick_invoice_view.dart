import 'package:flutter/material.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/%C2%A0latest_transaction.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/custom_button.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/quick_invoice_form.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/quick_invoice_header.dart';

class QuickInvoiceView extends StatelessWidget {
  QuickInvoiceView({super.key});
  final valueListenable = ValueNotifier<String?>(null);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      padding: EdgeInsets.all(12),
      child: Column(
        children: [
          QuickInvoiceHeader(),
          SizedBox(height: 14),
          LatestTransaction(),
          Divider(
            indent: 20,
            endIndent: 20,
            color: Color(0xffF1F1F1),
            height: 35,
          ),
          QuickInvoiceForm(),
          SizedBox(height: 14),
          Row(
            spacing: 20,
            children: [
              Expanded(
                child: CustomButton(
                  type: ButtonType.text,
                  onPressed: () {},
                  text: 'Add more details',
                ),
              ),
              Expanded(
                child: CustomButton(onPressed: () {}, text: 'Send Money'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
