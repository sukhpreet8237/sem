// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/model/client_exhibition_model.dart';
// import 'package:sem_group_new/features/auth/viewmodel/client_viemodel.dart';
// import 'package:intl/intl.dart';
//
// class ClientExhibitionsScreen extends ConsumerWidget {
//
//   final String clientId;
//   final String? exhibitionId;
//
//
//
//   String formatDate(DateTime date) {
//     return DateFormat("dd MMM yyyy").format(date);
//   }
//
//   const ClientExhibitionsScreen({
//     super.key,
//     required this.clientId,
//     this.exhibitionId,
//   });
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//
//     print("CLIENT ID = $clientId");
//
//     final exhibitions = ref.watch(clientExhibitionsProvider(clientId));
//
//     final summary = ref.watch(clientSummaryProvider(clientId));
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Exhibitions"),
//       ),
//       body: exhibitions.when(
//         loading: () => const Center(
//           child: CircularProgressIndicator(),
//         ),
//
//         error: (e, _) => Center(
//           child: Text(e.toString()),
//         ),
//
//         data: (list) {
//
//           /// Filter only once
//           List<ClientExhibition> data = list;
//
//           if (exhibitionId != null) {
//             data = list.where(
//                   (e) => e.exhibition.id == exhibitionId,
//             ).toList();
//           }
//
//           if (data.isEmpty) {
//             return const Center(
//               child: Text("No Exhibition Found"),
//             );
//           }
//
//           return ListView.builder(
//             padding: const EdgeInsets.all(16),
//             itemCount: data.length,
//             itemBuilder: (_, index) {
//
//               final item = data[index];
//
//               return Container(
//                 margin: const EdgeInsets.only(bottom: 18),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(18),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(.06),
//                       blurRadius: 10,
//                       offset: const Offset(0, 5),
//                     ),
//                   ],
//                 ),
//                 child: Column(
//                   children: [
//
//                     /// HEADER
//                     Container(
//                       padding: const EdgeInsets.all(16),
//                       decoration: const BoxDecoration(
//                         color: Colors.indigo,
//                         borderRadius: BorderRadius.vertical(
//                           top: Radius.circular(18),
//                         ),
//                       ),
//                       child: Row(
//                         children: [
//
//                           const CircleAvatar(
//                             radius: 24,
//                             backgroundColor: Colors.white,
//                             child: Icon(
//                               Icons.store,
//                               color: Colors.indigo,
//                             ),
//                           ),
//
//                           const SizedBox(width: 14),
//
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//
//                                 Text(
//                                   item.exhibition.name,
//                                   style: const TextStyle(
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 18,
//                                   ),
//                                 ),
//
//                                 const SizedBox(height: 5),
//
//                                 Row(
//                                   children: [
//
//                                     const Icon(
//                                       Icons.location_on,
//                                       color: Colors.white70,
//                                       size: 16,
//                                     ),
//
//                                     const SizedBox(width: 4),
//
//                                     Expanded(
//                                       child: Text(
//                                         item.exhibition.venue,
//                                         style: const TextStyle(
//                                           color: Colors.white70,
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     /// DATE
//                     Padding(
//                       padding: const EdgeInsets.fromLTRB(
//                         16,
//                         12,
//                         16,
//                         0,
//                       ),
//                       child: Row(
//                         children: [
//
//                           const Icon(
//                             Icons.calendar_month,
//                             size: 18,
//                             color: Colors.grey,
//                           ),
//
//                           const SizedBox(width: 8),
//
//                           Text(
//                             "${formatDate(item.exhibition.startDate)} - ${formatDate(item.exhibition.endDate)}",
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     /// TOTALS
//                     Padding(
//                       padding: const EdgeInsets.all(16),
//                       child: Row(
//                         children: [
//
//                           Expanded(
//                             child: _moneyCard(
//                               "Total Deal",
//                               item.totalDealAmount,
//                               Colors.blue,
//                             ),
//                           ),
//
//                           const SizedBox(width: 10),
//
//                           Expanded(
//                             child: _moneyCard(
//                               "Total Paid",
//                               item.totalPaid,
//                               Colors.green,
//                             ),
//                           ),
//
//                           const SizedBox(width: 10),
//
//                           Expanded(
//                             child: _moneyCard(
//                               "Remaining",
//                               item.totalRemaining,
//                               Colors.red,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     /// STALLS
//                     ...item.stalls.map(
//                           (stall) => Padding(
//                         padding: const EdgeInsets.fromLTRB(
//                           16,
//                           0,
//                           16,
//                           16,
//                         ),
//                         child: Container(
//                           padding: const EdgeInsets.all(14),
//                           decoration: BoxDecoration(
//                             color: Colors.indigo.withOpacity(.05),
//                             borderRadius: BorderRadius.circular(12),
//                             border: Border.all(
//                               color: Colors.indigo.withOpacity(.2),
//                             ),
//                           ),
//                           child: Column(
//                             children: [
//
//                               _detailRow(
//                                 Icons.badge,
//                                 "Stall No",
//                                 stall.stallNo,
//                               ),
//
//                               _detailRow(
//                                 Icons.business,
//                                 "Stall Name",
//                                 stall.stallName,
//                               ),
//
//                               _detailRow(
//                                 Icons.square_foot,
//                                 "Stall Size",
//                                 stall.stallSize,
//                               ),
//
//                               const Divider(height: 24),
//
//                               Row(
//                                 children: [
//
//                                   Expanded(
//                                     child: _moneyCard(
//                                       "Deal",
//                                       stall.dealAmount,
//                                       Colors.blue,
//                                     ),
//                                   ),
//
//                                   const SizedBox(width: 10),
//
//                                   Expanded(
//                                     child: _moneyCard(
//                                       "Advance",
//                                       stall.advancePayment,
//                                       Colors.orange,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//
//                               const SizedBox(height: 10),
//
//                               Row(
//                                 children: [
//
//                                   Expanded(
//                                     child: _moneyCard(
//                                       "Received",
//                                       stall.receivedPayment,
//                                       Colors.green,
//                                     ),
//                                   ),
//
//                                   const SizedBox(width: 10),
//
//                                   Expanded(
//                                     child: _moneyCard(
//                                       "Remaining",
//                                       stall.remainingPayment,
//                                       Colors.red,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
//
// Widget _detailRow(
//     IconData icon,
//     String title,
//     String value,
//     ) {
//   return Padding(
//     padding: const EdgeInsets.symmetric(vertical: 6),
//     child: Row(
//       children: [
//
//         Icon(
//           icon,
//           color: Colors.indigo,
//           size: 20,
//         ),
//
//         const SizedBox(width: 10),
//
//         Expanded(
//           child: Text(
//             title,
//             style: const TextStyle(
//               color: Colors.grey,
//             ),
//           ),
//         ),
//
//         Text(
//           value,
//           style: const TextStyle(
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ],
//     ),
//   );
// }
//
// Widget _moneyCard(
//     String title,
//     double amount,
//     Color color,
//     ) {
//   return Container(
//     padding: const EdgeInsets.all(12),
//     decoration: BoxDecoration(
//       color: color.withOpacity(.1),
//       borderRadius: BorderRadius.circular(12),
//     ),
//     child: Column(
//       children: [
//
//         Text(
//           title,
//           style: TextStyle(
//             color: color,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//
//         const SizedBox(height: 6),
//
//         Text(
//           "₹${amount.toStringAsFixed(0)}",
//           style: TextStyle(
//             color: color,
//             fontWeight: FontWeight.bold,
//             fontSize: 16,
//           ),
//         ),
//       ],
//     ),
//   );
// }












import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/client_exhibition_model.dart';
import 'package:sem_group_new/features/auth/view/edit_stall_sheet.dart';
import 'package:sem_group_new/features/auth/view/update_deal_sheet.dart';
import 'package:sem_group_new/features/auth/view/update_received_sheet.dart';
import 'package:sem_group_new/features/auth/viewmodel/client_viemodel.dart';
import 'package:intl/intl.dart';

class ClientExhibitionsScreen extends ConsumerWidget {

  final String clientId;
  final String? exhibitionId;



  String formatDate(DateTime date) {
    return DateFormat("dd MMM yyyy").format(date);
  }

  const ClientExhibitionsScreen({
    super.key,
    required this.clientId,
    this.exhibitionId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    print("CLIENT ID = $clientId");

    final exhibitions = ref.watch(clientExhibitionsProvider(clientId));

    final summary = exhibitionId == null ? ref.watch(clientSummaryProvider(clientId)) : null;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Client Exhibitions"),
      ),
      body: exhibitions.when(
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),

        error: (e, _) => Center(
          child: Text(e.toString()),
        ),

        data: (list) {

          /// Filter only once
          List<ClientExhibition> data = list;

          if (exhibitionId != null) {
            data = list.where(
                  (e) => e.exhibition.id == exhibitionId,
            ).toList();
          }

          if (data.isEmpty) {
            return const Center(
              child: Text("No Exhibition Found"),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(clientExhibitionsProvider(clientId));
              ref.invalidate(clientSummaryProvider(clientId));
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [

                if (exhibitionId == null && summary != null)
                  summary.when(

            loading: () => const Padding(
              padding: EdgeInsets.only(bottom: 20),
              child: Center(
                child: CircularProgressIndicator(),
              ),
            ),

            error: (_, __) => const SizedBox(),

            data: (s) => Container(
              margin: const EdgeInsets.only(bottom: 20),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.indigo,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    "Client Summary",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 16),

                  _summaryRow(
                    "Client",
                    s.client.name ?? "",
                  ),

                  _summaryRow(
                    "Company",
                    s.client.company,
                  ),

                  _summaryRow(
                    "Phone",
                    s.client.phone,
                  ),

                  const Divider(
                    color: Colors.white54,
                  ),

                  _summaryMoney(
                    "Total Exhibitions",
                    s.grandTotals.totalExhibitions.toDouble(),
                    showRupee: false,
                  ),

                  _summaryMoney(
                    "Total Stalls",
                    s.grandTotals.totalStalls.toDouble(),
                    showRupee: false,
                  ),

                  _summaryMoney(
                    "Deal Amount",
                    s.grandTotals.totalDealAmount,
                  ),

                  _summaryMoney(
                    "Paid",
                    s.grandTotals.totalPaid,
                  ),

                  _summaryMoney(
                    "Remaining",
                    s.grandTotals.totalRemaining,
                  ),
                ],
              ),
            ),
          ),

          ...data.map((item) {

          return Container(

          margin: const EdgeInsets.only(bottom: 18),

          decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
          BoxShadow(
          color: Colors.black.withOpacity(.06),
          blurRadius: 10,
          offset: const Offset(0, 5),
          ),
          ],
          ),

          child: Column(

          children: [

                    /// HEADER
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        color: Colors.indigo,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(18),
                        ),
                      ),
                      child: Row(
                        children: [

                          const CircleAvatar(
                            radius: 24,
                            backgroundColor: Colors.white,
                            child: Icon(
                              Icons.store,
                              color: Colors.indigo,
                            ),
                          ),

                          const SizedBox(width: 14),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                Text(
                                  item.exhibition.name,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Row(
                                  children: [

                                    const Icon(
                                      Icons.location_on,
                                      color: Colors.white70,
                                      size: 16,
                                    ),

                                    const SizedBox(width: 4),

                                    Expanded(
                                      child: Text(
                                        item.exhibition.venue,
                                        style: const TextStyle(
                                          color: Colors.white70,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// DATE
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        16,
                        12,
                        16,
                        0,
                      ),
                      child: Row(
                        children: [

                          const Icon(
                            Icons.calendar_month,
                            size: 18,
                            color: Colors.grey,
                          ),

                          const SizedBox(width: 8),

                          Text(
                            "${formatDate(item.exhibition.startDate)} - ${formatDate(item.exhibition.endDate)}",
                          ),
                        ],
                      ),
                    ),

                    /// TOTALS
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [

                          Expanded(
                            child: _moneyCard(
                              "Total Deal",
                              item.totalDealAmount,
                              Colors.blue,
                            ),
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: _moneyCard(
                              "Total Paid",
                              item.totalPaid,
                              Colors.green,
                            ),
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: _moneyCard(
                              "Remaining",
                              item.totalRemaining,
                              Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// STALLS
                    ...item.stalls.map(
                          (stall) => Padding(
                        padding: const EdgeInsets.fromLTRB(
                          16,
                          0,
                          16,
                          16,
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.indigo.withOpacity(.05),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.indigo.withOpacity(.2),
                            ),
                          ),
                          child: Column(
                            children: [

                              _detailRow(
                                Icons.badge,
                                "Stall No",
                                stall.stallNo,
                              ),

                              _detailRow(
                                Icons.business,
                                "Stall Name",
                                stall.stallName,
                              ),

                              _detailRow(
                                Icons.square_foot,
                                "Stall Size",
                                stall.stallSize,
                              ),

                              const Divider(height: 24),

                              Row(
                                children: [

                                  Expanded(
                                    child: _moneyCard(
                                      "Deal",
                                      stall.dealAmount,
                                      Colors.blue,
                                    ),
                                  ),

                                  const SizedBox(width: 10),

                                  Expanded(
                                    child: _moneyCard(
                                      "Advance",
                                      stall.advancePayment,
                                      Colors.orange,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 10),

                              Row(
                                children: [

                                  Expanded(
                                    child: _moneyCard(
                                      "Received",
                                      stall.receivedPayment,
                                      Colors.green,
                                    ),
                                  ),

                                  const SizedBox(width: 10),

                                  Expanded(
                                    child: _moneyCard(
                                      "Remaining",
                                      stall.remainingPayment,
                                      Colors.red,
                                    ),
                                  ),
                                ],
                              ),

                              Row(
                                children: [

                                  Expanded(
                                    child: _moneyCard(
                                      "Received",
                                      stall.receivedPayment,
                                      Colors.green,
                                    ),
                                  ),

                                  const SizedBox(width: 10),

                                  Expanded(
                                    child: _moneyCard(
                                      "Remaining",
                                      stall.remainingPayment,
                                      Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),

                              /// Edit Stall
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () async {

                                    await showModalBottomSheet(
                                      context: context,
                                      isScrollControlled: true,
                                      builder: (_) => EditStallSheet(
                                        clientId: clientId,
                                        exhibitionId: item.exhibition.id,
                                        stall: stall,
                                      ),
                                    );

                                    ref.invalidate(
                                      clientExhibitionsProvider(clientId),
                                    );
                                  },
                                  child: const Text("Edit Stall"),
                                ),
                              ),

                              const SizedBox(height: 10),

                              Row(
                                children: [

                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () async {

                                        await showModalBottomSheet(
                                          context: context,
                                          isScrollControlled: true,
                                          builder: (_) => UpdateDealSheet(
                                            clientId: clientId,
                                            exhibitionId: item.exhibition.id,
                                            stall: stall,
                                          ),
                                        );

                                        ref.invalidate(
                                          clientExhibitionsProvider(clientId),
                                        );
                                      },
                                      child: const Text("Update Deal"),
                                    ),
                                  ),

                                  const SizedBox(width: 10),

                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () async {

                                        await showModalBottomSheet(
                                          context: context,
                                          isScrollControlled: true,
                                          builder: (_) => UpdateReceivedSheet(
                                            clientId: clientId,
                                            exhibitionId: item.exhibition.id,
                                            stall: stall,
                                          ),
                                        );

                                        ref.invalidate(
                                          clientExhibitionsProvider(clientId),
                                        );
                                      },
                                      child: const Text("Update Received"),
                                    ),
                                  ),

                                ],
                              ),

                            ],
                          ),
                        ),



                      ),


                    ),


                  ],
                ),
              );
            },
          )]),
          );
        },
      ),
    );
  }
}

Widget _detailRow(
    IconData icon,
    String title,
    String value,
    ) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      children: [

        Icon(
          icon,
          color: Colors.indigo,
          size: 20,
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.grey,
            ),
          ),
        ),

        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
}

Widget _moneyCard(
    String title,
    double amount,
    Color color,
    ) {
  return Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: color.withOpacity(.1),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      children: [

        Text(
          title,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          "₹${amount.toStringAsFixed(0)}",
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ],
    ),
  );
}


Widget _summaryRow(
    String title,
    String value,
    ) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      children: [
        SizedBox(
          width: 110,
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white70,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _summaryMoney(
    String title,
    double amount, {
      bool showRupee = true,
    }) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white70,
            ),
          ),
        ),
        Text(
          showRupee
              ? "₹${amount.toStringAsFixed(0)}"
              : amount.toStringAsFixed(0),
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
}