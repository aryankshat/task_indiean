import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CounterSection extends StatelessWidget {
  final FirebaseFirestore firestore;
  final List<String> notes;
  final Map<String, bool> activeNotes;

  const CounterSection({
    super.key,
    required this.firestore,
    required this.notes,
    required this.activeNotes,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: firestore.collection('pianoNotes').snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final Map<String, int> noteCounts = {};
        for (var doc in snapshot.data!.docs) {
          noteCounts[doc.id] = (doc['count'] ?? 0) as int;
        }

        return Padding(
          padding: const EdgeInsets.all(5.0),
          child: Wrap(
            spacing: 3,
            runSpacing: 4,
            children: notes.map((note) {
              int count = noteCounts[note] ?? 0;
              bool isActive = activeNotes[note] ?? false;

              return AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOut,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isActive
                      ? Colors.greenAccent.withOpacity(0.5)
                      : const Color(0xff7878FF),
                  borderRadius: BorderRadius.circular(60),
                  boxShadow: isActive
                      ? [const BoxShadow(color: Colors.greenAccent, blurRadius: 10)]
                      : [],
                ),
                child: Text(
                  '$note: $count',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
