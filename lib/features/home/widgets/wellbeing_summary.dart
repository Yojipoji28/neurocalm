import 'package:flutter/material.dart';

class WellbeingSummary extends StatelessWidget {
  const WellbeingSummary({super.key});

  Widget item(
      BuildContext context,
      String emoji,
      String value,
      String title,
      Color color,
      ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: color.withOpacity(.10),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          children: [
            Text(
              emoji,
              style: const TextStyle(fontSize: 28),
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(title),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        item(context, "😊", "8.7", "Promedio", Colors.green),
        const SizedBox(width: 12),
        item(context, "🏆", "92", "Retos", Colors.deepPurple),
        const SizedBox(width: 12),
        item(context, "🌿", "38", "Sesiones", Colors.teal),
      ],
    );
  }
}