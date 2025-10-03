import 'package:flutter/material.dart';
import 'package:FitnessVIP/common/color_extension.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/day_exercises_screen.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/week_day_exercise_row.dart';

class WeekDetailsScreen extends StatefulWidget {
  const WeekDetailsScreen({super.key});

  @override
  State<WeekDetailsScreen> createState() => _WeekDetailsScreenState();
}

class _WeekDetailsScreenState extends State<WeekDetailsScreen> {
  List daysArr = [
    {
      "name": "Mon",
      "total": "4",
      "major": "3",
      "minor": "1",
      "is_rest": false
    },
    {
      "name": "Tue",
      "total": "6",
      "major": "3",
      "minor": "3",
      "is_rest": false
    },
    {"name": "Wed", "total": "0", "major": "0", "minor": "0", "is_rest": true},
    {
      "name": "Thu",
      "total": "4",
      "major": "2",
      "minor": "2",
      "is_rest": false
    },
    {
      "name": "Fri",
      "total": "5",
      "major": "3",
      "minor": "2",
      "is_rest": false
    },
    {"name": "Sat", "total": "0", "major": "0", "minor": "0", "is_rest": true},
    {
      "name": "Sun",
      "total": "6",
      "major": "3",
      "minor": "3",
      "is_rest": false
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
            var obj = daysArr[index] as Map? ?? {};

            return WeekDayExerciseRow(
              obj: obj,
              onPressed: () {
                if (index == 0 || index == 1 || index == 3 || index == 4 || index == 6) {
                  context.push(const DayExercisesScreen());
                }
              },
            );
          },
          separatorBuilder: (context, index) => const SizedBox(
                height: 20,
              ),
          itemCount: daysArr.length),
    );
  }
}
