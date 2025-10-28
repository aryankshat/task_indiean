import 'package:flutter/material.dart';
import 'package:task_indiean/components/whitetiles.dart';
import '../components/blacktiles.dart';


class PianoWidget extends StatelessWidget {
  final Function(String) onNotePressed;

  const PianoWidget({super.key, required this.onNotePressed});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double whiteWidth = constraints.maxWidth / 8;
        double pianoHeight = constraints.maxHeight * 0.6;

        return SizedBox(
          height: pianoHeight,
          width: constraints.maxWidth,
          child: Stack(
            children: [
              WhiteTile(tone: 'C', position: 0, whiteWidth: whiteWidth, onPressed: () => onNotePressed('C')),
              WhiteTile(tone: 'D', position: 1, whiteWidth: whiteWidth, onPressed: () => onNotePressed('D')),
              WhiteTile(tone: 'E', position: 2, whiteWidth: whiteWidth, onPressed: () => onNotePressed('E')),
              WhiteTile(tone: 'F', position: 3, whiteWidth: whiteWidth, onPressed: () => onNotePressed('F')),
              WhiteTile(tone: 'G', position: 4, whiteWidth: whiteWidth, onPressed: () => onNotePressed('G')),
              WhiteTile(tone: 'A', position: 5, whiteWidth: whiteWidth, onPressed: () => onNotePressed('A')),
              WhiteTile(tone: 'B', position: 6, whiteWidth: whiteWidth, onPressed: () => onNotePressed('B')),
              WhiteTile(tone: 'C^', position: 7, whiteWidth: whiteWidth, onPressed: () => onNotePressed('C^')),
              blackTile(tone: 'Db', position: 1, whiteWidth: whiteWidth, height: pianoHeight / 1.2, onPressed: () => onNotePressed('Db')),
              blackTile(tone: 'Eb', position: 2, whiteWidth: whiteWidth, height: pianoHeight / 1.2, onPressed: () => onNotePressed('Eb')),
              blackTile(tone: 'Gb', position: 4, whiteWidth: whiteWidth, height: pianoHeight / 1.2, onPressed: () => onNotePressed('Gb')),
              blackTile(tone: 'Ab', position: 5, whiteWidth: whiteWidth, height: pianoHeight / 1.2, onPressed: () => onNotePressed('Ab')),
              blackTile(tone: 'Bb', position: 6, whiteWidth: whiteWidth, height: pianoHeight / 1.2, onPressed: () => onNotePressed('Bb')),
            ],
          ),
        );
      },
    );
  }
}

