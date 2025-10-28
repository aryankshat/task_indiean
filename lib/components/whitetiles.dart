import 'package:flutter/material.dart';

class WhiteTile extends StatelessWidget {
  final String tone;
  final double position;
  final double whiteWidth;
  final VoidCallback onPressed;

  const WhiteTile({
    super.key,
    required this.tone,
    required this.position,
    required this.whiteWidth,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: position * whiteWidth,
      width: whiteWidth,
      bottom: 0,
      child: RawMaterialButton(
        fillColor: Colors.white,
        shape: const RoundedRectangleBorder(
          side: BorderSide(color: Colors.black, width: 7),
        ),
        onPressed: onPressed,
      ),
    );
  }
}
