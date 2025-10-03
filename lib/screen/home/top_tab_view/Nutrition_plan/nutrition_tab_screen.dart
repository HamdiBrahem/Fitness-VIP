import 'package:flutter/material.dart';
import 'package:FitnessVIP/common/color_extension.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/Nutrition_plan/nutrition_detail_screen.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/Nutrition_plan/nutrition_detail_screen2.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/Nutrition_plan/nutrition_detail_screen3.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/Nutrition_plan/nutrition_plan_screen.dart';

class NutritionScreen extends StatefulWidget {
  const NutritionScreen({super.key});

  @override
  State<NutritionScreen> createState() => _NutritionScreenState();
}

class _NutritionScreenState extends State<NutritionScreen> {
  List listArr = [
    {
      "title": "Low-carb diet",
      "subtitle": "5 weeks program",
      "image": "assets/img/Low-carb diet.jpg"
    },
    {
      "title": "High-protein diet",
      "subtitle": "5 weeks program",
      "image": "assets/img/High-protein diet.jpg"
    },
    {
      "title": "Balanced diet",
      "subtitle": "5 weeks program",
      "image": "assets/img/Balanced diet with high protein.jpg"
    },

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: GridView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15),
          itemBuilder: (context, index) {
            var obj = listArr[index] as Map? ?? {};

            return NutritionPlanScreen(obj: obj, onPressed: (){
              if (index == 0) {
                context.push(const NutritionDetailScreen());
              } else if (index == 1) {
                context.push(const NutritionDetailScreen2());
              } else if (index == 2) {
                context.push(const NutritionDetailScreen3());
              }
            },);
          },
          itemCount: listArr.length,
        ));
  }
}
