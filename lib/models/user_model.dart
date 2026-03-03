enum FoodCategory {
  vegetarian,
  vegan,
  nonVegetarian,
  eggetarian,
  glutenFree,
  dairyFree,
  keto,
  lowCarb,
  highProtein
}

enum DietGoal {
  weightLoss,
  weightGain,
  muscleBuilding,
  maintenance,
  healthImprovement
}

class User {
  final String name;
  final int age;
  final double weight;
  final int height;
  final String gender;
  final List<FoodCategory> foodPreferences;
  final DietGoal dietGoal;
  final List<String> allergies;
  final DateTime registrationDate;
  
  User({
    required this.name,
    required this.age,
    required this.weight,
    required this.height,
    required this.gender,
    required this.foodPreferences,
    required this.dietGoal,
    required this.allergies,
    required this.registrationDate,
  });
  
  double calculateBMI() {
    double heightInM = height / 100;
    return weight / (heightInM * heightInM);
  }
  
  String getBMICategory() {
    double bmi = calculateBMI();
    if (bmi < 18.5) return "Underweight";
    if (bmi < 25) return "Normal";
    if (bmi < 30) return "Overweight";
    return "Obese";
  }
  
  Map<String, dynamic> toJson() => {
    'name': name,
    'age': age,
    'weight': weight,
    'height': height,
    'gender': gender,
    'foodPreferences': foodPreferences.map((e) => e.toString()).toList(),
    'dietGoal': dietGoal.toString(),
    'allergies': allergies,
    'registrationDate': registrationDate.toIso8601String(),
  };
  
  factory User.fromJson(Map<String, dynamic> json) => User(
    name: json['name'],
    age: json['age'],
    weight: json['weight'],
    height: json['height'],
    gender: json['gender'],
    foodPreferences: (json['foodPreferences'] as List)
        .map((e) => FoodCategory.values.firstWhere(
            (cat) => cat.toString() == e))
        .toList(),
    dietGoal: DietGoal.values.firstWhere(
        (goal) => goal.toString() == json['dietGoal']),
    allergies: List<String>.from(json['allergies']),
    registrationDate: DateTime.parse(json['registrationDate']),
  );
}