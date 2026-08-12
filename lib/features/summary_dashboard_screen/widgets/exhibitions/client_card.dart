import 'package:flutter/material.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/stall_cards.dart';
import '../../model/exhibition_summary_model.dart';

class ClientCard extends StatelessWidget {

  final ClientData client;

  const ClientCard({
    super.key,
    required this.client,
  });

  Widget amountRow(String title,num value){

    return Padding(
      padding: const EdgeInsets.symmetric(vertical:4),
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

      margin: const EdgeInsets.only(bottom:16),

      child: Padding(

        padding: const EdgeInsets.all(16),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Text(
              client.name,
              style: const TextStyle(
                fontSize:18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height:4),

            Text(client.company),

            Text(client.phone),

            const Divider(height:24),

            amountRow(
              "Deal Amount",
              client.totalDealAmount,
            ),

            amountRow(
              "Paid",
              client.totalPaid,
            ),

            amountRow(
              "Remaining",
              client.totalRemaining,
            ),

            const SizedBox(height:16),

            const Text(
              "Stalls",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            ...client.stalls.map(
                  (stall)=>StallCard(
                stall: stall,
              ),
            ),

          ],

        ),

      ),

    );

  }

}