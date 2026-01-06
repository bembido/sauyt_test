import 'package:flutter/material.dart';
import 'base_page.dart';

class PermissionsPage extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  final Map<String, dynamic> userData;

  const PermissionsPage({
    super.key,
    required this.onNext,
    required this.onBack,
    required this.userData,
  });

  @override
  State<PermissionsPage> createState() => _PermissionsPageState();
}

class _PermissionsPageState extends State<PermissionsPage> {
  late bool _gpsEnabled;
  late bool _notificationsEnabled;
  late bool _healthEnabled;

  @override
  void initState() {
    super.initState();
    _gpsEnabled = widget.userData['gps_enabled'] ?? false;
    _notificationsEnabled = widget.userData['notifications_enabled'] ?? false;
    _healthEnabled = widget.userData['health_enabled'] ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return BasePage(
      title: 'Мәліметтерге рұқсат беремін',
      subtitle: 'Нәтижелерді жақсарту және кеңестерді нақтылау үшін',
      buttonText: 'Жалғастыру',
      onNext: widget.onNext,
      onBack: widget.onBack,
      content: Column(
        children: [
          _PermissionTile(
            icon: Icons.location_on_outlined,
            title: 'GPS (қадамдар)',
            description: 'Қадамдар мен белсенділікті есептеу',
            isEnabled: _gpsEnabled,
            onChanged: (value) {
              setState(() {
                _gpsEnabled = value;
                widget.userData['gps_enabled'] = value;
              });
            },
          ),
          const SizedBox(height: 16),
          _PermissionTile(
            icon: Icons.notifications_outlined,
            title: 'Хабарламалар',
            description: 'Жаттығуларды еске салу',
            isEnabled: _notificationsEnabled,
            onChanged: (value) {
              setState(() {
                _notificationsEnabled = value;
                widget.userData['notifications_enabled'] = value;
              });
            },
          ),
          const SizedBox(height: 16),
          _PermissionTile(
            icon: Icons.favorite_outline,
            title: 'Денсаулық',
            description: 'Сіз жайлы ақпарат',
            isEnabled: _healthEnabled,
            onChanged: (value) {
              setState(() {
                _healthEnabled = value;
                widget.userData['health_enabled'] = value;
              });
            },
          ),
        ],
      ),
    );
  }
}

class _PermissionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final bool isEnabled;
  final ValueChanged<bool> onChanged;

  const _PermissionTile({
    required this.icon,
    required this.title,
    required this.description,
    required this.isEnabled,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: isEnabled ? const Color(0xFFE8F0FF) : Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: isEnabled ? const Color(0xFF4B85FF) : Colors.grey[500],
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: isEnabled,
            onChanged: onChanged,
            activeColor: const Color(0xFF4B85FF),
            activeTrackColor: const Color(0xFFE8F0FF),
          ),
        ],
      ),
    );
  }
}
