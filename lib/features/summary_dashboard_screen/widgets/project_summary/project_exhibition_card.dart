import 'package:flutter/material.dart';

import '../../model/project_summary_model.dart';

class ProjectExhibitionCard extends StatelessWidget {
  final ProjectExhibitions exhibitions;

  const ProjectExhibitionCard({
    super.key,
    required this.exhibitions,
  });

  // ============================================================
  // FORMAT DATE
  // ============================================================

  String formatDate(String value) {
    if (value.isEmpty) {
      return "-";
    }

    try {
      final date = DateTime.parse(value).toLocal();

      return "${date.day.toString().padLeft(2, '0')}/"
          "${date.month.toString().padLeft(2, '0')}/"
          "${date.year}";
    } catch (_) {
      return value;
    }
  }

  // ============================================================
  // EXHIBITION CARD
  // ============================================================

  Widget exhibitionTile({
    required ProjectExhibition exhibition,
    required Color color,
    required String status,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: 10,
      ),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: color.withOpacity(.04),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(.15),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ====================================================
          // NAME + STATUS
          // ====================================================

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withOpacity(.10),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.festival_outlined,
                  color: color,
                  size: 21,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Text(
                  exhibition.name.isEmpty
                      ? "Unknown Exhibition"
                      : exhibition.name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: color.withOpacity(.10),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ),
            ],
          ),

          // ====================================================
          // VENUE
          // ====================================================

          if (exhibition.venue.isNotEmpty) ...[
            const SizedBox(height: 12),

            detailRow(
              icon: Icons.location_on_outlined,
              text: exhibition.venue,
            ),
          ],

          // ====================================================
          // CITY + STATE
          // ====================================================

          if (exhibition.city.isNotEmpty ||
              exhibition.state.isNotEmpty) ...[
            const SizedBox(height: 7),

            detailRow(
              icon: Icons.location_city_outlined,
              text: [
                exhibition.city,
                exhibition.state,
              ].where((e) => e.isNotEmpty).join(", "),
            ),
          ],

          const SizedBox(height: 12),

          // ====================================================
          // DATES
          // ====================================================

          Row(
            children: [
              Expanded(
                child: dateBox(
                  title: "Start Date",
                  value: formatDate(
                    exhibition.startDate,
                  ),
                  icon: Icons.play_circle_outline,
                  color: Colors.green,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: dateBox(
                  title: "End Date",
                  value: formatDate(
                    exhibition.endDate,
                  ),
                  icon: Icons.stop_circle_outlined,
                  color: Colors.red,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // DETAIL ROW
  // ============================================================

  Widget detailRow({
    required IconData icon,
    required String text,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 16,
          color: Colors.blueGrey,
        ),

        const SizedBox(width: 7),

        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black54,
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // DATE BOX
  // ============================================================

  Widget dateBox({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withOpacity(.06),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 18,
            color: color,
          ),

          const SizedBox(width: 7),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 2),

                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    value,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SECTION
  // ============================================================

  Widget section({
    required String title,
    required List<ProjectExhibition> items,
    required IconData icon,
    required Color color,
    required String status,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        top: 14,
      ),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.grey.withOpacity(.20),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ====================================================
          // SECTION HEADER
          // ====================================================

          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: color.withOpacity(.10),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 20,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: color.withOpacity(.10),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  items.length.toString(),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // ====================================================
          // EMPTY
          // ====================================================

          if (items.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 16,
              ),
              child: Center(
                child: Text(
                  "No ${title.toLowerCase()}",
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ),
            )

          // ====================================================
          // LIST
          // ====================================================

          else
            ...items.map(
                  (exhibition) => exhibitionTile(
                exhibition: exhibition,
                color: color,
                status: status,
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
    final total =
        exhibitions.started.length +
            exhibitions.active.length +
            exhibitions.ended.length;

    return Card(
      margin: const EdgeInsets.only(
        bottom: 16,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ==================================================
            // MAIN HEADER
            // ==================================================

            Row(
              children: [
                const Icon(
                  Icons.festival_outlined,
                  color: Colors.indigo,
                ),

                const SizedBox(width: 8),

                const Expanded(
                  child: Text(
                    "Exhibitions",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.indigo.withOpacity(.10),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    "$total",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    ),
                  ),
                ),
              ],
            ),

            // ==================================================
            // STARTED
            // ==================================================

            section(
              title: "Started This Month",
              items: exhibitions.started,
              icon: Icons.play_circle_outline,
              color: Colors.blue,
              status: "Started",
            ),

            // ==================================================
            // ACTIVE
            // ==================================================

            section(
              title: "Active",
              items: exhibitions.active,
              icon: Icons.timelapse_outlined,
              color: Colors.green,
              status: "Active",
            ),

            // ==================================================
            // ENDED
            // ==================================================

            section(
              title: "Ended This Month",
              items: exhibitions.ended,
              icon: Icons.stop_circle_outlined,
              color: Colors.red,
              status: "Ended",
            ),
          ],
        ),
      ),
    );
  }
}