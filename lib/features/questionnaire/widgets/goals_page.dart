import 'package:flutter/material.dart';
import 'base_page.dart';
import 'option_tile.dart';

class GoalsPage extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  final Map<String, dynamic> userData;

  const GoalsPage({
    super.key,
    required this.onNext,
    required this.onBack,
    required this.userData,
  });

  @override
  State<GoalsPage> createState() => _GoalsPageState();
}

class _GoalsPageState extends State<GoalsPage> {
  final List<Map<String, String>> _options = [
    {'id': 'energy', 'icon': '💪', 'text': 'Қуат'},
    {'id': 'body', 'icon': '✨', 'text': 'Дене бітімі'},
    {'id': 'sleep', 'icon': '😴', 'text': 'Ұйқы'},
    {'id': 'recovery', 'icon': '🔄', 'text': 'Қалпына келу'},
    {'id': 'weight_loss', 'icon': '⚖️', 'text': 'Салмақ тастау'},
  ];

  late List<String> _selectedGoals;

  @override
  void initState() {
    super.initState();
    _selectedGoals = List<String>.from(widget.userData['goals'] ?? []);
  }

  void _handleNext() {
    if (_selectedGoals.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Кем дегенде біреуін таңдаңыз'),
          backgroundColor: Colors.red[400],
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
      return;
    }
    widget.onNext();
  }

  void _toggleGoal(String id) {
    setState(() {
      if (_selectedGoals.contains(id)) {
        _selectedGoals.remove(id);
      } else {
        _selectedGoals.add(id);
      }
      widget.userData['goals'] = _selectedGoals;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BasePage(
      title: 'Қазір сен үшін не маңызды?',
      subtitle: 'Сұрақтарға жауап беру — нәтижеге тікелей ықпал ету үшін қажет',
      buttonText: 'Жалғастыру',
      onNext: _handleNext,
      onBack: widget.onBack,
      content: Column(
        children: _options.map((option) {
          return OptionTile(
            icon: option['icon']!,
            text: option['text']!,
            isSelected: _selectedGoals.contains(option['id']),
            onTap: () => _toggleGoal(option['id']!),
          );
        }).toList(),
      ),
    );
  }
}
