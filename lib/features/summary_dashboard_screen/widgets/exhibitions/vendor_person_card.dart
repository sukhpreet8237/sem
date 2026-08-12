
import 'package:flutter/material.dart';
import '../../model/exhibition_summary_model.dart';

class VendorPersonCard extends StatelessWidget {
  final VendorPerson person;

  const VendorPersonCard({
    super.key,
    required this.person,
  });

  Widget amountRow(String title, num value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(title),
          ),
          Text(
            value.toString(),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              children: [

                const CircleAvatar(
                  child: Icon(Icons.store),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Text(
                    person.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const Divider(height: 24),

            amountRow(
              "Total Amount",
              person.totalAmount,
            ),

            amountRow(
              "Paid Amount",
              person.paidAmount,
            ),

            amountRow(
              "Pending Amount",
              person.pendingAmount,
            ),

            const SizedBox(height: 16),

            const Text(
              "Purpose Breakdown",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            if (person.purposes.isEmpty)
              const Text("No purposes available")
            else
              ...person.purposes.map(
                    (purpose) => ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  title: Text(purpose.purpose),
                  trailing: Text(
                    purpose.amount.toString(),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}