import 'package:flutter/material.dart';
import 'base_page.dart';

class DemographicsPage extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  final Map<String, dynamic> userData;

  const DemographicsPage({
    super.key,
    required this.onNext,
    required this.onBack,
    required this.userData,
  });

  @override
  State<DemographicsPage> createState() => _DemographicsPageState();
}

class _DemographicsPageState extends State<DemographicsPage> {
  late String _selectedGender;
  late int _selectedAge;
  late FixedExtentScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _selectedGender = widget.userData['gender'] ?? 'female';
    _selectedAge = widget.userData['age'] ?? 25;
    _scrollController = FixedExtentScrollController(initialItem: _selectedAge - 10);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BasePage(
      title: 'Жынысыңызды және жасыңызды белгілеңіз',
      buttonText: 'Жалғастыру',
      onNext: widget.onNext,
      onBack: widget.onBack,
      content: Column(
        children: [
          // Gender selection
          Row(
            children: [
              Expanded(
                child: _GenderButton(
                  icon: Icons.male,
                  label: 'Еркек',
                  isSelected: _selectedGender == 'male',
                  onTap: () {
                    setState(() {
                      _selectedGender = 'male';
                      widget.userData['gender'] = 'male';
                    });
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _GenderButton(
                  icon: Icons.female,
                  label: 'Әйел',
                  isSelected: _selectedGender == 'female',
                  onTap: () {
                    setState(() {
                      _selectedGender = 'female';
                      widget.userData['gender'] = 'female';
                    });
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),

          // Age picker
          Container(
            height: 180,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Stack(
              children: [
                // Selection highlight
                Center(
                  child: Container(
                    height: 50,
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F0FF),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFF4B85FF),
                        width: 2,
                      ),
                    ),
                  ),
                ),
                // Wheel
                ListWheelScrollView.useDelegate(
                  controller: _scrollController,
                  itemExtent: 50,
                  perspective: 0.005,
                  diameterRatio: 1.5,
                  physics: const FixedExtentScrollPhysics(),
                  onSelectedItemChanged: (index) {
                    setState(() {
                      _selectedAge = index + 10;
                      widget.userData['age'] = _selectedAge;
                    });
                  },
                  childDelegate: ListWheelChildBuilderDelegate(
                    childCount: 81,
                    builder: (context, index) {
                      final age = index + 10;
                      final isSelected = age == _selectedAge;
                      return Center(
                        child: Text(
                          '$age',
                          style: TextStyle(
                            fontSize: isSelected ? 28 : 20,
                            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                            color: isSelected
                                ? const Color(0xFF4B85FF)
                                : Colors.grey[400],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GenderButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _GenderButton({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE8F0FF) : Colors.grey[100],
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? const Color(0xFF4B85FF) : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 32,
              color: isSelected ? const Color(0xFF4B85FF) : Colors.grey[600],
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: isSelected ? const Color(0xFF4B85FF) : Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
