import 'package:flutter/material.dart';

class InfluenceChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const InfluenceChip({
    super.key,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      avatar: Icon(icon, size: 18),
      label: Text(label),
      selected: false,
      onSelected: (_) {},
    );
  }
}