import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:task_indiean/presentation/pianoWidget.dart';

import 'components/counter_section.dart';


class FlutterPianoScreen extends StatefulWidget {

  @override
  _FlutterPianoScreenState createState() => _FlutterPianoScreenState();
}
class _FlutterPianoScreenState extends State<FlutterPianoScreen> {

  final AudioPlayer _audioPlayer = AudioPlayer();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final List<String> _notes = [
    'C', 'D', 'E', 'F', 'G', 'A', 'B', 'C^',
    'Db', 'Eb', 'Gb', 'Ab', 'Bb'
  ];


  final Map<String, bool> _activeNotes = {};


  @override
  void initState() {
    super.initState();
    _initializeNotes();
  }



  Future<void> _initializeNotes() async {
    final collection = _firestore.collection('pianoNotes');
    for (String note in _notes) {
      final doc = await collection.doc(note).get();
      if (!doc.exists) {
        await collection.doc(note).set({'count': 0});
      }
    }
  }




  // this function makes the note highlighted and increases the counter
  Future<void> _readNote(String note) async {

    //for highlight of the notes
    setState(() {
      _activeNotes[note] = true;
    });

    // for turning off the highlight
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _activeNotes[note] = false;
        });
      }
    });
    _audioPlayer.play(AssetSource("notes/$note.mp3"));

    final noteRef = _firestore.collection('pianoNotes').doc(note);

    try {
      final snapshot = await noteRef.get();

      if (snapshot.exists) {
        int currentCount = snapshot.data()?['count'] ?? 0;
        await noteRef.update({'count': currentCount + 1});
      } else {
        await noteRef.set({'count': 1});
      }
    } catch (e) {
      print("Error $e");
    }
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            children: [
              const SizedBox(height: 20),
              Expanded(flex: 2, child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(

                      colors: [Color(0xff191A3C),Colors.deepPurpleAccent.shade400])
                ),
                child: Center(
                    child: CounterSection(
                      firestore: _firestore,
                      notes: _notes,
                      activeNotes: _activeNotes,
                    ),),
              )
              ),
              Expanded(flex: 5, child: PianoWidget(onNotePressed: _readNote)),
            ],
          );
        },
      ),
    );
  }
}

