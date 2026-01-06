import 'package:flutter/material.dart';
import 'base_page.dart';
import 'option_tile.dart';

class ActivityPage extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  final Map<String, dynamic> userData;

  const ActivityPage({
    super.key,
    required this.onNext,
    required this.onBack,
    required this.userData,
  });

  @override
  State<ActivityPage> createState() => _ActivityPageState();
}

class _ActivityPageState extends State<ActivityPage> {
  final List<Map<String, String>> _options = [
    {'id': 'beginner', 'icon': '🌱', 'text': 'Енді бастап жатырмын'},
    {'id': '1_2_times', 'icon': '📅', 'text': 'Аптасына 1-2 рет'},
    {'id': '3_4_times', 'icon': '🏃', 'text': 'Аптасына 3-4 рет'},
    {'id': 'everyday', 'icon': '🔥', 'text': 'Күн сайын'},
  ];

  late String _selectedActivity;

  @override
  void initState() {
    super.initState();
    _selectedActivity = widget.userData['activity'] ?? '1_2_times';
  }

  void _selectActivity(String id) {
    setState(() {
      _selectedActivity = id;
      widget.userData['activity'] = id;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BasePage(
      title: 'Жаттығумен қаншалықты жиі айналысасың?',
      buttonText: 'Жалғастыру',
      onNext: widget.onNext,
      onBack: widget.onBack,
      content: Column(
        children: _options.map((option) {
          return OptionTile(
            icon: option['icon']!,
            text: option['text']!,
            isSelected: _selectedActivity == option['id'],
            onTap: () => _selectActivity(option['id']!),
          );
        }).toList(),
      ),
    );
  }
}
