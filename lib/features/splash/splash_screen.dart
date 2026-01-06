// import 'dart:ui';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:sauyt_test/features/entry/entry_screen.dart';
// import '../home/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  String _currentLogo = 'assets/images/sauyt_logo_blue.png';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.4,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _startSplashSequence();
  }

  void _startSplashSequence() async {
    // Show Blue Logo for 2 seconds
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() {
        _currentLogo = 'assets/images/sauyt_logo_white.png';
      });
    }

    // Show White Logo for 2 seconds
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const EntryScreen()),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LiquidGlassView(
        backgroundWidget: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              stops: [
                0.0,
                0.15,
                0.30,
                0.45,
                0.60,
                1.0,
              ],
              colors: [
                Color(0xFF2A6EFC),
                Color(0xFF3C6DE6),
                Color(0xFF26B2E9),
                Color(0xFF15E7EC),
                Color(0xFF8C89FF),
                Color(0xFFE6CAFF),
              ],
            ),
          ),
        ),
        children: [
          LiquidGlass(
            magnification: 1.0,
            position: LiquidGlassAlignPosition(
              alignment: Alignment.center,
            ),
            child: AnimatedBuilder(
              animation: _scaleAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _scaleAnimation.value,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 16,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 35,
                      vertical: 30,
                    ),
                    child: Image.asset(_currentLogo, height: 64),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
