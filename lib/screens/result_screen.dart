import 'package:flutter/material.dart';
import '../model/bmi_result.dart';
import '../model/health_tips.dart';
import '../services/share_service.dart';
import '../services/storage_service.dart';
import 'dart:math';

class ResultScreen extends StatefulWidget {
  final BMIResult result;

  const ResultScreen({super.key, required this.result});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
        );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double height = result.height;
    final double weight = result.weight;
    final num idealWeight = 22 * pow(height / 100, 2);
    final double difference = weight - idealWeight;

    final healthTip = HealthTipsService.getTips(result.category);

    String advice;
    if (result.bmi < 18.5) {
      advice =
          "You are below normal weight. You can gain approximately ${difference.abs().toStringAsFixed(1)} kg to reach a healthy weight.";
    } else if (result.bmi > 24.9) {
      advice =
          "You are above normal weight. You can lose approximately ${difference.abs().toStringAsFixed(1)} kg to return to a healthy weight.";
    } else {
      advice =
          "Congratulations! Your weight is ideal. Continue maintaining a balanced lifestyle 💪";
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('SPORTIF'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () async {
              final profile = await StorageService.getUserProfile();
              await ShareService.shareBMIResult(
                bmi: result.bmi,
                category: result.category,
                height: result.height,
                weight: result.weight,
                name: profile.name,
              );
            },
          ),
        ],
      ),
      body: ScaleTransition(
        scale: _scaleAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Card(
                  margin: const EdgeInsets.all(12),
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(30.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'Your BMI',
                          style: TextStyle(fontSize: 22, color: Colors.grey),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          result.bmi.toStringAsFixed(1),
                          style: TextStyle(
                            fontSize: 56,
                            fontWeight: FontWeight.bold,
                            color: result.color,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          result.category,
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w600,
                            color: result.color,
                          ),
                        ),
                        const SizedBox(height: 30),
                        _buildBMITable(),
                        const SizedBox(height: 30),
                        Text(
                          advice,
                          style: const TextStyle(fontSize: 16),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Back'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Card(
                  margin: const EdgeInsets.all(12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              healthTip.icon,
                              style: const TextStyle(fontSize: 24),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Health Tips',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          healthTip.advice,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ...healthTip.tips.asMap().entries.map((entry) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${entry.key + 1}. ',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.deepPurple,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    entry.value,
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBMITable() {
    final ranges = [
      {'range': '< 18.5', 'label': 'Underweight', 'color': Colors.blue},
      {'range': '18.5 – 24.9', 'label': 'Normal', 'color': Colors.green},
      {'range': '25 – 29.9', 'label': 'Overweight', 'color': Colors.orange},
      {'range': '≥ 30', 'label': 'Obese', 'color': Colors.red},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'BMI Categories:',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 8),
        ...ranges.map(
          (e) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: e['color'] as Color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 10),
                Text('${e['range']} → ${e['label']}'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
