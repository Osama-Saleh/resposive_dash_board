import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:responsive_dash_board/feature/dash_board/data_source/model/income_model.dart';

class IncomeChart extends StatefulWidget {
  const IncomeChart({super.key, required this.incomeModel});

  final List<IncomeModel> incomeModel;

  @override
  State<IncomeChart> createState() => _IncomeChartState();
}

int currentSection = -1;

class _IncomeChartState extends State<IncomeChart> {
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
            color: model.color,
            radius: currentSection == index ? 60 : 50,
            showTitle: false,
          );
        }).toList(),
      ),
    );
  }
}
