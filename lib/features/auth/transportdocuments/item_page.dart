// import 'package:flutter/material.dart';
// import 'package:sem_group_new/features/auth/model/transport_letter_model.dart';
//
// class ItemPage extends StatelessWidget {
//   final TransportLetterModel data;
//   final List<TransportItem> items;
//   final int pageIndex;
//
//   const ItemPage({
//     super.key,
//     required this.data,
//     required this.items,
//     required this.pageIndex,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       mainAxisSize: MainAxisSize.min, // 🔥 IMPORTANT
//       children: [
//         Image.asset("assets/images/sem_pdf_header.png", height: 80),
//
//         const SizedBox(height: 16),
//
//         Center(
//           child: Text(
//             "Delivery Challan",
//             style: Theme.of(context).textTheme.titleMedium,
//           ),
//         ),
//
//         const SizedBox(height: 16),
//
//         Table(
//           border: TableBorder.all(),
//           columnWidths: const {
//             0: FixedColumnWidth(50),
//             1: FlexColumnWidth(),
//             2: FixedColumnWidth(80),
//           },
//           children: [
//             const TableRow(
//               children: [
//                 Padding(padding: EdgeInsets.all(6), child: Text("S.No")),
//                 Padding(padding: EdgeInsets.all(6), child: Text("Item")),
//                 Padding(padding: EdgeInsets.all(6), child: Text("Qty")),
//               ],
//             ),
//             ...items.asMap().entries.map((e) {
//               final index = pageIndex * 15 + e.key + 1;
//               return TableRow(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.all(6),
//                     child: Text(index.toString()),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.all(6),
//                     child: Text(e.value.name),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.all(6),
//                     child: Text(e.value.quantity.toString()),
//                   ),
//                 ],
//               );
//             }),
//           ],
//         ),
//
//         const SizedBox(height: 40), // ✅ replaces Spacer
//
//         Image.asset(
//           "assets/images/footer_pdf.png",
//           height: 60,
//           fit: BoxFit.fill,
//         ),
//       ],
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:sem_group_new/features/auth/model/transport_letter_model.dart';

class ItemPage extends StatelessWidget {

  final TransportLetterModel data;

  final List<TransportItem> items;

  final int pageIndex;
  final bool isIncoming;

  const ItemPage({
    super.key,
    required this.data,
    required this.items,
    required this.pageIndex,
    required this.isIncoming,
  });

  @override
  Widget build(BuildContext context) {

    return Column(

      crossAxisAlignment:
      CrossAxisAlignment.start,

      mainAxisSize:
      MainAxisSize.min,

      children: [

        /// HEADER
        Image.asset("assets/images/sem_pdf_header.png",
          height: 80,
        ),

        const SizedBox(height: 16),

        /// TITLE
        Center(child: Text("Delivery Challan",

            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(height: 16),

        /// DETAILS BOX
        Container(

          padding: const EdgeInsets.all(14),

          decoration: BoxDecoration(

            border: Border.all(color: Colors.grey.shade400,),

            borderRadius: BorderRadius.circular(10,),

            color: Colors.grey.shade50,
          ),

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              /// DOC NO + DATE
              Row(

                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [Text("Document No: ${data.documnetNo}",

                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  Text(
                    "Date: ${data.issuedDate}",

                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              /// EXHIBITION
              _detailRow("Exhibition", data.ExhibitionName,
              ),

              const SizedBox(height: 8),

              /// FROM DATE
              _detailRow("Exhibition From", data.ExhibitionDate,
              ),

              const SizedBox(height: 8),

              /// TO DATE
              _detailRow("Exhibition To", data.ExhibitionEndingDate,),

              const SizedBox(height: 8),

              /// GST
              _detailRow("GST Number", data.gstNumber,),

              const SizedBox(height: 8),

              /// VENUE
              // _detailRow(
              //   "Venue",
              //   data.Venue,
              // ),

              Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text("Venue: ${data.Venue}",

                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  /// SHOW ONLY FOR INCOMING
                  if (isIncoming) ...[

                    const SizedBox(height: 6),

                    Text("Return Venue: ${data.ReturnVenue}",

                      style: const TextStyle(

                        fontWeight: FontWeight.bold,

                        color: Colors.red,
                      ),
                    ),
                  ],
                ],
              ),


              const SizedBox(
                  height: 8),

              /// VEHICLE
              _detailRow("Vehicle No", data.vehicleNo,),
            ],
          ),
        ),

        const SizedBox(height: 20),

        /// ITEMS TABLE
        Container(

          decoration: BoxDecoration(

            border: Border.all(color: Colors.black,),
          ),

          child: Table(

            border: TableBorder.all(
              color: Colors.black,
              width: 1,
            ),

            columnWidths: const {
              0: FixedColumnWidth(60),

              1: FlexColumnWidth(),

              2: FixedColumnWidth(80),
            },

            children: [

              /// HEADER
              TableRow(decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                ),

                children: const [

                  Padding(
                    padding: EdgeInsets.all(10,),

                    child: Text("S.No",

                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  Padding(padding: EdgeInsets.all(10,),

                    child: Text("Item",

                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.all(10,
                    ),

                    child: Text("Qty",

                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              /// ITEMS
              ...items.asMap().entries.map((e) {

                final index = pageIndex * 15 + e.key + 1;

                return TableRow(

                  children: [

                    Padding(
                      padding:
                      const EdgeInsets
                          .all(10),

                      child: Text(
                        index.toString(),
                      ),
                    ),

                    Padding(
                      padding:
                      const EdgeInsets
                          .all(10),

                      child: Text(
                        e.value.name,
                      ),
                    ),

                    Padding(
                      padding:
                      const EdgeInsets
                          .all(10),

                      child: Text(
                        e.value.quantity
                            .toString(),
                      ),
                    ),
                  ],
                );
              }),
            ],
          ),
        ),

        const SizedBox(height: 40),

        /// FOOTER
        Image.asset(

          "assets/images/footer_pdf.png",

          height: 60,

          width: double.infinity,

          fit: BoxFit.fill,
        ),
      ],
    );
  }

  Widget _detailRow(
      String title,
      String value,
      ) {

    return Row(

      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [

        SizedBox(

          width: 130,

          child: Text(

            title,

            style: const TextStyle(

              fontSize: 11,

              fontWeight:
              FontWeight.bold,
            ),
          ),
        ),

        Expanded(

          child: Text(

            value,

            style: const TextStyle(
              fontSize: 11,
            ),
          ),
        ),
      ],
    );
  }
}