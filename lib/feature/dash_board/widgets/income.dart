import 'package:flutter/material.dart';
import 'package:responsive_dash_board/core/utils/app_text_style.dart';
import 'package:responsive_dash_board/feature/dash_board/data_source/model/income_model.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/chart_income.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/chart_income_details.dart'
    show IncomeChartDetails;

class Income extends StatelessWidget {
  Income({super.key});
  final List<IncomeModel> incomeModel = [
    IncomeModel(
      title: 'Design service',
      presetadge: 40,
      color: Color(0xff208CC8),
    ),
    IncomeModel(
      title: 'Design product',
      presetadge: 25,
      color: Color(0xff4EB7F2),
    ),
    IncomeModel(
      title: 'Design service',
      presetadge: 20,
      color: Color(0xff064061),
    ),
    IncomeModel(
      title: 'Design service',
      presetadge: 22,
      color: Color(0xffE2DECD),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Income', style: AppTextStyles.styleSemiBold20(context)),
            Card(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Text('Monthly', style: AppTextStyles.styleMedium16(context)),
                    Icon(Icons.keyboard_arrow_down_sharp),
                  ],
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        (width > 1200 && width < 1459)
            ? Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: IncomeChartDetails(incomeModel: incomeModel),
                  ),
                ),
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: IncomeChart(incomeModel: incomeModel),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Column(
                      children: incomeModel
                          .map(
                            (e) => ListTile(
                              leading: Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: e.color,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              title: Text(e.title),
                              trailing: Text("${e.presetadge}%"),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ],
              ),
      ],
    );
  }
}
