import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../models/food_recommendation.dart';

class UserDashboard extends StatefulWidget {
  final User user;
  
  const UserDashboard({super.key, required this.user});

  @override
  State<UserDashboard> createState() => _UserDashboardState();
}

class _UserDashboardState extends State<UserDashboard> {
  late double bmi;
  late String bmiCategory;
  late List<FoodItem> recommendations;
  late Map<String, dynamic> mealPlan;

  @override
  void initState() {
    super.initState();
    bmi = widget.user.calculateBMI();
    bmiCategory = widget.user.getBMICategory();
    
    // Get personalized recommendations
    recommendations = FoodRecommendationEngine.getRecommendations(
      bmiCategory: bmiCategory,
      preferences: widget.user.foodPreferences,
      goal: widget.user.dietGoal,
      limit: 10,
    );
    
    mealPlan = FoodRecommendationEngine.getMealPlan(
      bmiCategory,
      widget.user.dietGoal,
    );
  }

  Color _getBMIColor() {
    if (bmi < 18.5) return Colors.orange;
    if (bmi < 25) return Colors.green;
    if (bmi < 30) return Colors.deepOrange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hello, ${widget.user.name}'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // BMI Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [_getBMIColor(), _getBMIColor().withOpacity(0.7)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Your BMI',
                              style: TextStyle(color: Colors.white70),
                            ),
                            Text(
                              bmi.toStringAsFixed(1),
                              style: const TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Icon(
                              widget.user.gender == 'Male' ? Icons.male : Icons.female,
                              color: Colors.white,
                              size: 40,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              bmiCategory,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Personalized Message
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.deepPurple.shade200),
              ),
              child: Row(
                children: [
                  Icon(Icons.lightbulb, color: Colors.deepPurple.shade700),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _getPersonalizedMessage(),
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.deepPurple.shade700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Today's Meal Plan
            const Text(
              '🍽️ Today\'s Recommended Meal Plan',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            
            _buildMealSection('Breakfast', mealPlan['breakfast']),
            _buildMealSection('Lunch', mealPlan['lunch']),
            _buildMealSection('Snacks', mealPlan['snacks']),
            _buildMealSection('Dinner', mealPlan['dinner']),
            
            const SizedBox(height: 24),
            
            // More Recommendations
            const Text(
              '🍛 Recommended for You',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            
            SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: recommendations.length,
                itemBuilder: (context, index) {
                  return _buildFoodCard(recommendations[index]);
                },
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Diet Goal Progress
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your Goal: ${widget.user.dietGoal.toString().split('.').last}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: 0.3, // Example progress
                      backgroundColor: Colors.grey.shade200,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        _getBMIColor(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Keep going! You\'re making progress.',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.restaurant), label: 'Meals'),
          BottomNavigationBarItem(icon: Icon(Icons.track_changes), label: 'Progress'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  String _getPersonalizedMessage() {
    if (bmi < 18.5) {
      return "Based on your BMI, we recommend nutrient-dense foods to help you gain healthy weight. Check out our high-protein recommendations!";
    } else if (bmi < 25) {
      return "Great job maintaining a healthy BMI! Here are some delicious meals to keep you on track.";
    } else if (bmi < 30) {
      return "We've selected low-calorie, high-fiber options to support your weight management goals.";
    } else {
      return "Let's focus on healthy, nutritious foods. We've picked some great options to start your wellness journey.";
    }
  }

  Widget _buildMealSection(String title, List<FoodItem> items) {
    if (items.isEmpty) return const SizedBox();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ...items.map((item) => ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.deepPurple.shade100,
            child: Text(
              item.calories.toString(),
              style: const TextStyle(fontSize: 10),
            ),
          ),
          title: Text(item.name),
          subtitle: Text('${item.protein}g protein • ${item.carbs}g carbs'),
          trailing: Icon(Icons.info_outline, color: Colors.deepPurple),
        )),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildFoodCard(FoodItem food) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 12),
      child: Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 100,
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade100,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.restaurant,
                  size: 40,
                  color: Colors.deepPurple.shade700,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${food.calories} cal | ${food.protein}g protein',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}