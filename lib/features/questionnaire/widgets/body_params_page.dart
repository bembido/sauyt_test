import 'package:flutter/material.dart';
import 'base_page.dart';

class BodyParamsPage extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  final Map<String, dynamic> userData;

  const BodyParamsPage({
    super.key,
    required this.onNext,
    required this.onBack,
    required this.userData,
  });

  @override
  State<BodyParamsPage> createState() => _BodyParamsPageState();
}

class _BodyParamsPageState extends State<BodyParamsPage> {
  late double _height;
  late double _weight;

  @override
  void initState() {
    super.initState();
    _height = (widget.userData['height'] ?? 180).toDouble();
    _weight = (widget.userData['weight'] ?? 80).toDouble();
  }

  @override
  Widget build(BuildContext context) {
    return BasePage(
      title: 'Бой мен салмақ',
      subtitle: 'Белсенділік пен калорияның күнделікті мөлшерін дәл есептеу үшін қажет.',
      buttonText: 'Жалғастыру',
      onNext: widget.onNext,
      onBack: widget.onBack,
      content: Column(
        children: [
          // Height slider
          _ParamCard(
            label: 'Бой',
            value: '${_height.toInt()} cm',
            child: Column(
              children: [
                SizedBox(
                  height: 120,
                  child: Row(
                    children: [
                      // Ruler visualization
                      Expanded(
                        child: Stack(
                          alignment: Alignment.centerRight,
                          children: [
                            CustomPaint(
                              size: const Size(double.infinity, 120),
                              painter: _RulerPainter(
                                value: _height,
                                minValue: 140,
                                maxValue: 220,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Value display
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${_height.toInt()} cm',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Slider(
                  value: _height,
                  min: 140,
                  max: 220,
                  activeColor: const Color(0xFF4B85FF),
                  inactiveColor: Colors.grey[300],
                  onChanged: (value) {
                    setState(() {
                      _height = value;
                      widget.userData['height'] = value.toInt();
                    });
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Weight slider
          _ParamCard(
            label: 'Салмақ',
            value: '${_weight.toInt()} kg',
            child: Column(
              children: [
                SizedBox(
                  height: 80,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Scale visualization
                      CustomPaint(
                        size: const Size(double.infinity, 80),
                        painter: _ScalePainter(
                          value: _weight,
                          minValue: 40,
                          maxValue: 150,
                        ),
                      ),
                      // Current value indicator
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(25),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Text(
                          '${_weight.toInt()} kg',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Slider(
                  value: _weight,
                  min: 40,
                  max: 150,
                  activeColor: const Color(0xFF4B85FF),
                  inactiveColor: Colors.grey[300],
                  onChanged: (value) {
                    setState(() {
                      _weight = value;
                      widget.userData['weight'] = value.toInt();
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

class _ParamCard extends StatelessWidget {
  final String label;
  final String value;
  final Widget child;

  const _ParamCard({
    required this.label,
    required this.value,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(20),
      ),
      child: child,
    );
  }
}

class _RulerPainter extends CustomPainter {
  final double value;
  final double minValue;
  final double maxValue;

  _RulerPainter({
    required this.value,
    required this.minValue,
    required this.maxValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey[300]!
      ..strokeWidth = 1;

    final activePaint = Paint()
      ..color = const Color(0xFF4B85FF)
      ..strokeWidth = 2;

    final totalLines = 20;
    final spacing = size.height / totalLines;
    final valuePercent = (value - minValue) / (maxValue - minValue);
    final activeLineIndex = ((1 - valuePercent) * totalLines).toInt();

    for (var i = 0; i <= totalLines; i++) {
      final y = i * spacing;
      final isLong = i % 5 == 0;
      final lineWidth = isLong ? 30.0 : 15.0;
      final isActive = i == activeLineIndex;

      canvas.drawLine(
        Offset(size.width - lineWidth, y),
        Offset(size.width, y),
        isActive ? activePaint : paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class _ScalePainter extends CustomPainter {
  final double value;
  final double minValue;
  final double maxValue;

  _ScalePainter({
    required this.value,
    required this.minValue,
    required this.maxValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey[300]!
      ..strokeWidth = 1;

    final totalLines = 30;
    final spacing = size.width / totalLines;

    for (var i = 0; i <= totalLines; i++) {
      final x = i * spacing;
      final isLong = i % 5 == 0;
      final lineHeight = isLong ? 20.0 : 10.0;

      canvas.drawLine(
        Offset(x, size.height - lineHeight),
        Offset(x, size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
