import 'package:flutter/material.dart';

class ProjectHighlightsCard extends StatelessWidget {
  final List<String> highlights;

  const ProjectHighlightsCard({
    super.key,
    required this.highlights,
  });

  // ============================================================
  // SINGLE HIGHLIGHT
  // ============================================================

  Widget highlightTile({
    required String text,
    required int index,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: 10,
      ),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.amber.withOpacity(.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.amber.withOpacity(.20),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ====================================================
          // NUMBER / ICON
          // ====================================================

          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: Colors.amber.withOpacity(.15),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                "${index + 1}",
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),
            ),
          ),

          const SizedBox(width: 11),

          // ====================================================
          // HIGHLIGHT TEXT
          // ====================================================

          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(
                top: 6,
              ),
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 13,
                  height: 1.4,
                  color: Colors.black87,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(
        bottom: 16,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            // ==================================================
            // HEADER
            // ==================================================

            Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: Colors.amber.withOpacity(.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.auto_awesome_outlined,
                    color: Colors.orange,
                    size: 22,
                  ),
                ),

                const SizedBox(width: 10),

                const Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Highlights",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 2),

                      Text(
                        "Monthly project highlights",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),

                // =================================================
                // COUNT
                // =================================================

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.amber.withOpacity(.15),
                    borderRadius:
                    BorderRadius.circular(20),
                  ),
                  child: Text(
                    highlights.length.toString(),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ==================================================
            // EMPTY
            // ==================================================

            if (highlights.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 24,
                ),
                child: Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: 42,
                        color: Colors.grey,
                      ),

                      SizedBox(height: 10),

                      Text(
                        "No highlights available",
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              )

            // ==================================================
            // HIGHLIGHT LIST
            // ==================================================

            else
              ...List.generate(
                highlights.length,
                    (index) {
                  final highlight =
                  highlights[index];

                  return highlightTile(
                    text: highlight,
                    index: index,
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}