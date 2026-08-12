import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../model/exhibition_summary_model.dart';
import '../common/info_row.dart';

class ExhibitionDateCard extends StatelessWidget {
  final ExhibitionInfo exhibition;

  const ExhibitionDateCard({
    super.key,
    required this.exhibition,
  });

  String formatDate(String date) {
    return DateFormat('dd MMM yyyy').format(DateTime.parse(date).toLocal());
  }

  String getDuration() {
    final start = DateTime.parse(exhibition.startDate ?? "").toLocal();
    final end = DateTime.parse(exhibition.endDate ?? "").toLocal();
    return "${end.difference(start).inDays + 1} Days";
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Date Information",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 20),
            InfoRow(
              icon: Icons.calendar_today,
              title: "Start Date",
              value: formatDate(exhibition.startDate ?? ""),
            ),
            InfoRow(
              icon: Icons.event,
              title: "End Date",
              value: formatDate(exhibition.endDate ?? ""),
            ),
            InfoRow(
              icon: Icons.timelapse,
              title: "Duration",
              value: getDuration(),
            ),
          ],
        ),
      ),
    );
  }
}