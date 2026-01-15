class BMIHistory {
  final double bmi;
  final String category;
  final double height;
  final double weight;
  final DateTime date;
  final int age;
  final String gender;
  bool isFavorite;

  BMIHistory({
    required this.bmi,
    required this.category,
    required this.height,
    required this.weight,
    required this.date,
    required this.age,
    required this.gender,
    this.isFavorite = false,
  });

  Map<String, dynamic> toJson() => {
    'bmi': bmi,
    'category': category,
    'height': height,
    'weight': weight,
    'date': date.toIso8601String(),
    'age': age,
    'gender': gender,
    'isFavorite': isFavorite,
  };

  factory BMIHistory.fromJson(Map<String, dynamic> json) => BMIHistory(
    bmi: json['bmi'],
    category: json['category'],
    height: json['height'],
    weight: json['weight'],
    date: DateTime.parse(json['date']),
    age: json['age'],
    gender: json['gender'],
    isFavorite: json['isFavorite'] ?? false,
  );
}
