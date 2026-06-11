import 'package:flutter/material.dart';
import 'package:flutter_bart/flutter_bart.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Bar Chart')),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Bart(
            showTooltip: true,
            highlightMax: true,
            highlightMin: true,
            data: [
              Model(
                label: 'A',
                value: 3000,
                color: Colors.red,
                tooltip: 'Value: 3000',
                formattedValue: '3K',
              ),
              Model(
                label: 'B',
                value: 4000,
                color: Colors.green,
                tooltip: 'Value: 4000',
                formattedValue: '4K',
              ),
              Model(
                label: 'C',
                value: 5000,
                color: Colors.blue,
                tooltip: 'Value: 5000',
                formattedValue: '5K',
              ),
              Model(
                label: 'D',
                value: 6000,
                color: Colors.orange,
                tooltip: 'Value: 6000',
                formattedValue: '6K',
              ),
              Model(
                label: 'E',
                value: 7000,
                color: Colors.purple,
                tooltip: 'Value: 7000',
                formattedValue: '7K',
                gradient: const LinearGradient(
                  colors: [Colors.purple, Colors.pink],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
