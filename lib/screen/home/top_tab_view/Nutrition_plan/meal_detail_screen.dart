import 'package:flutter/material.dart';
import 'package:FitnessVIP/common/color_extension.dart';

class MealDetailScreen extends StatelessWidget {
  final String name;
  final String details;
  final String calories;
  final String image;
  final List<String> ingredients;
  final List<String> preparationSteps;

  const MealDetailScreen({
    super.key,
    required this.name,
    required this.details,
    required this.calories,
    required this.image,
    required this.ingredients,
    required this.preparationSteps,
  });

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
        title: Text(
          name,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                image: DecorationImage(
                  image: AssetImage(image),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              name,
              style: TextStyle(
                color: TColor.primaryText,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              details,
              style: TextStyle(
                color: TColor.primaryText,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Calories: $calories',
              style: TextStyle(
                color: TColor.primaryText,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Ingredients',
              style: TextStyle(
                color: TColor.primaryText,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            for (var ingredient in ingredients)
              Text(
                ingredient,
                style: TextStyle(
                  color: TColor.primaryText,
                  fontSize: 16,
                ),
              ),
            const SizedBox(height: 20),
            Text(
              'Preparation Steps',
              style: TextStyle(
                color: TColor.primaryText,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            for (var step in preparationSteps)
              Text(
                step,
                style: TextStyle(
                  color: TColor.primaryText,
                  fontSize: 16,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
