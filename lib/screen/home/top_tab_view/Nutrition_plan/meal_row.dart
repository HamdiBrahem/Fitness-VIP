import 'package:flutter/material.dart';
import 'package:FitnessVIP/common/color_extension.dart';

class MealRow extends StatelessWidget {
  final Map obj;
  final VoidCallback onPressed;
  const MealRow({super.key, required this.obj, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
            color: TColor.txtBG,
            border: Border.all(
              color: TColor.board,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(15)),
        child: Row(
          children: [
            Container(
              width: 55,
              height: 55,
              decoration: BoxDecoration(
                color: TColor.primary,
                borderRadius: BorderRadius.circular(15),
                image: DecorationImage(
                  image: AssetImage(obj["image"]),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(
              width: 25,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    obj["name"],
                    style: TextStyle(
                      color: TColor.primaryText,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  Text(
                    obj["details"],
                    style: TextStyle(
                      color: TColor.primaryText,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  Text(
                    obj["calories"],
                    style: TextStyle(
                      color: TColor.primaryText,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              width: 30,
            ),
            Image.asset(
              "assets/img/next.png",
              width: 10,
              color: TColor.placeholder,
            ),
          ],
        ),
      ),
    );
  }
}
