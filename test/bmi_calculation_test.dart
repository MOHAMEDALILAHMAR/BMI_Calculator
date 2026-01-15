import 'package:bmi_calculator/model/bmi_result.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('BMI Calculation Tests', () {
    // Helper function to calculate BMI
    BMIResult calculateBMI(double heightCm, double weightKg) {
      final height = heightCm / 100; // cm → m
      final bmi = weightKg / (height * height);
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

      return BMIResult(
        bmi: roundedBMI,
        category: category,
        color: color,
        height: heightCm,
        weight: weightKg,
      );
    }

    test('Underweight BMI calculation', () {
      final result = calculateBMI(170, 50); // BMI ~ 17.2
      expect(result.bmi, 17.2);
      expect(result.category, 'Underweight');
      expect(result.color, Colors.blue);
    });

    test('Normal weight BMI calculation', () {
      final result = calculateBMI(170, 65); // BMI ~ 22.5
      expect(result.bmi, 22.5);
      expect(result.category, 'Normal');
      expect(result.color, Colors.green);
    });

    test('Overweight BMI calculation', () {
      final result = calculateBMI(170, 80); // BMI ~ 27.7
      expect(result.bmi, 27.7);
      expect(result.category, 'Overweight');
      expect(result.color, Colors.orange);
    });

    test('Obese BMI calculation', () {
      final result = calculateBMI(170, 100); // BMI ~ 34.6
      expect(result.bmi, 34.6);
      expect(result.category, 'Obese');
      expect(result.color, Colors.red);
    });

    test('Edge case: BMI exactly 18.5 (Underweight boundary)', () {
      final result = calculateBMI(170, 53.4); // BMI ~ 18.5
      expect(result.category, 'Normal');
    });

    test('Edge case: BMI exactly 25 (Normal boundary)', () {
      final result = calculateBMI(170, 72.25); // BMI ~ 25.0
      expect(result.category, 'Overweight');
    });

    test('Edge case: BMI exactly 30 (Overweight boundary)', () {
      final result = calculateBMI(170, 86.7); // BMI ~ 30.0
      expect(result.category, 'Obese');
    });

    test('Different heights with same weight', () {
      final result1 = calculateBMI(160, 70); // BMI ~ 27.3
      final result2 = calculateBMI(180, 70); // BMI ~ 21.6

      expect(result1.bmi > result2.bmi, true);
      expect(result1.category, 'Overweight');
      expect(result2.category, 'Normal');
    });

    test('BMI model contains all required data', () {
      final result = calculateBMI(175, 75);

      expect(result.bmi, isNotNull);
      expect(result.category, isNotNull);
      expect(result.color, isNotNull);
      expect(result.height, 175);
      expect(result.weight, 75);
    });
  });
}
