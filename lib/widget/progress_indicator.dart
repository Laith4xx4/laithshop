import 'package:flutter/material.dart';

enum ProgressIndicatorType { linear, circular }

class CustomProgressIndicator extends StatelessWidget {
  final ProgressIndicatorType type;
  final Color? color;
  final double? value;
  final double? strokeWidth;
  final String? loadingText;

  const CustomProgressIndicator({
    super.key,
    required this.type,
    this.color,
    this.value, // For linear progress, 0.0 to 1.0
    this.strokeWidth,
    this.loadingText,
  });

  @override
  Widget build(BuildContext context) {
    Widget indicator;
    switch (type) {
      case ProgressIndicatorType.linear:
        indicator = LinearProgressIndicator(
          value: value,
          color: color ?? Theme.of(context).primaryColor,
          backgroundColor: (color ?? Theme.of(context).primaryColor)
              .withOpacity(0.3),
        );
        break;
      case ProgressIndicatorType.circular:
        indicator = CircularProgressIndicator(
          value: value,
          color: color ?? Theme.of(context).primaryColor,
          strokeWidth: strokeWidth ?? 4.0,
          backgroundColor: (color ?? Theme.of(context).primaryColor)
              .withOpacity(0.3),
        );
        break;
    }

    if (loadingText != null) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [indicator, const SizedBox(height: 10), Text(loadingText!)],
      );
    } else {
      return indicator;
    }
  }
}
