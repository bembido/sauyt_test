import 'package:flutter/material.dart';
import '../auth/registration_screen.dart';

class SaveResultsScreen extends StatelessWidget {
  final Map<String, dynamic> userData;

  const SaveResultsScreen({super.key, required this.userData});

  void _navigateToRegistration(BuildContext context) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            RegistrationScreen(userData: userData),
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

  void _skip(BuildContext context) {
    // Skip to home or main screen
    // Navigator.pushAndRemoveUntil(...)
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/bg_2.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Gradient overlay
          // Container(
          //   decoration: BoxDecoration(
          //     gradient: LinearGradient(
          //       begin: Alignment.topCenter,
          //       end: Alignment.bottomCenter,
          //       colors: [
          //         Colors.transparent,
          //         Colors.black.withAlpha(100),
          //       ],
          //     ),
          //   ),
          // ),
          // Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with logo

                  // Title
                  const Text(
                    'Нәтижелеріңді сақта',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF4B85FF),
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Subtitle
                  Text(
                    'Нәтижелеріңді сақтау үшін тіркелуге кеңес береміз',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white.withAlpha(200),
                      height: 1.4,
                    ),
                  ),
                  Spacer(),
                  const SizedBox(height: 32),

                  // Primary button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () => _navigateToRegistration(context),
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
                  const SizedBox(height: 16),

                  // Skip button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: TextButton(
                      onPressed: () => _skip(context),
                      child: const Text(
                        'Өткізу',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
