import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:sauyt_test/features/onboarding/onboarding_screen.dart';

class EntryScreen extends StatefulWidget {
  const EntryScreen({super.key});

  @override
  State<EntryScreen> createState() => _EntryScreenState();
}

class _EntryScreenState extends State<EntryScreen> {
  bool isLanguageSelectorOpen = false;
  List<String> flags = [
    'assets/icons/eng_flag.png',
    'assets/icons/russ_flag.png',
    'assets/icons/kaz_flag.png',
  ];
  List<String> langNames = [
    'English',
    'Russian',
    'Kazakh',
  ];

  void languageTapped() async {
    setState(() {
      isLanguageSelectorOpen = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/bg_1.png'),
                fit: BoxFit.cover, // Исправлено
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: SafeArea(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center, // Исправлено
                  // crossAxisAlignment: CrossAxisAlignment.stretch, // если нужно растянуть
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 10,
                      ),
                      child: const Text(
                        'Қош келдіңіз!',
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.w600, // Исправлено
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'SAUYT — өз ағзаңды жақсырақ түсінуге және күн сайын  дұрыс шешім қабылдауға көмектесетін қосымша',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w400, // Исправлено
                      ),
                      textAlign: TextAlign.center, // Исправлено
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Language selector button (hide when selector open)
          Positioned(
            top: 72,
            right: 24,
            child: GestureDetector(
              onTap: languageTapped,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  child: Image.asset(
                    'assets/icons/russ_flag.png',
                  ),
                ),
              ),
            ),
          ),
          isLanguageSelectorOpen
              ? Stack(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isLanguageSelectorOpen = false;
                        });
                      },
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 0, sigmaY: 0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withAlpha(100),
                          ),
                        ),
                      ),
                    ),
                    languageSelector(),
                  ],
                )
              : startButton(),
        ],
      ),
    );
  }

  Positioned languageSelector() {
    return Positioned(
      bottom: 20,
      right: 13,
      left: 13,
      child: Container(
        padding: EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(127),
          borderRadius: BorderRadius.circular(40),
        ),
        child: Column(
          children: [
            ...List.generate(
              flags.length,
              (index) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 20),
                  ),
                  child: Row(
                    mainAxisAlignment: .center,
                    children: [
                      Image.asset(flags[index]),
                      SizedBox(width: 20),
                      Text(
                        langNames[index],
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: .w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Positioned startButton() {
    return Positioned(
      bottom: 20,
      right: 24,
      left: 24,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const OnboardingScreen()),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF4B85FF),
          padding: const EdgeInsets.symmetric(vertical: 12),
        ),
        child: const Text(
          'Бастау',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
