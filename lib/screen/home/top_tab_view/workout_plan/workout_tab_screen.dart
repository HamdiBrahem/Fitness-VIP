import 'package:flutter/material.dart';
import 'package:FitnessVIP/common/color_extension.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/workout_plan_screen.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/workout_detail_screen.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/workout_detail_screen2.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/workout_detail_screen3.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/workout_detail_screen4.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/workout_detail_screen5.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/workout_detail_screen6.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/workout_detail_screen7.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/workout_detail_screen8.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/workout_detail_screen9.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/workout_detail_screen10.dart';
class WorkoutScreen extends StatefulWidget {
  const WorkoutScreen({super.key});

  @override
  State<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen> {
  List listArr = [
    {
      "title": "Cardio",
      "subtitle": "5 weeks program",
      "image": "assets/img/cardio.webp"
    },
    {
      "title": "Strength training",
      "subtitle": "5 weeks program",
      "image": "assets/img/strength training.jpg"
    },
    {
      "title": "Powerlifting",
      "subtitle": "5 weeks program",
      "image": "assets/img/Powerlifting.jpg"
    },
    {
      "title": "HIIT",
      "subtitle": "5 weeks program",
      "image": "assets/img/HIIT.jpg"
    },
    {
      "title": "Split routine",
      "subtitle": "5 weeks program",
      "image": "assets/img/Split routine.png"
    },
    {
      "title": "Bodyweight",
      "subtitle": "5 weeks program",
      "image": "assets/img/Bodyweight exercises.jpg"
    },
    {
      "title": "Running",
      "subtitle": "5 weeks program",
      "image": "assets/img/Running.webp"
    },
    {
      "title": "Circuit training",
      "subtitle": "5 weeks program",
      "image": "assets/img/Circuit training.jpg"
    },
    {
      "title": "Full-body",
      "subtitle": "5 weeks program",
      "image": "assets/img/Full-body workouts.webp"
    },
    {
      "title": "Powerlifting routine",
      "subtitle": "5 weeks program",
      "image": "assets/img/Powerlifting routine.jpg"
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

            return WorkoutPlanScreen(obj: obj, onPressed: (){
              if (index == 0) {
                context.push(const WorkoutDetailScreen());
              } else if (index == 1) {
                context.push(const WorkoutDetailScreen2());
              } else if (index == 2) {
                context.push(const WorkoutDetailScreen3());
              } else if (index == 3) {
                context.push(const WorkoutDetailScreen4());
              } else if (index == 4) {
                context.push(const WorkoutDetailScreen5());
              } else if (index == 5) {
                context.push(const WorkoutDetailScreen6());
              } else if (index == 6) {
                context.push(const WorkoutDetailScreen7());
              } else if (index == 7) {
                context.push(const WorkoutDetailScreen8());
              } else if (index == 8) {
                context.push(const WorkoutDetailScreen9());
              } else if (index == 9) {
                context.push(const WorkoutDetailScreen10());
              }

            },);
          },
          itemCount: listArr.length,
        ));
  }
}
