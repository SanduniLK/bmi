import 'package:flutter/material.dart';
import 'result.dart'; // make sure this file exists

class Calculate extends StatefulWidget {
  const Calculate({super.key});

  @override
  State<Calculate> createState() => _CalculateState();
}

class _CalculateState extends State<Calculate> {
  bool? isMale;
  int selectedWeight = 60;
  int selectedHeight = 170;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("BMI Calculator")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Gender Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                buildGenderButton(
                  icon: Icons.boy,
                  label: "Male",
                  selected: isMale == true,
                  color: Colors.blue,
                  onTap: () {
                    setState(() {
                      isMale = true;
                    });
                  },
                ),
                buildGenderButton(
                  icon: Icons.girl,
                  label: "Female",
                  selected: isMale == false,
                  color: Colors.pink,
                  onTap: () {
                    setState(() {
                      isMale = false;
                    });
                  },
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Weight and Height Pickers
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Weight
                Column(
                  children: [
                    const Text("Weight (kg)", style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(
                      height: 120,
                      width: 100,
                      child: ListWheelScrollView.useDelegate(
                        itemExtent: 40,
                        physics: const FixedExtentScrollPhysics(),
                        onSelectedItemChanged: (index) {
                          setState(() {
                            selectedWeight = index + 30;
                          });
                        },
                        childDelegate: ListWheelChildBuilderDelegate(
                          childCount: 121,
                          builder: (context, index) {
                            return Center(
                              child: Text("${index + 30} kg"),
                            );
                          },
                        ),
                      ),
                    ),
                    Text("Selected: $selectedWeight kg")
                  ],
                ),

                // Height
                Column(
                  children: [
                    const Text("Height (cm)", style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(
                      height: 120,
                      width: 100,
                      child: ListWheelScrollView.useDelegate(
                        itemExtent: 40,
                        physics: const FixedExtentScrollPhysics(),
                        onSelectedItemChanged: (index) {
                          setState(() {
                            selectedHeight = index + 100;
                          });
                        },
                        childDelegate: ListWheelChildBuilderDelegate(
                          childCount: 121,
                          builder: (context, index) {
                            return Center(
                              child: Text("${index + 100} cm"),
                            );
                          },
                        ),
                      ),
                    ),
                    Text("Selected: $selectedHeight cm")
                  ],
                ),
              ],
            ),

            const SizedBox(height: 40),

            // See Results Button
            ElevatedButton(
              onPressed: () {
                double heightM = selectedHeight / 100;
                double bmi = selectedWeight / (heightM * heightM);

                String category;
                if (bmi < 18.5) {
                  category = "Underweight";
                } else if (bmi < 25) {
                  category = "Normal weight";
                } else if (bmi < 30) {
                  category = "Overweight";
                } else {
                  category = "Obese";
                }

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BMIResultPage(bmi: bmi, category: category),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
              ),
              child: const Text("See Your Results", style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  // Gender Button Widget
  Widget buildGenderButton({
    required IconData icon,
    required String label,
    required bool selected,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 140,
        height: 160,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? color.withOpacity(0.8) : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  )
                ]
              : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 80, color: selected ? Colors.white : color),
            const SizedBox(height: 12),
            Text(
              label,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: selected ? Colors.white : Colors.black87,
              ),
            )
          ],
        ),
      ),
    );
  }
}
