import 'package:flutter/material.dart';
import '../../model/exhibition_summary_model.dart';

class StallCard extends StatelessWidget {

  final ClientStall stall;

  const StallCard({
    super.key,
    required this.stall,
  });

  Widget row(String title,num value){

    return Padding(
      padding: const EdgeInsets.symmetric(vertical:3),
      child: Row(
        children: [

          Expanded(child: Text(title)),

          Text(
            value.toString(),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          )

        ],
      ),
    );

  }

  @override
  Widget build(BuildContext context) {

    return Card(

      color: Colors.grey.shade100,

      margin: const EdgeInsets.only(top:12),

      child: Padding(

        padding: const EdgeInsets.all(12),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Text(
              "${stall.stallNo} - ${stall.stallName}",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            Text("Size : ${stall.stallSize}"),

            const Divider(),

            row("Deal",stall.dealAmount),
            row("Advance",stall.advancePayment),
            row("Received",stall.receivedPayment),
            row("Paid",stall.totalPaid),
            row("Remaining",stall.remainingPayment),

          ],

        ),

      ),

    );

  }

}