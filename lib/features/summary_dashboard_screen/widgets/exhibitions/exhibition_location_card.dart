import 'package:flutter/material.dart';
import '../../model/exhibition_summary_model.dart';
import '../common/info_row.dart';

class ExhibitionLocationCard extends StatelessWidget {
  final ExhibitionInfo exhibition;

  const ExhibitionLocationCard({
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
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Location",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 20),
            InfoRow(
              icon: Icons.public,
              title: "Country",
              value: exhibition.country,
            ),
            InfoRow(
              icon: Icons.map,
              title: "State",
              value: exhibition.state,
            ),
            InfoRow(
              icon: Icons.location_city,
              title: "City",
              value: exhibition.city,
            ),
          ],
        ),
      ),
    );
  }
}