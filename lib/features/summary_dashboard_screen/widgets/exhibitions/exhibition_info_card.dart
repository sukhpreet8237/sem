import 'package:flutter/material.dart';
import '../../model/exhibition_summary_model.dart';
import '../common/info_row.dart';

class ExhibitionInfoCard extends StatelessWidget {
  final ExhibitionInfo exhibition;

  const ExhibitionInfoCard({
    super.key,
    required this.exhibition,
  });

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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Basic Information",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            InfoRow(
              icon: Icons.business,
              title: "Exhibition Name",
              value: exhibition.name,
            ),

            InfoRow(
              icon: Icons.person,
              title: "Organizer",
              value: exhibition.organiser,
            ),

            InfoRow(
              icon: Icons.location_on,
              title: "Venue",
              value: exhibition.venue,
            ),

          ],
        ),
      ),
    );
  }
}