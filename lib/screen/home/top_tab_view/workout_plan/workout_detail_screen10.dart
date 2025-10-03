import 'package:flutter/material.dart';
import 'package:FitnessVIP/common/color_extension.dart';
import 'package:FitnessVIP/common_widget/number_title_subtitle_button.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/week_detail_screen.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/top_tab_view_screen2.dart';
class WorkoutDetailScreen10 extends StatefulWidget {
  const WorkoutDetailScreen10({super.key});

  @override
  State<WorkoutDetailScreen10> createState() => _WorkoutDetailScreen10State();
}

class _WorkoutDetailScreen10State extends State<WorkoutDetailScreen10> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => TopTabViewScreen2(initialTab: 2)),
                  (Route<dynamic> route) => false,
            );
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
          "Powerlifting routine",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          child: Column(
            children: [
              Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Image.asset(
                    "assets/img/Powerlifting routine.jpg",
                    width: double.maxFinite,
                    height: context.width * 0.5,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                        color: TColor.primary,
                        borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(25),
                            topRight: Radius.circular(25))),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                "Goal",
                                style: TextStyle(
                                    color: TColor.primaryText, fontSize: 12),
                              ),
                              Text(
                                "Strength",
                                style: TextStyle(
                                  color: TColor.primaryText,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                "Duration",
                                style: TextStyle(
                                    color: TColor.primaryText, fontSize: 12),
                              ),
                              Text(
                                "5 Weeks",
                                style: TextStyle(
                                  color: TColor.primaryText,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                "Plan",
                                style: TextStyle(
                                    color: TColor.primaryText, fontSize: 12),
                              ),
                              Text(
                                "Powerlifting routine",
                                style: TextStyle(
                                  color: TColor.primaryText,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              NumberTitleSubtitleButton(
                title: "Week",
                subtitle: "This is a beginner quick start.....",
                number: "01",
                onPressed: () {
                  context.push(const WeekDetailsScreen());
                },
              ),
              NumberTitleSubtitleButton(
                title: "Week",
                subtitle: "This is a beginner quick start.....",
                number: "02",
                onPressed: () {},
              ),
              NumberTitleSubtitleButton(
                title: "Week",
                subtitle: "This is a beginner quick start.....",
                number: "03",
                onPressed: () {},
              ),
              NumberTitleSubtitleButton(
                title: "Week",
                subtitle: "This is a beginner quick start.....",
                number: "04",
                onPressed: () {},
              ),
              NumberTitleSubtitleButton(
                title: "Week",
                subtitle: "This is a beginner quick start.....",
                number: "05",
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
