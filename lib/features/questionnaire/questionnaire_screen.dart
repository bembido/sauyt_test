import 'package:flutter/material.dart';
import 'package:sauyt_test/features/results/loading_screen.dart';
import 'widgets/goals_page.dart';
import 'widgets/activity_page.dart';
import 'widgets/morning_feeling_page.dart';
import 'widgets/demographics_page.dart';
import 'widgets/body_params_page.dart';
import 'widgets/target_weight_page.dart';
import 'widgets/permissions_page.dart';

class QuestionnaireScreen extends StatefulWidget {
  final int initialPage;

  const QuestionnaireScreen({super.key, this.initialPage = 0});

  @override
  State<QuestionnaireScreen> createState() => _QuestionnaireScreenState();
}

class _QuestionnaireScreenState extends State<QuestionnaireScreen> {
  late int _currentPage;

  // Store user selections
  final Map<String, dynamic> _userData = {
    'goals': <String>[],
    'activity': '',
    'morning_feeling': '',
    'gender': '',
    'age': 25,
    'height': 180,
    'weight': 80,
    'target_weight': 80,
    'gps_enabled': true,
    'notifications_enabled': false,
    'health_enabled': true,
  };

  @override
  void initState() {
    super.initState();
    _currentPage = widget.initialPage;
  }

  void _nextPage() {
    if (_currentPage < 6) {
      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              QuestionnaireScreen(initialPage: _currentPage + 1),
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
    } else {
      // Navigate to loading screen
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              LoadingScreen(userData: _userData),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 500),
        ),
      );
    }
  }

  void _goBack() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: _buildCurrentPage(),
      ),
    );
  }

  Widget _buildCurrentPage() {
    switch (_currentPage) {
      case 0:
        return GoalsPage(
          onNext: _nextPage,
          onBack: _goBack,
          userData: _userData,
        );
      case 1:
        return ActivityPage(
          onNext: _nextPage,
          onBack: _goBack,
          userData: _userData,
        );
      case 2:
        return MorningFeelingPage(
          onNext: _nextPage,
          onBack: _goBack,
          userData: _userData,
        );
      case 3:
        return DemographicsPage(
          onNext: _nextPage,
          onBack: _goBack,
          userData: _userData,
        );
      case 4:
        return BodyParamsPage(
          onNext: _nextPage,
          onBack: _goBack,
          userData: _userData,
        );
      case 5:
        return TargetWeightPage(
          onNext: _nextPage,
          onBack: _goBack,
          userData: _userData,
        );
      case 6:
        return PermissionsPage(
          onNext: _nextPage,
          onBack: _goBack,
          userData: _userData,
        );
      default:
        return GoalsPage(
          onNext: _nextPage,
          onBack: _goBack,
          userData: _userData,
        );
    }
  }
}
