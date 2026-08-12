import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sem_group_new/features/auth/financeVendor/vendor_ledger_row.dart';


class LedgerTable extends StatelessWidget {

  final List<VendorLedgerRow> rows;

  const LedgerTable({
    super.key,
    required this.rows,
  });

  @override
  Widget build(BuildContext context) {

    if (rows.isEmpty) {
      return Container(
        height: 120,
        alignment: Alignment.center,
        child: const Text(
          "No ledger records found",
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(18),
      ),

      child: SingleChildScrollView(
        scrollDirection:
        Axis.horizontal,

        child: Column(
          children: [
            DataTable(
              headingRowColor:
              MaterialStateProperty.all(
                Colors.grey.shade100,
              ),

              columns: const [

                DataColumn(
                  label: Text("Date"),
                ),

                DataColumn(
                  label: Text("Type"),
                ),

                DataColumn(
                  label: Text("Taxable"),
                ),

                DataColumn(
                  label: Text("Rate"),
                ),

                DataColumn(
                  label: Text("GST"),
                ),

                DataColumn(
                  label: Text("Paid"),
                ),
              ],

              rows: rows.map((e) {

                return DataRow(
                  cells: [

                    DataCell(
                      Text(
                        DateFormat(
                          "dd MMM yyyy",
                        ).format(e.date),
                      ),
                    ),

                    DataCell(
                      Container(
                        padding:
                        const EdgeInsets
                            .symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),

                        decoration:
                        BoxDecoration(
                          color:
                          e.type ==
                              "Payment"
                              ? Colors
                              .green
                              .shade50
                              : Colors
                              .orange
                              .shade50,

                          borderRadius:
                          BorderRadius
                              .circular(
                            20,
                          ),
                        ),

                        child: Text(
                          e.type,
                        ),
                      ),
                    ),

                    DataCell(
                      Text(
                        e.taxableAmount == 0
                            ? "-"
                            : e.taxableAmount
                            .toStringAsFixed(
                            0),
                      ),
                    ),

                    DataCell(
                      Text(
                        e.rate == 0
                            ? "-"
                            : "${e.rate}%",
                      ),
                    ),

                    DataCell(
                      Text(
                        e.gst == 0
                            ? "-"
                            : e.gst
                            .toStringAsFixed(
                            0),
                      ),
                    ),

                    DataCell(
                      Text(
                        e?.paidAmount == 0
                            ? "-"
                            : e!.paidAmount
                            .toStringAsFixed(
                            0),
                      ),
                    ),

                  ],
                );
              }).toList(),
            ),
            SizedBox(height: 50,)
          ],
        ),


      ),
    );
  }
}






//
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:sem_group_new/features/auth/financeVendor/vendor_ledger_row.dart';
//
// class LedgerTable extends StatelessWidget {
//   final List<VendorLedgerRow> rows;
//   const LedgerTable({super.key, required this.rows});
//
//   @override
//   Widget build(BuildContext context) {
//     if (rows.isEmpty) {
//       return Container(
//         height: 120,
//         alignment: Alignment.center,
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(18),
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.receipt_long_outlined, size: 36, color: Colors.grey.shade400),
//             const SizedBox(height: 8),
//             Text("No ledger records found",
//                 style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
//           ],
//         ),
//       );
//     }
//
//     // Fixed column widths — total ~700px, scrollable horizontally
//     const double dateW    = 90;
//     const double typeW    = 75;
//     const double taxableW = 85;
//     const double rateW    = 50;
//     const double gstW     = 75;
//     const double paidW    = 75;
//     const double balanceW = 85;
//     const double totalW   = dateW + typeW + taxableW + rateW + gstW + paidW + balanceW;
//
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.04),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       clipBehavior: Clip.antiAlias,
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         physics: const BouncingScrollPhysics(),
//         child: SizedBox(
//           width: totalW,
//           child: Table(
//             columnWidths: const {
//               0: FixedColumnWidth(dateW),
//               1: FixedColumnWidth(typeW),
//               2: FixedColumnWidth(taxableW),
//               3: FixedColumnWidth(rateW),
//               4: FixedColumnWidth(gstW),
//               5: FixedColumnWidth(paidW),
//               6: FixedColumnWidth(balanceW),
//             },
//             border: TableBorder(
//               horizontalInside: BorderSide(
//                   color: Colors.grey.shade100, width: 1),
//             ),
//             children: [
//               // Header
//               TableRow(
//                 decoration: BoxDecoration(color: Colors.teal.shade50),
//                 children: [
//                   _header("Date"),
//                   _header("Type"),
//                   _header("Taxable"),
//                   _header("Rate"),
//                   _header("GST"),
//                   _header("Paid"),
//                   _header("Balance"),
//                 ],
//               ),
//
//               // Data rows
//               ...rows.asMap().entries.map((entry) {
//                 final i = entry.key;
//                 final e = entry.value;
//                 final isPayment = e.type == "Payment";
//
//                 // ✅ Balance = GST - Paid
//                 final balance = e.gst - e.paidAmount;
//
//                 return TableRow(
//                   decoration: BoxDecoration(
//                     color: i % 2 == 0 ? Colors.white : Colors.grey.shade50,
//                   ),
//                   children: [
//                     // Date
//                     _cell(
//                       DateFormat("dd MMM yy").format(e.date),
//                       color: Colors.grey.shade700,
//                     ),
//
//                     // Type badge
//                     Padding(
//                       padding: const EdgeInsets.symmetric(
//                           vertical: 8, horizontal: 4),
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 6, vertical: 3),
//                         decoration: BoxDecoration(
//                           color: isPayment
//                               ? Colors.green.shade50
//                               : Colors.orange.shade50,
//                           borderRadius: BorderRadius.circular(20),
//                           border: Border.all(
//                             color: isPayment
//                                 ? Colors.green.shade200
//                                 : Colors.orange.shade200,
//                             width: 0.8,
//                           ),
//                         ),
//                         child: Text(
//                           e.type,
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                             fontSize: 10,
//                             fontWeight: FontWeight.w600,
//                             color: isPayment
//                                 ? Colors.green.shade700
//                                 : Colors.orange.shade700,
//                           ),
//                         ),
//                       ),
//                     ),
//
//                     // Taxable
//                     _cell(
//                       e.taxableAmount == 0
//                           ? "-"
//                           : "₹${e.taxableAmount.toStringAsFixed(0)}",
//                       color: Colors.indigo.shade700,
//                     ),
//
//                     // Rate
//                     _cell(
//                       e.rate == 0 ? "-" : "${e.rate}%",
//                       color: Colors.grey.shade600,
//                     ),
//
//                     // GST
//                     _cell(
//                       e.gst == 0
//                           ? "-"
//                           : "₹${e.gst.toStringAsFixed(0)}",
//                       color: Colors.purple.shade600,
//                     ),
//
//                     // Paid
//                     _cell(
//                       e.paidAmount == 0
//                           ? "-"
//                           : "₹${e.paidAmount.toStringAsFixed(0)}",
//                       color: Colors.green.shade700,
//                     ),
//
//                     // Balance = GST - Paid
//                     _cell(
//                       balance == 0
//                           ? "Settled"
//                           : "₹${balance.abs().toStringAsFixed(0)}",
//                       color: balance <= 0
//                           ? Colors.green.shade600  // fully paid / overpaid
//                           : Colors.red.shade600,   // still pending
//                       bold: true,
//                     ),
//                   ],
//                 );
//               }),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _header(String text) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 11),
//       child: Text(
//         text,
//         style: TextStyle(
//           fontSize: 11,
//           fontWeight: FontWeight.w700,
//           color: Colors.teal.shade800,
//           letterSpacing: 0.2,
//         ),
//       ),
//     );
//   }
//
//   Widget _cell(String text, {Color? color, bool bold = false}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 11),
//       child: Text(
//         text,
//         style: TextStyle(
//           fontSize: 11,
//           fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
//           color: color ?? Colors.grey.shade800,
//         ),
//       ),
//     );
//   }
// }