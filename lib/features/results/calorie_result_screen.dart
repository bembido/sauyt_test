import 'package:flutter/material.dart';
import 'save_results_screen.dart';

class CalorieResultScreen extends StatelessWidget {
  final Map<String, dynamic> userData;

  const CalorieResultScreen({super.key, required this.userData});

  int _calculateCalories() {
    // Basic calorie calculation based on user data
    final weight = (userData['weight'] ?? 80) as int;
    final height = (userData['height'] ?? 180) as int;
    final age = (userData['age'] ?? 25) as int;
    final gender = userData['gender'] ?? 'male';
    final activity = userData['activity'] ?? '1_2_times';

    // BMR calculation (Mifflin-St Jeor)
    double bmr;
    if (gender == 'male') {
      bmr = 10 * weight + 6.25 * height - 5 * age + 5;
    } else {
      bmr = 10 * weight + 6.25 * height - 5 * age - 161;
    }

    // Activity multiplier
    double multiplier;
    switch (activity) {
      case 'beginner':
        multiplier = 1.2;
        break;
      case '1_2_times':
        multiplier = 1.375;
        break;
      case '3_4_times':
        multiplier = 1.55;
        break;
      case 'everyday':
        multiplier = 1.725;
        break;
      default:
        multiplier = 1.375;
    }

    return (bmr * multiplier).round();
  }

  void _navigateToNext(BuildContext context) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            SaveResultsScreen(userData: userData),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.3, 0),
                end: Offset.zero,
              ).animate(CurvedAnimation(
                parent: animation,
                curve: Curves.easeOut,
              )),
              child: child,
            ),
          );
        },
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final calories = _calculateCalories();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with logo
              Row(
                children: [
                  const Spacer(),
                  Image.asset(
                    'assets/icons/logo.png',
                    height: 24,
                  ),
                ],
              ),
              const SizedBox(height: 40),

              // Title
              const Text(
                'Сенің күнделікті калория мөлшерің',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF4B85FF),
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 12),

              // Description
              Text(
                'Осы калория мөлшерін қабылдасаң, салмағыңды бір қалыпта ұстауға көмектеседі',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 40),

              // Calorie result card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey[200]!),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8F0FF),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.bar_chart,
                        color: Color(0xFF4B85FF),
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      '$calories ккал / тәулік',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1A1A2E),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Footer note
              Text(
                'Сенің деректерің мен таңдаған мақсатыңның негізінде есептелді',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[500],
                  height: 1.4,
                ),
              ),

              const Spacer(),

              // Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () => _navigateToNext(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4B85FF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Жалғастыру',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
