import 'package:flutter/material.dart';

class MoodSelector extends StatefulWidget {
  const MoodSelector({super.key});

  @override
  State<MoodSelector> createState() => _MoodSelectorState();
}

class _MoodSelectorState extends State<MoodSelector> {
  String? selectedMood;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text('How are you feeling today?'),
        const SizedBox(height: 8),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          children: [
            for (final mood in ['😊 Happy', '😐 Okay', '😴 Tired'])
              ChoiceChip(
                label: Text(mood),
                selected: selectedMood == mood,
                onSelected: (selected) {
                  setState(() {
                    selectedMood = selected ? mood : null;
                  });
                },
              ),
          ],
               ), // Wrap ends here
        const SizedBox(height: 12),

        if (selectedMood == null)
          Text(
            'Tap a mood to select it',
            style: Theme.of(context).textTheme.bodySmall,
          )
        else
          TextButton(
            onPressed: () {
              setState(() {
                selectedMood = null;
              });
            },
            child: const Text('Clear selection'),
          ),
      ],
    );
  }
}