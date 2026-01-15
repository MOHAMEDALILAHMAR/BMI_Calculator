import 'package:flutter/material.dart';
import '../model/bmi_result.dart';
import 'result_screen.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final _formKey = GlobalKey<FormState>();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  void _calculateAndNavigate() {
    if (!_formKey.currentState!.validate()) return;

    final height = double.parse(_heightController.text) / 100; // cm → m
    final weight = double.parse(_weightController.text);
    final bmi = weight / (height * height);
    final roundedBMI = double.parse(bmi.toStringAsFixed(1));

    String category;
    Color color;

    if (roundedBMI < 18.5) {
      category = 'Underweight';
      color = Colors.blue;
    } else if (roundedBMI < 25) {
      category = 'Normal';
      color = Colors.green;
    } else if (roundedBMI < 30) {
      category = 'Overweight';
      color = Colors.orange;
    } else {
      category = 'Obese';
      color = Colors.red;
    }

    final result = BMIResult(bmi: roundedBMI, category: category, color: color, height: height, weight: weight);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(result: result),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SPORTIF'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              TextFormField(
                controller: _heightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Height (cm)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.height),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Enter height';
                  final h = double.tryParse(value);
                  if (h == null || h <= 0) return 'Invalid height';
                  return null;
                },
              ),
              const SizedBox(height: 20),

              TextFormField(
                controller: _weightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Weight (kg)',
                  border: OutlineInputBorder(),
                  
                  prefixIcon: Icon(Icons.fitness_center),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Enter weight';
                  final w = double.tryParse(value);
                  if (w == null || w <= 0) return 'Invalid weight';
                  return null;
                },
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _calculateAndNavigate,
                  
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text(
                    'Calculate BMI',
                    style: TextStyle(fontSize: 18),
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