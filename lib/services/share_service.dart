import 'package:share_plus/share_plus.dart';

class ShareService {
  static Future<void> shareBMIResult({
    required double bmi,
    required String category,
    required double height,
    required double weight,
    required String name,
  }) async {
    final message =
        '''
📊 My BMI Result

Name: $name
Height: ${height.toStringAsFixed(1)} cm
Weight: ${weight.toStringAsFixed(1)} kg
BMI: ${bmi.toStringAsFixed(1)}
Category: $category

Calculated using SPORTIF BMI Calculator
    ''';

    await Share.share(message);
  }
}
