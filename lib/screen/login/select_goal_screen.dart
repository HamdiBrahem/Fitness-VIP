import 'package:flutter/material.dart';
import 'package:FitnessVIP/common/color_extension.dart';
import 'package:FitnessVIP/common_widget/radio_button.dart';

class SelectGoalScreen extends StatefulWidget {
  final Function(dynamic) didChange;
  const SelectGoalScreen({super.key, required this.didChange});

  @override
  State<SelectGoalScreen> createState() => _SelectGoalScreenState();
}

class _SelectGoalScreenState extends State<SelectGoalScreen> {
  int selectType = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.width,
      height: context.height,
      color: Colors.black45,
      alignment: Alignment.center,
      child: Container(
        width: context.width * 0.6,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(
            20,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Select your Goal",
              style: TextStyle(
                color: TColor.primaryText,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(
              height: 25,
            ),
            RadioButton(
                title: "Strength",
                isSelect: selectType == 0,
                onPressed: () {
                  setState(() {
                    selectType = 0;
                  });
                  widget.didChange("Strength");
                }),
            RadioButton(
                title: "Weight loss",
                isSelect: selectType == 1,
                onPressed: () {
                  setState(() {
                    selectType = 1;
                  });
                  widget.didChange("Weight loss");
                }),
            RadioButton(
                title: "Muscle gain",
                isSelect: selectType == 2,
                onPressed: () {
                  setState(() {
                    selectType = 2;
                  });
                  widget.didChange("Muscle gain");
                })
          ],
        ),
      ),
    );
  }
}
