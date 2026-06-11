import 'package:flutter/material.dart';

class Model {
  final String label;

  final double value;

  final Color? color;

  final String? tooltip;

  final String? formattedValue;

  final Gradient? gradient;

  const Model({
    required this.label,
    required this.value,
    this.color,
    this.tooltip,
    this.formattedValue,
    this.gradient,
  });
}
