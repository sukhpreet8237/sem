import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../model/exhibition_summary_model.dart';

class ExhibitionOverviewCard extends StatelessWidget {
  final ExhibitionInfo exhibition;

  const ExhibitionOverviewCard({
    super.key,
    required this.exhibition,
  });

  @override
  Widget build(BuildContext context) {
    final start = DateTime.parse(exhibition.startDate ?? "").toLocal();
    final end = DateTime.parse(exhibition.endDate ?? "").toLocal();

    final duration = end.difference(start).inDays + 1;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.blue.shade50,
      ),
      child: Column(
        children: [

          Row(
            children: [

              Expanded(
                child: _buildItem(
                  Icons.calendar_today,
                  "Start",
                  DateFormat("dd MMM").format(start),
                ),
              ),

              Expanded(
                child: _buildItem(
                  Icons.event,
                  "End",
                  DateFormat("dd MMM").format(end),
                ),
              ),

              Expanded(
                child: _buildItem(
                  Icons.timelapse,
                  "Duration",
                  "$duration Days",
                ),
              ),

            ],
          ),

        ],
      ),
    );
  }

  Widget _buildItem(
      IconData icon,
      String title,
      String value,
      ) {
    return Column(
      children: [

        Icon(icon),

        const SizedBox(height: 10),

        Text(
          title,
          style: const TextStyle(
            color: Colors.grey,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

      ],
    );
  }
}