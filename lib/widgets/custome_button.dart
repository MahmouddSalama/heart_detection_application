import 'package:flutter/material.dart';

import '../constants/colors.dart';
import '../constants/get_size.dart';

class CustomeButton extends StatelessWidget {
   CustomeButton({
    required this.ontab,
     required this.text,
    super.key,
  });
VoidCallback ontab;
final String text;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:ontab ,
      child: Container(
        height: 56,
        width: GetSize.getWidth(context)*.9,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: KbuttonColor,
        ),
        alignment: Alignment.center,
        child: Text(text,style: TextStyle(
          fontSize: 20,
          color: Kwhite,
        ),),
      ),
    );
  }
}
