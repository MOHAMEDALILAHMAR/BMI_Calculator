class UserProfile {
  String name;
  int age;
  String gender; // Male, Female, Other
  double targetWeight;

  UserProfile({
    required this.name,
    required this.age,
    required this.gender,
    required this.targetWeight,
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    'age': age,
    'gender': gender,
    'targetWeight': targetWeight,
  };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
    name: json['name'] ?? 'User',
    age: json['age'] ?? 25,
    gender: json['gender'] ?? 'Other',
    targetWeight: json['targetWeight'] ?? 0.0,
  );
}
