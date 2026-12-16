import 'package:flutter/material.dart';

class MoodItem {
  const MoodItem({required this.emotion, required this.color});

  final String emotion;
  final Color color;
}

class MoodSelector extends StatefulWidget {
  const MoodSelector({super.key});

  @override
  State<MoodSelector> createState() => _MoodSelectorState();
}

class _MoodSelectorState extends State<MoodSelector> {
  static const moods = [
    MoodItem(emotion: '😊 Happy', color: Colors.green),
    MoodItem(emotion: '😐 Okay', color: Colors.blue),
    MoodItem(emotion: '😴 Tired', color: Colors.deepPurpleAccent),
  ];

  MoodItem? selectedMood;

  @override
  Widget build(BuildContext context) {
    final defaultBorder = Theme.of(context).colorScheme.outline;

    return Column(
      children: [
        const Text('How are you feeling today?'),
        const SizedBox(height: 8),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final mood in moods)
              ChoiceChip(
                label: Text(mood.emotion),
                selected: selectedMood == mood,
                side: BorderSide(
                  color: selectedMood == mood ? mood.color : defaultBorder,
                  width: selectedMood == mood ? 2 : 1,
                ),
                onSelected: (selected) {
                  setState(() {
                    selectedMood = selected ? mood : null;
                  });
                },
              ),
          ],
        ),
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