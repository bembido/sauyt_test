import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:sauyt_test/features/questionnaire/questionnaire_screen.dart';

class OnboardingScreen extends StatefulWidget {
  final int pageIndex;

  const OnboardingScreen({super.key, this.pageIndex = 0});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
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

  static const List<OnboardingPageData> _pages = [
    OnboardingPageData(
      background: 'assets/images/bg_2.png',
      text: 'Sauyt — жәй ғана сандар емес, әрекет пен нәтиже',
    ),
    OnboardingPageData(
      background: 'assets/images/bg_2.png',
      text:
          'Кеңестер сай болуы үшін, мақсатыңды білу маңызды.  Сонда кеңестер индивидуалды болады',
    ),
  ];

  void languageTapped() {
    setState(() {
      isLanguageSelectorOpen = true;
    });
  }

  void _nextPage() {
    if (widget.pageIndex < _pages.length - 1) {
      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              OnboardingScreen(pageIndex: widget.pageIndex + 1),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position:
                    Tween<Offset>(
                      begin: const Offset(0.3, 0),
                      end: Offset.zero,
                    ).animate(
                      CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeOut,
                      ),
                    ),
                child: child,
              ),
            );
          },
          transitionDuration: const Duration(milliseconds: 400),
        ),
      );
    } else {
      // Navigate to questionnaire
      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              const QuestionnaireScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 400),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final page = _pages[widget.pageIndex];

    return Scaffold(
      body: Stack(
        children: [
          // Main content with LiquidGlassView
          LiquidGlassView(
            backgroundWidget: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(page.background),
                  fit: BoxFit.cover,
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Spacer(flex: 2),
                      Text(
                        page.text,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                          height: 1.3,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const Spacer(flex: 3),
                    ],
                  ),
                ),
              ),
            ),
            children: [
              // Bottom button with liquid glass effect
              LiquidGlass(
                // width: MediaQuery.of(context).size.width - 48,
                height: 56,
                // magnification: 1.0,
                // distortion: 0.08,
                shape: RoundedRectangleShape(cornerRadius: 28),
                position: LiquidGlassOffsetPosition(
                  bottom: 30,
                  right: 100,
                  left: 120,
                ),
                child: GestureDetector(
                  onTap: _nextPage,
                  behavior: HitTestBehavior.opaque,
                  child: Center(
                    child: Image.asset(
                      'assets/images/sauyt_logo_white.png',
                      // height: ,
                    ),
                  ),
                ),
              ),
            ],
          ),

          Positioned(
            bottom: 135,
            right: 204,
            left: 204,
            child: IconButton(
              onPressed: () {
                _nextPage();
              },
              style: IconButton.styleFrom(
                backgroundColor: Colors.white.withAlpha(100),
              ),
              icon: Icon(
                Icons.arrow_forward_ios_sharp,
                color: Colors.white,
              ),
            ),
          ),

          // Language selector button
          Positioned(
            top: 72,
            right: 24,
            child: GestureDetector(
              onTap: languageTapped,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(153),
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

          // Language selector overlay
          if (isLanguageSelectorOpen)
            Stack(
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
                _languageSelector(),
              ],
            ),
        ],
      ),
    );
  }

  Positioned _languageSelector() {
    return Positioned(
      bottom: 20,
      right: 13,
      left: 13,
      child: Container(
        padding: const EdgeInsets.all(9),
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
                  onPressed: () {
                    setState(() {
                      isLanguageSelectorOpen = false;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(flags[index]),
                      const SizedBox(width: 20),
                      Text(
                        langNames[index],
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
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
}

class OnboardingPageData {
  final String background;
  final String text;

  const OnboardingPageData({
    required this.background,
    required this.text,
  });
}
