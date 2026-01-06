import 'package:flutter/material.dart';
import 'base_page.dart';

class TargetWeightPage extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  final Map<String, dynamic> userData;

  const TargetWeightPage({
    super.key,
    required this.onNext,
    required this.onBack,
    required this.userData,
  });

  @override
  State<TargetWeightPage> createState() => _TargetWeightPageState();
}

class _TargetWeightPageState extends State<TargetWeightPage> {
  late double _targetWeight;
  late double _currentWeight;

  @override
  void initState() {
    super.initState();
    _currentWeight = (widget.userData['weight'] ?? 80).toDouble();
    _targetWeight = (widget.userData['target_weight'] ?? _currentWeight).toDouble();
  }

  @override
  Widget build(BuildContext context) {
    return BasePage(
      title: 'Желаемый вес',
      subtitle: 'Поставьте реалистичную цель',
      buttonText: 'Жалғастыру',
      onNext: widget.onNext,
      onBack: widget.onBack,
      content: Column(
        children: [
          const SizedBox(height: 20),
          // Weight visualization
          SizedBox(
            height: 200,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Scale arc
                CustomPaint(
                  size: const Size(280, 200),
                  painter: _WeightScalePainter(
                    currentWeight: _currentWeight,
                    targetWeight: _targetWeight,
                    minWeight: 40,
                    maxWeight: 150,
                  ),
                ),
                // Target weight display
                Positioned(
                  bottom: 40,
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(25),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Text(
                          '${_targetWeight.toInt()} kg',
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1A1A2E),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Current weight marker
                Positioned(
                  top: 20,
                  right: 40,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${_currentWeight.toInt()} kg',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Slider
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '40 kg',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[500],
                      ),
                    ),
                    Text(
                      '150 kg',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: _targetWeight,
                  min: 40,
                  max: 150,
                  activeColor: const Color(0xFF4B85FF),
                  inactiveColor: Colors.grey[300],
                  onChanged: (value) {
                    setState(() {
                      _targetWeight = value;
                      widget.userData['target_weight'] = value.toInt();
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WeightScalePainter extends CustomPainter {
  final double currentWeight;
  final double targetWeight;
  final double minWeight;
  final double maxWeight;

  _WeightScalePainter({
    required this.currentWeight,
    required this.targetWeight,
    required this.minWeight,
    required this.maxWeight,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height);
    final radius = size.width / 2 - 20;

    // Background arc
    final bgPaint = Paint()
      ..color = Colors.grey[200]!
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      3.14,
      3.14,
      false,
      bgPaint,
    );

    // Progress arc
    final progressPaint = Paint()
      ..color = const Color(0xFF4B85FF)
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final progress = (targetWeight - minWeight) / (maxWeight - minWeight);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      3.14,
      3.14 * progress,
      false,
      progressPaint,
    );

    // Scale markers
    final markerPaint = Paint()
      ..color = Colors.grey[400]!
      ..strokeWidth = 1;

    for (var i = 0; i <= 10; i++) {
      final angle = 3.14 + (3.14 * i / 10);
      final innerRadius = radius - 15;
      final outerRadius = radius - 5;

      canvas.drawLine(
        Offset(
          center.dx + innerRadius * (angle - 3.14 * 1.5).sign * (1 - ((angle - 3.14 * 1.5).abs() / (3.14 * 0.5)).clamp(0, 1)),
          center.dy - innerRadius * (((angle - 3.14) / 3.14)).clamp(0, 1),
        ),
        Offset(
          center.dx + outerRadius * (angle - 3.14 * 1.5).sign * (1 - ((angle - 3.14 * 1.5).abs() / (3.14 * 0.5)).clamp(0, 1)),
          center.dy - outerRadius * (((angle - 3.14) / 3.14)).clamp(0, 1),
        ),
        markerPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
