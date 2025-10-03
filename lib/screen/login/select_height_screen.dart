import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:FitnessVIP/common/color_extension.dart';

class SelectHeightScreen extends StatefulWidget {
  final Function(dynamic) didChange;
  const SelectHeightScreen({super.key, required this.didChange});

  @override
  State<SelectHeightScreen> createState() => _SelectHeightScreenState();
}

class _SelectHeightScreenState extends State<SelectHeightScreen> {
  List valueMArr = [];
  List valueCMArr = [];

  int selectM = 0;
  int selectCM = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    for (var i = 0; i < 3; i++) {
      valueMArr.add({"name": "$i m", "value": i});
    }

    for (var i = 0; i < 100; i++) {
      valueCMArr.add({"name": "$i cm", "value2": i});
    }
  }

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
              "Select your Height",
              style: TextStyle(
                color: TColor.primaryText,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(
              height: 25,
            ),
            SizedBox(
              height: 200,
              child: Row(
                children: [
                  Expanded(
                    child: CupertinoPicker(
                      itemExtent: 32,
                      onSelectedItemChanged: (value) {
                        selectM = value;
                        widget.didChange({
                          "m": valueMArr[selectM]["name"],
                          "cm": valueCMArr[selectCM]["name"],
                        });
                      },
                      children:
                          List<Widget>.generate(valueMArr.length, (index) {
                        var obj = valueMArr[index];

                        return Text("${obj["name"]}");
                      }),
                    ),
                  ),
                  const SizedBox(
                    width: 15,
                  ),
                  Expanded(
                    child: CupertinoPicker(
                      itemExtent: 32,
                      onSelectedItemChanged: (value) {
                        selectCM = value;
                        widget.didChange({
                          "m": valueMArr[selectM]["name"],
                          "cm": valueCMArr[selectCM]["name"],
                        });
                      },
                      children:
                          List<Widget>.generate(valueCMArr.length, (index) {
                        var obj = valueCMArr[index];

                        return Text("${obj["name"]}");
                      }),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
