import 'package:flutter/material.dart';

class FavoriteIcon extends StatefulWidget {
  @override
  _FavoriteIconState createState() => _FavoriteIconState();
}

class _FavoriteIconState extends State<FavoriteIcon> {
  bool isFavorite = false; // Initially not favorited

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        setState(() {
          isFavorite = !isFavorite; // Toggle the favorite state
        });
      },
      child: SizedBox(
        width: 40,
        child: Image.asset(
          "assets/img/fav_white.png",
          width: 25,
          height: 25,
          color: isFavorite ? Colors.red : null, // Apply red color when favorited
        ),
      ),
    );
  }
}
