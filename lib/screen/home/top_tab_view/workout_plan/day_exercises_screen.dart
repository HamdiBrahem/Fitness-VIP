import 'package:flutter/material.dart';
import 'package:FitnessVIP/common/color_extension.dart';
import 'package:FitnessVIP/common_widget/day_exercises_row.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/workout_exercises_screen.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/workout_exercises_screen2.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/workout_exercises_screen3.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/workout_exercises_screen4.dart';

class DayExercisesScreen extends StatefulWidget {
  const DayExercisesScreen({super.key});

  @override
  State<DayExercisesScreen> createState() => _DayExercisesScreenState();
}

class _DayExercisesScreenState extends State<DayExercisesScreen> {
  List listArr = [
    {
      "name": "Bench Press",
      "sets": "3",
      "reps": "12 - 10 - 8",
      "rest": "30 Sec",
      "image": "assets/img/bench_press.webp",
      "is_complete": false,
    },
    {
      "name": "Incline Bench Press",
      "sets": "3",
      "reps": "12 - 10 - 8",
      "rest": "30 Sec",
      "image": "assets/img/incline_bench_press.jpg",
      "is_complete": true,
    },
    {
      "name": "Decline Bench Press",
      "sets": "3",
      "reps": "12 - 10 - 8",
      "rest": "30 Sec",
      "image": "assets/img/decline_bench_press.jpg",
      "is_complete": false,
    },
    {
      "name": "Dumbbell flys",
      "sets": "3",
      "reps": "12 - 10 - 8",
      "rest": "30 Sec",
      "image": "assets/img/dumbbell-fly.webp",
      "is_complete": false,
    },

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            context.pop();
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
          "Week",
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

          return DayExerciseRow(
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
