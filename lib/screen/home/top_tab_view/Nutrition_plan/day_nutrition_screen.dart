import 'package:flutter/material.dart';
import 'package:FitnessVIP/common/color_extension.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/Nutrition_plan/meal_row.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/Nutrition_plan/meal_detail_screen.dart';

class DayNutritionScreen extends StatefulWidget {
  const DayNutritionScreen({super.key});

  @override
  State<DayNutritionScreen> createState() => _DayNutritionScreenState();
}

class _DayNutritionScreenState extends State<DayNutritionScreen> {
  List listArr = [
    {
      "name": "Breakfast",
      "details": "Oatmeal with fruits",
      "calories": "350 kcal",
      "image": "assets/img/breakfast.jpg",
      "ingredients": [
        "1 cup rolled oats",
        "2 cups water or milk",
        "1 banana, sliced",
        "1/2 cup berries",
        "1 tablespoon honey",
      ],
      "preparationSteps": [
        "1. Boil the water or milk in a pot.",
        "2. Add the oats and reduce the heat to a simmer.",
        "3. Cook for 5-7 minutes, stirring occasionally.",
        "4. Remove from heat and let it sit for a few minutes.",
        "5. Top with banana, berries, and honey before serving.",
      ],
    },
    {
      "name": "Lunch",
      "details": "Grilled chicken with vegetables",
      "calories": "600 kcal",
      "image": "assets/img/lunch.webp",
      "ingredients": [
        "1 chicken breast",
        "1 tablespoon olive oil",
        "1 cup mixed vegetables",
        "Salt and pepper to taste",
      ],
      "preparationSteps": [
        "1. Preheat the grill to medium-high heat.",
        "2. Brush the chicken breast with olive oil and season with salt and pepper.",
        "3. Grill the chicken for 6-7 minutes on each side until fully cooked.",
        "4. While the chicken is grilling, steam or sauté the vegetables.",
        "5. Serve the grilled chicken with the vegetables on the side.",
      ],
    },
    {
      "name": "Dinner",
      "details": "Salmon with quinoa",
      "calories": "500 kcal",
      "image": "assets/img/dinner.webp",
      "ingredients": [
        "1 salmon fillet",
        "1/2 cup quinoa",
        "1 cup water",
        "1 tablespoon olive oil",
        "Salt and pepper to taste",
      ],
      "preparationSteps": [
        "1. Preheat the oven to 375°F (190°C).",
        "2. Season the salmon with olive oil, salt, and pepper.",
        "3. Bake the salmon in the oven for 15-20 minutes.",
        "4. Rinse the quinoa under cold water.",
        "5. In a pot, bring the water to a boil, add the quinoa, and reduce to a simmer.",
        "6. Cook the quinoa for 15 minutes or until water is absorbed.",
        "7. Fluff the quinoa with a fork and serve with the baked salmon.",
      ],
    },
    {
      "name": "Snack",
      "details": "Greek yogurt with honey",
      "calories": "200 kcal",
      "image": "assets/img/snack.webp",
      "ingredients": [
        "1 cup Greek yogurt",
        "1 tablespoon honey",
        "A handful of nuts or granola",
      ],
      "preparationSteps": [
        "1. Place the Greek yogurt in a bowl.",
        "2. Drizzle honey over the yogurt.",
        "3. Top with nuts or granola for added crunch.",
        "4. Serve immediately.",
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Image.asset(
            "assets/img/back.png",
            width: 20,
            height: 20,
            color: Colors.white,
          ),
        ),
        backgroundColor: TColor.secondary,
        centerTitle: false,
        title: const Text(
          "Meals",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
          ),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        itemBuilder: (context, index) {
          var obj = listArr[index] as Map? ?? {};

          return MealRow(
              obj: obj,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MealDetailScreen(
                      name: obj["name"],
                      details: obj["details"],
                      calories: obj["calories"],
                      image: obj["image"],
                      ingredients: List<String>.from(obj["ingredients"]),
                      preparationSteps: List<String>.from(obj["preparationSteps"]),
                    ),
                  ),
                );
              });
        },
        separatorBuilder: (context, index) => const SizedBox(
          height: 20,
        ),
        itemCount: listArr.length,
      ),
    );
  }
}
