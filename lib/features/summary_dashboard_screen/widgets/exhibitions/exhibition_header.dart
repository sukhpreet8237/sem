import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../model/exhibition_summary_model.dart';

class ExhibitionHeader extends StatelessWidget {
  final ExhibitionInfo exhibition;

  const ExhibitionHeader({
    super.key,
    required this.exhibition,
  });

  String formatDate(String date) {
    return DateFormat("dd MMM yyyy").format(DateTime.parse(date).toLocal());
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [
            Color(0xff1A2B3C),
            Color(0xff2C4A62),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        children: [

          Container(
            height: 80,
            width: 80,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.15),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.corporate_fare,
              size: 42,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 20),

          Text(
            exhibition.name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            "Exhibition Summary",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 15,
            ),
          ),

          const SizedBox(height: 24),

          Row(
            children: [

              const Icon(
                Icons.location_on,
                color: Colors.white70,
                size: 18,
              ),

              const SizedBox(width: 8),

              Expanded(
                child: Text(
                  exhibition.venue,
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Row(
            children: [

              const Icon(
                Icons.calendar_month,
                color: Colors.white70,
                size: 18,
              ),

              const SizedBox(width: 8),

              Expanded(
                child: Text(
                  "${formatDate(exhibition.startDate ?? "")} - ${formatDate(exhibition.endDate ?? "")}",
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}