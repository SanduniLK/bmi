import 'package:flutter/material.dart';
import '../models/user_model.dart';

class FoodPreferencesScreen extends StatefulWidget {
  final List<FoodCategory> selectedPreferences;
  
  const FoodPreferencesScreen({
    super.key,
    required this.selectedPreferences,
  });

  @override
  State<FoodPreferencesScreen> createState() => _FoodPreferencesScreenState();
}

class _FoodPreferencesScreenState extends State<FoodPreferencesScreen> {
  late List<FoodCategory> _selected;
  
  final Map<FoodCategory, Map<String, dynamic>> foodCategories = {
    FoodCategory.vegetarian: {
      'icon': Icons.eco,
      'color': Colors.green,
      'description': 'No meat, fish, or eggs',
    },
    FoodCategory.vegan: {
      'icon': Icons.spa,
      'color': Colors.lightGreen,
      'description': 'No animal products',
    },
    FoodCategory.nonVegetarian: {
      'icon': Icons.restaurant,
      'color': Colors.red,
      'description': 'Includes meat and fish',
    },
    FoodCategory.eggetarian: {
      'icon': Icons.egg,
      'color': Colors.amber,
      'description': 'Includes eggs, no meat',
    },
    FoodCategory.glutenFree: {
      'icon': Icons.grass,
      'color': Colors.brown,
      'description': 'No wheat, barley, rye',
    },
    FoodCategory.dairyFree: {
      'icon': Icons.no_drinks,
      'color': Colors.blue,
      'description': 'No milk products',
    },
    FoodCategory.keto: {
      'icon': Icons.fastfood,
      'color': Colors.purple,
      'description': 'High fat, low carb',
    },
    FoodCategory.lowCarb: {
      'icon': Icons.energy_savings_leaf,
      'color': Colors.teal,
      'description': 'Reduced carbohydrates',
    },
    FoodCategory.highProtein: {
      'icon': Icons.fitness_center,
      'color': Colors.orange,
      'description': 'Protein-rich foods',
    },
  };

  @override
  void initState() {
    super.initState();
    _selected = List.from(widget.selectedPreferences);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Food Preferences'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, _selected);
            },
            child: const Text(
              'Done',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Select your dietary preferences',
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: foodCategories.length,
              itemBuilder: (context, index) {
                FoodCategory category = FoodCategory.values[index];
                var data = foodCategories[category]!;
                bool isSelected = _selected.contains(category);
                
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: CheckboxListTile(
                    value: isSelected,
                    onChanged: (selected) {
                      setState(() {
                        if (selected!) {
                          _selected.add(category);
                        } else {
                          _selected.remove(category);
                        }
                      });
                    },
                    title: Text(
                      category.toString().split('.').last,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(data['description']),
                    secondary: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: data['color'].withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        data['icon'],
                        color: data['color'],
                      ),
                    ),
                    activeColor: Colors.deepPurple,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}