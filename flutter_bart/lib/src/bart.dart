import 'package:flutter/material.dart';
import 'package:flutter_bart/src/model/model.dart';
import 'package:flutter_bart/src/widget/animated_bar.dart';

class Bart extends StatelessWidget {
  final List<Model> data;

  final double chartHeight;

  final bool showTooltip;

  final bool highlightMax;

  final bool highlightMin;

  final double barWidth;

  final Gradient? gradient;

  const Bart({
    super.key,
    required this.data,
    this.chartHeight = 250,
    this.showTooltip = true,
    this.highlightMax = true,
    this.highlightMin = true,
    this.barWidth = 30,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return const Center(child: Text('No Data'));
    }

    final maxValue = data.map((e) => e.value).reduce((a, b) => a > b ? a : b);

    final minValue = data.map((e) => e.value).reduce((a, b) => a < b ? a : b);

    return SizedBox(
      height: chartHeight,

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,

        mainAxisAlignment: MainAxisAlignment.spaceEvenly,

        children: data.map((item) {
          final barHeight = (item.value / maxValue) * (chartHeight - 60);

          Color barColor = item.color ?? Colors.blue;

          if (highlightMax && item.value == maxValue) {
            barColor = Colors.green;
          }

          if (highlightMin && item.value == minValue) {
            barColor = Colors.red;
          }

          Widget bar = AnimatedBar(
            height: barHeight,
            width: barWidth,
            color: barColor,
            gradient: item.gradient,
          );

          if (showTooltip) {
            bar = Tooltip(
              message: item.tooltip ?? item.value.toString(),
              child: bar,
            );
          }

          return Column(
            mainAxisAlignment: MainAxisAlignment.end,

            children: [
              Text(
                item.formattedValue ?? item.value.toString(),

                style: const TextStyle(fontSize: 14),
              ),

              const SizedBox(height: 10),

              bar,

              const SizedBox(height: 10),

              Text(
                item.label,

                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
