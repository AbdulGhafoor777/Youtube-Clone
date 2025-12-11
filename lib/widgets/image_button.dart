import 'package:flutter/material.dart';
import 'package:youtube/utils/colors.dart';

class ImageButton extends StatelessWidget {
  const ImageButton({
    super.key,
    required this.onPressed,
    required this.image,
    required this.haveColor,
  });
  final Function() onPressed;
  final String image;
  final bool haveColor;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Padding(
        padding: EdgeInsets.only(left: 4, right: 4),
        child: Container(
          height: 40,
          padding: EdgeInsets.only(top: 7.6, bottom: 7.6),
          decoration: BoxDecoration(
            color: haveColor ? softBlueGreyBackGround : null,
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          child: Image.asset('assets/icons/$image', height: 23),
        ),
      ),
    );
  }
}
