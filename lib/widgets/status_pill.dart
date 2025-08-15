import 'package:flutter/material.dart';

class StatusPill extends StatelessWidget {
  final String text;
  final Color color;
  final Color textColor;

  const StatusPill({super.key, required this.text, required this.color, required this.textColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(color: textColor, fontWeight: FontWeight.bold, letterSpacing: 0.5),
      ),
    );
  }
}
