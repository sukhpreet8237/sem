import 'package:flutter/material.dart';
import '../../model/exhibition_summary_model.dart';

class VendorExpenseCard extends StatelessWidget {
  final VendorExpense vendorExpense;

  const VendorExpenseCard({
    super.key,
    required this.vendorExpense,
  });

  Widget buildRow(
      String title,
      num value,
      IconData icon,
      Color color,
      ) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: color),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          Text(
            value.toString(),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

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
              "Vendor Expense",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            buildRow(
              "Total Amount",
              vendorExpense.totalAmount,
              Icons.check_circle,
              Colors.green,
            ),
            buildRow(
              "Paid Amount",
              vendorExpense.paidAmount,
              Icons.check_circle,
              Colors.green,
            ),

            buildRow(
              "Pending Amount",
              vendorExpense.pendingAmount,
              Icons.pending_actions,
              Colors.red,
            ),
          ],
        ),
      ),
    );
  }
}