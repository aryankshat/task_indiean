import 'package:flutter/material.dart';

class blackTile extends StatelessWidget{

  final String tone;
  final double position;
  final double whiteWidth;
  final double height;
  final VoidCallback onPressed;

  blackTile({ required this.tone, required this.position, required this.whiteWidth, required this.height, required this.onPressed});


  @override
  Widget build(BuildContext context) {
    double blackWidth = whiteWidth * 0.57;
    return Positioned(
      top: 0,
      left: position * whiteWidth - blackWidth / 2,
      width: blackWidth,
      height: height,
      child: RawMaterialButton(
        fillColor: Colors.black87.withOpacity(1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: Colors.black87, width: 1),
        ),
        onPressed: () => onPressed,
      ),
    );
  }

}