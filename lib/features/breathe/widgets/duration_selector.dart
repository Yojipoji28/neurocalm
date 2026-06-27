import 'package:flutter/material.dart';

class DurationSelector extends StatelessWidget {
  const DurationSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final options = ['2 min', '5 min', '10 min'];

    return Row(
      children: options.map((option) {
        final selected = option == '2 min';

        return Expanded(
          child: Container(
            margin: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(option),
              selected: selected,
              onSelected: (_) {},
            ),
          ),
        );
      }).toList(),
    );
  }
}