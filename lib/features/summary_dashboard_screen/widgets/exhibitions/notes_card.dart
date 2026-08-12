import 'package:flutter/material.dart';

class NotesCard extends StatelessWidget {
  final List<String> notes;

  const NotesCard({
    super.key,
    required this.notes,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Notes",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 16),

            if (notes.isEmpty)
              const Text("No notes available")
            else
              ...notes.map(
                    (note) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      const Text(
                        "• ",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Expanded(
                        child: Text(note),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}