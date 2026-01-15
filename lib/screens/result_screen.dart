import 'package:flutter/material.dart';
import '../model/bmi_result.dart';
import 'dart:math';

class ResultScreen extends StatelessWidget {
  final BMIResult result;

  const ResultScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    // Taille en mètres (tu dois la passer dans BMIResult si ce n'est pas déjà fait)
    final double height = result.height; 
    final double weight = result.weight;

    // Calcul du poids idéal (BMI = 22)
    final num idealWeight = 22 * pow(height, 2);

    // Différence
    final double difference = weight - idealWeight;

    // Génération du conseil
    String advice;
    if (result.bmi < 18.5) {
      advice =
          "Vous êtes en dessous du poids normal. Vous pouvez prendre environ ${difference.abs().toStringAsFixed(1)} kg pour atteindre un poids santé.";
    } else if (result.bmi > 24.9) {
      advice =
          "Vous êtes au-dessus du poids normal. Vous pouvez perdre environ ${difference.abs().toStringAsFixed(1)} kg pour revenir à un poids santé.";
    } else {
      advice = "Félicitations ! Votre poids est idéal. Continuez à maintenir un mode de vie équilibré 💪";
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('SPORTIF'),
        centerTitle: true,
      ),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(20),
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
                // 👇 Ajout des conseils ici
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
        ...ranges.map((e) => Padding(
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
            )),
      ],
    );
  }
}
