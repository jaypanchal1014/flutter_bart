import 'package:flutter/material.dart';
import 'package:flutter_bart/src/model/model.dart';
import 'package:flutter_bart/src/widget/animated_bar.dart';

class FlutterBarChart extends StatelessWidget {
  final List<Model> data;

  final double chartHeight;

  const FlutterBarChart({
    super.key,
    required this.data,
    this.chartHeight = 250,
  });

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return const Center(child: Text('No Data'));
    }

    final maxValue = data.map((e) => e.value).reduce((a, b) => a > b ? a : b);

    return SizedBox(
      height: chartHeight,

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,

        mainAxisAlignment: MainAxisAlignment.spaceEvenly,

        children: data.map((item) {
          final barHeight = (item.value / maxValue) * (chartHeight - 50);

          return Column(
            mainAxisAlignment: MainAxisAlignment.end,

            children: [
              Text(item.value.toString(), style: const TextStyle(fontSize: 12)),

              const SizedBox(height: 8),

              AnimatedBar(height: barHeight, color: item.color ?? Colors.blue),

              const SizedBox(height: 8),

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
