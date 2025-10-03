import 'package:flutter/material.dart';
import 'package:FitnessVIP/common/color_extension.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/exercises/exercises_row.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/workout_exercises_screen.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/workout_exercises_screen2.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/workout_exercises_screen3.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/workout_exercises_screen4.dart';

class ExercisesNameScreen extends StatefulWidget {
  const ExercisesNameScreen({super.key});

  @override
  State<ExercisesNameScreen> createState() => _ExercisesNameScreenState();
}

class _ExercisesNameScreenState extends State<ExercisesNameScreen> {
  List listArr = [
    {
      "title": "Bench press",
      "image": "assets/img/l_1.png",
    },
    {
      "title": "Incline press",
      "image": "assets/img/l_2.png",
    },
    {
      "title": "Decline Press",
      "image": "assets/img/l_3.png",
    },
    {
      "title": "Dumbbell Flys",
      "image": "assets/img/l_4.png",
    },

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: TColor.secondary,
        centerTitle: false,
        title: const Text(
          "Chest",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
          ),
        ),
      ),
      body: Column(
        children: [

          Expanded(
            child: ListView.separated(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                itemBuilder: (context, index) {
                  var obj = listArr[index] as Map? ?? {};
                  return ExercisesRow(
                    obj: obj,
                    onPressed: () {
                      if (index == 0) {
                        context.push(const WorkoutExercisesDetailScreen());
                      } else if (index == 1) {
                        context.push(const WorkoutExercisesDetailScreen2());
                      }else if (index == 2) {
                        context.push(const WorkoutExercisesDetailScreen3());
                      }else if (index == 3) {
                        context.push(const WorkoutExercisesDetailScreen4());
                      }
                    },
                  );
                },
                separatorBuilder: (context, index) => const SizedBox(
                      height: 20,
                    ),
                itemCount: listArr.length),
          ),
        ],
      ),
    );
  }
}
