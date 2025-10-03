import 'package:flutter/material.dart';
import 'package:FitnessVIP/common/color_extension.dart';
import 'package:firebase_storage/firebase_storage.dart';

class HealthTipRow extends StatelessWidget {
  final Map<String, dynamic> obj;
  final VoidCallback onPressed;
  final int index;

  const HealthTipRow({Key? key, required this.obj, required this.onPressed, required this.index})
      : super(key: key);

  Future<List<String>> _getImageUrls() async {
    List<String> imageUrls = [];
    String fileName = 'tip${index + 1}.jpg';

    Reference ref = FirebaseStorage.instance.ref().child(fileName);
    String url = await ref.getDownloadURL();
    imageUrls.add(url);
    return imageUrls;
  }


  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onPressed,
      child: Container(
        decoration: BoxDecoration(
            color: TColor.txtBG,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 2)]),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                top: 50,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AspectRatio(
                  aspectRatio: 2 / 1,
                  child: FutureBuilder(
                    future: _getImageUrls(),
                    builder: (BuildContext context, AsyncSnapshot<List<String>> snapshot) {
                      if (snapshot.connectionState == ConnectionState.done && snapshot.hasData) {
                        return PageView.builder(
                          itemCount: snapshot.data!.length,
                          itemBuilder: (context, index) {
                            return Image.network(
                              snapshot.data![index],
                              width: double.maxFinite,
                              height: double.maxFinite,
                              fit: BoxFit.cover,
                            );
                          },
                        );
                      } else {
                        return const CircularProgressIndicator();
                      }
                    },
                  ),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              decoration: BoxDecoration(
                  color: TColor.txtBG,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 1)
                  ]),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    obj["title"],
                    style: TextStyle(
                      color: TColor.primaryText,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    obj["subtitle"],
                    style: TextStyle(
                      color: TColor.primaryText,
                      fontSize: 10,
                      fontWeight: FontWeight.w300,
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}