import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:responsive_dash_board/feature/dash_board/data_source/model/income_model.dart';

class IncomeChartDetails extends StatefulWidget {
  const IncomeChartDetails({super.key, required this.incomeModel});

  final List<IncomeModel> incomeModel;

  @override
  State<IncomeChartDetails> createState() => _IncomeChartDetailsState();
}

int currentSection = -1;

class _IncomeChartDetailsState extends State<IncomeChartDetails> {
  @override
  Widget build(BuildContext context) {
    return PieChart(
      PieChartData(
        sectionsSpace: 0,
        pieTouchData: PieTouchData(
          enabled: true,
          touchCallback: (p0, p1) {
            currentSection = p1?.touchedSection?.touchedSectionIndex ?? -1;
            setState(() {});
          },
        ),
        sections: widget.incomeModel.asMap().entries.map((e) {
          int index = e.key;
          var model = e.value;
          return PieChartSectionData(
            value: model.presetadge,
            titleStyle: TextStyle(
              color: currentSection == index
                  ? null
                  : const Color.fromARGB(255, 254, 254, 254),
            ),
            title: currentSection == index
                ? model.title
                : model.presetadge.toString(),
            titlePositionPercentageOffset: currentSection == index
                ? index == 0
                      ? 1.3
                      : index == 1
                      ? 1.84
                      : index == 2
                      ? 1.3
                      : index == 3
                      ? 1.5
                      : null
                : null,

            color: model.color,
            radius: currentSection == index ? 60 : 50,
          );
        }).toList(),
      ),
    );
  }
}
