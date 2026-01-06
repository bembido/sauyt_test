import 'package:flutter/material.dart';
import 'base_page.dart';
import 'option_tile.dart';

class MorningFeelingPage extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  final Map<String, dynamic> userData;

  const MorningFeelingPage({
    super.key,
    required this.onNext,
    required this.onBack,
    required this.userData,
  });

  @override
  State<MorningFeelingPage> createState() => _MorningFeelingPageState();
}

class _MorningFeelingPageState extends State<MorningFeelingPage> {
  final List<Map<String, String>> _options = [
    {'id': 'great', 'text': 'Керемет'},
    {'id': 'average', 'text': 'Орташа'},
    {'id': 'tired', 'text': 'Шаршаңқы'},
  ];

  late String _selectedFeeling;

  @override
  void initState() {
    super.initState();
    _selectedFeeling = widget.userData['morning_feeling'] ?? 'average';
  }

  void _selectFeeling(String id) {
    setState(() {
      _selectedFeeling = id;
      widget.userData['morning_feeling'] = id;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BasePage(
      title: 'Ұйқыдан тұрғанда өзіңді қалай сезінесің?',
      buttonText: 'Жалғастыру',
      onNext: widget.onNext,
      onBack: widget.onBack,
      content: Column(
        children: _options.map((option) {
          return SimpleOptionTile(
            text: option['text']!,
            isSelected: _selectedFeeling == option['id'],
            onTap: () => _selectFeeling(option['id']!),
          );
        }).toList(),
      ),
    );
  }
}
