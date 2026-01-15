class HealthTip {
  final String category;
  final List<String> tips;
  final String advice;
  final String icon;

  HealthTip({
    required this.category,
    required this.tips,
    required this.advice,
    required this.icon,
  });
}

class HealthTipsService {
  static final Map<String, HealthTip> _tips = {
    'Underweight': HealthTip(
      category: 'Underweight',
      icon: '🔵',
      advice: 'You are below the normal weight range.',
      tips: [
        'Increase calorie intake with nutritious foods',
        'Include protein-rich foods in your diet',
        'Eat frequent, smaller meals',
        'Consult a nutritionist for a personalized plan',
        'Include strength training exercises',
      ],
    ),
    'Normal': HealthTip(
      category: 'Normal Weight',
      icon: '🟢',
      advice: 'Congratulations! You have a healthy weight.',
      tips: [
        'Maintain a balanced diet',
        'Exercise regularly (150 min/week)',
        'Stay hydrated (8 glasses/day)',
        'Get adequate sleep (7-9 hours)',
        'Manage stress through meditation or yoga',
      ],
    ),
    'Overweight': HealthTip(
      category: 'Overweight',
      icon: '🟠',
      advice: 'You are above the normal weight range.',
      tips: [
        'Reduce calorie intake gradually',
        'Increase physical activity',
        'Choose whole grains and vegetables',
        'Limit sugary drinks and snacks',
        'Consider consulting a health professional',
      ],
    ),
    'Obese': HealthTip(
      category: 'Obese',
      icon: '🔴',
      advice: 'Your weight may affect your health.',
      tips: [
        'Consult a healthcare provider',
        'Adopt a structured exercise routine',
        'Follow a balanced, low-calorie diet',
        'Join a support group or wellness program',
        'Monitor progress regularly with your doctor',
      ],
    ),
  };

  static HealthTip getTips(String category) {
    return _tips[category] ?? _tips['Normal']!;
  }
}
