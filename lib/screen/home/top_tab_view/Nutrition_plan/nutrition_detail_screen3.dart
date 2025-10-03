import 'package:flutter/material.dart';
import 'package:FitnessVIP/common/color_extension.dart';
import 'package:FitnessVIP/common_widget/number_title_subtitle_button.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/nutrition_plan/week_detail_screen.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/top_tab_view_screen3.dart';
class NutritionDetailScreen3 extends StatefulWidget {
  const NutritionDetailScreen3({super.key});

  @override
  State<NutritionDetailScreen3> createState() => _NutritionDetailScreen3State();
}

class _NutritionDetailScreen3State extends State<NutritionDetailScreen3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => TopTabViewScreen3(initialTab: 3)),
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
          "Balanced diet",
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
                    "assets/img/Balanced diet with high protein.jpg",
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
                                "Weight loss",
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
                                "Cardio",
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
