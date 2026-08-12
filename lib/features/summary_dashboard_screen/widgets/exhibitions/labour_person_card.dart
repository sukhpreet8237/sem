import 'package:flutter/material.dart';
import '../../model/exhibition_summary_model.dart';

class LabourPersonCard extends StatelessWidget {
  final LabourPerson person;

  const LabourPersonCard({
    super.key,
    required this.person,
  });

  Widget row(String title, num value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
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

            Text(
              person.name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Divider(),

            row("Expense Amount", person.expenseAmount),
            row("Deal Amount", person.dealAmount),
            row("Pending Amount", person.pendingAmount),

            const SizedBox(height: 16),


            const Text(
              "Expense Purposes",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            ...person.expensePurposes.map(
                  (purpose) => ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text(purpose.purpose),
                trailing: Text(
                  purpose.amount.toString(),
                ),
              ),
            ),

            const Divider(),

            const Text(
              "Deal Purposes",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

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

            // const Text(
            //   "Purposes",
            //   style: TextStyle(
            //     fontWeight: FontWeight.bold,
            //   ),
            // ),
            //
            // const SizedBox(height: 8),
            //
            // ...person.purposes.map(
            //       (purpose) => ListTile(
            //     dense: true,
            //     contentPadding: EdgeInsets.zero,
            //     title: Text(purpose.purpose),
            //     trailing: Text(
            //       purpose.amount.toString(),
            //     ),
            //   ),
            // ),

          ],
        ),
      ),
    );
  }
}