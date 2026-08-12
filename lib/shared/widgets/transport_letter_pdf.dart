import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:sem_group_new/features/auth/model/transport_letter_model.dart';

class TransportLetterPdf {

  static Future<pw.Document> generate(
      TransportLetterModel data,
      {bool isIncoming = false}
      ) async {

    final pdf = pw.Document();

    /// LOAD IMAGES
    final header = pw.MemoryImage(
      (await rootBundle.load("assets/images/sem_pdf_header.png"))
          .buffer
          .asUint8List(),
    );

    final signature = pw.MemoryImage(
      (await rootBundle.load("assets/images/pdf_signature.png"))
          .buffer
          .asUint8List(),
    );

    final footer = pw.MemoryImage(
      (await rootBundle.load("assets/images/footer_pdf.png"))
          .buffer
          .asUint8List(),
    );


    /// TEXT FOR OUTGOING

    final outgoingSubject = "Permission for the carrying Exhibition Material to ";

    final FirstOutgoingParagraph = "You are requested to permit the carrying used /Exhibition/Conference Material & Display such as for the Exhibition named ";

    final outgoingText =
        "The material will be back after Exhibition is over and all these materials are ONLY for display basis, "
        "NOT FOR SALE & as such it does not attract sales tax, octroi duty or any such other applicable duty. "
        "Kindly permit this materials and oblige.";


    //
    // final FirstOutgoing = "You are requested to permit the carrying used/Exhibition/Conference Material & Display"
    //     "such as for the Exhibition Named";
    //
    // final FirstIncoming = "This is to inform you that exhibition material,display items, and conference goods which were"
    //     "earlier transported for display purpose to ";

    final OnlyIncoming = "are now being returned back after completion of the exhibition.";

    /// TEXT FOR INCOMING

    final IncomingSubject = "Intimation for return of Exhibition Material after exhibition of ";

    final FirstIncomingParagraph = " This is to inform you that the exhibition material, display items, and conference goods which were earlier transported for display purpose to";
    final incomingText =
        "The inward movement of goods is only a return of the same material sent earlier for exhibition purposes. "
        "These goods were not sold, not transferred, and no supply has taken place during the exhibition all these "
        "materials are ONLY for display. Hence, this movement does not attract GST, in accordance with Rule 55 of "
        "the CGST Rules, 2017, and is being carried under Delivery Challan. We kindly request you to allow the "
        "inward movement of the above-mentioned goods.";

    /// ================= FIRST PAGE (LETTER) =================
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(30),
        build: (_) {
          return pw.Container(
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.black, width: 1),
            ),
            child: pw.Column(
              children: [
                pw.Padding(
                  padding: const pw.EdgeInsets.fromLTRB(30, 30, 30, 0),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [

                      pw.Image(header, height: 80),

                      pw.SizedBox(height: 8),

                      pw.Align(
                        alignment: pw.Alignment.centerRight,
                        child: pw.Text(
                          "Date: ${data.issuedDate}",
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ),

                      pw.SizedBox(height: 20),

                      pw.Center(
                        child: pw.Text(
                          "TO WHOM IT MAY CONCERN",
                          style: pw.TextStyle(
                            fontSize: 14,
                            fontWeight: pw.FontWeight.bold,
                            decoration: pw.TextDecoration.underline,
                          ),
                        ),
                      ),

                      pw.SizedBox(height: 20),
                      pw.RichText(

                        text: pw.TextSpan(

                          style: pw.TextStyle(

                            color: PdfColors.black,

                            fontSize: 12,

                            height: 1.6,
                          ),

                          children: [

                            pw.TextSpan(

                              text: "Subject: ",

                              style: pw.TextStyle(
                                fontWeight:
                                pw.FontWeight.bold,
                              ),
                            ),

                            pw.TextSpan(

                              text: isIncoming
                                  ? IncomingSubject
                                  : outgoingSubject,
                            ),

                            pw.TextSpan(

                              text: data.ExhibitionName,

                              style: pw.TextStyle(
                                fontWeight:
                                pw.FontWeight.bold,
                              ),
                            ),

                            pw.TextSpan(

                              text: " From: ",

                              style: pw.TextStyle(
                                fontWeight:
                                pw.FontWeight.bold,
                              ),
                            ),

                            pw.TextSpan(

                              text: data.ExhibitionDate,

                              style: pw.TextStyle(

                                fontWeight:
                                pw.FontWeight.bold,

                                color:
                                PdfColors.black,
                              ),
                            ),

                            pw.TextSpan(

                              text: " To: ",

                              style: pw.TextStyle(
                                fontWeight:
                                pw.FontWeight.bold,
                              ),
                            ),

                            pw.TextSpan(

                              text: isIncoming
                                  ? data.ExhibitionEndDate
                                  : data.ExhibitionEndingDate,

                              style: pw.TextStyle(

                                fontWeight:
                                pw.FontWeight.bold,

                                color:
                                PdfColors.black,
                              ),
                            ),

                            // pw.TextSpan(
                            //   text: ")",
                            // ),
                          ],
                        ),
                      ),


                      // pw.RichText(
                      //   text: pw.TextSpan(
                      //     style: const pw.TextStyle(fontSize: 10),
                      //     children: [
                      //
                      //       pw.TextSpan(
                      //         text: "Subject: ",
                      //         style: pw.TextStyle(
                      //           fontWeight: pw.FontWeight.bold,
                      //         ),
                      //       ),
                      //
                      //        pw.TextSpan(
                      //         text: isIncoming ? IncomingSubject : outgoingSubject,
                      //        // isIncoming ? incomingText : outgoingText,
                      //      //   "Permission for the carrying Exhibition Material to ",
                      //       ),
                      //
                      //       pw.TextSpan(
                      //         text: data.ExhibitionName ,
                      //         style: pw.TextStyle(
                      //           fontWeight: pw.FontWeight.bold,
                      //         ),
                      //       ),
                      //     ],
                      //   ),
                      // ),

                      pw.SizedBox(height: 16),

                      pw.Text(
                        "Respected Sir/Madam,",
                        style: pw.TextStyle(
                          fontSize: 12,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),

                      pw.SizedBox(height: 16),

                      pw.RichText(
                        text: pw.TextSpan(
                          style: const pw.TextStyle(
                            fontSize: 10,
                            height: 2.5,
                          ),
                          children: [

                             pw.TextSpan(
                              text: isIncoming ? FirstIncomingParagraph : FirstOutgoingParagraph,
                        //      isIncoming ? incomingText : outgoingText,
                             // "You are requested to permit the carrying used/Exhibition/Conference Material & Display such as for the Exhibition named ",
                            ),

                            pw.TextSpan(
                              text: data.ExhibitionName,
                              style: pw.TextStyle(
                                fontWeight: pw.FontWeight.bold,
                              ),
                            ),

                            const pw.TextSpan(text: ", scheduled to be held "),

                            pw.TextSpan(
                              text: data.Venue,
                              style: pw.TextStyle(
                                fontWeight: pw.FontWeight.bold,
                              ),
                            ),

                            pw.TextSpan(
                              text: ", ${data.ExhibitionDate} to ${isIncoming ? data.ExhibitionEndDate : data.ExhibitionEndingDate}",
                              style: pw.TextStyle(
                                fontWeight: pw.FontWeight.bold,
                              ),
                            ),

                            if (isIncoming)
                              const pw.TextSpan(
                                text: " are now being returned back after completion of the exhibition",
                              ),

                            const pw.TextSpan(text: "."),

                          ],
                        ),
                      ),

                      pw.SizedBox(height: 16),

                      /// 🔥 DYNAMIC PARAGRAPH
                      pw.Text(
                        isIncoming ? incomingText : outgoingText,
                        style: const pw.TextStyle(
                          fontSize: 10,
                          height: 2.5,
                        ),
                      ),

                      pw.SizedBox(height: 30),

                      pw.Text(
                        "Exhibition: ${data.ExhibitionName}",
                        style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),

                      pw.SizedBox(height: 10),


                      pw.Column(

                        crossAxisAlignment: pw.CrossAxisAlignment.start,

                        children: [

                          pw.Text(

                            "Venue: ${data.Venue}",

                            style:  pw.TextStyle(
                              fontWeight:
                              pw.FontWeight.bold,
                            ),
                          ),

                          /// SHOW ONLY FOR INCOMING
                          if (isIncoming) ...[

                             pw.SizedBox(height: 6),

                            pw.Text(

                              "Return Venue: ${data.ReturnVenue}",

                              style:  pw.TextStyle(

                                fontWeight:
                                pw.FontWeight.bold,

                                color: PdfColors.red,
                              ),
                            ),
                          ],
                        ],
                      ),

                      // pw.Text(
                      //   "Venue: ${data.Venue}",
                      //   style: pw.TextStyle(
                      //     fontWeight: pw.FontWeight.bold,
                      //     fontSize: 10,
                      //   ),
                      // ),

                      pw.SizedBox(height: 10),

                      pw.Text(
                          "Exhibition Date: ${data.ExhibitionDate} to ${isIncoming ? data.ExhibitionEndDate : data.ExhibitionEndingDate}"
                      ),

                      // pw.Text(
                      //   "Exhibition Date: ${data.ExhibitionDate}",
                      //   style: pw.TextStyle(
                      //     fontWeight: pw.FontWeight.bold,
                      //     fontSize: 10,
                      //   ),
                      // ),

                      pw.SizedBox(height: 10),

                      pw.Text(
                        "GSTN Number: ${data.gstNumber}",
                        style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),

                      pw.SizedBox(height: 10),

                      pw.Text(
                        "Vehicle No: ${data.vehicleNo}",
                        style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),

                      pw.SizedBox(height: 40),

                      pw.Image(signature, height: 80),

                      pw.Text("Thanks & Regards"),
                    ],
                  ),
                ),

                pw.Spacer(),

                pw.Image(
                  footer,
                  width: PdfPageFormat.a4.availableWidth,
                  height: 60,
                  fit: pw.BoxFit.fill,
                ),
              ],
            ),
          );
        },
      ),
    );

    /// ================= ITEM PAGES =================
    final itemChunks = _splitItems(data.items, 15);

    for (int pageIndex = 0; pageIndex < itemChunks.length; pageIndex++) {

      final pageItems = itemChunks[pageIndex];

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.all(30),
          build: (_) {

            return pw.Container(
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.black, width: 1),
              ),
              child: pw.Column(
                children: [

                  pw.Padding(
                    padding: const pw.EdgeInsets.fromLTRB(30, 30, 30, 0),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [

                        pw.Image(header, height: 80),

                        pw.SizedBox(height: 10),

                        pw.Center(
                          child: pw.Text(
                            "Delivery Challan",
                            style: pw.TextStyle(
                              fontSize: 14,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                        ),

                        pw.SizedBox(height: 10),

                        pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text(
                              "Document Number: ${data.documnetNo}",
                              style: const pw.TextStyle(fontSize: 10),
                            ),
                            pw.Text(
                              "Date: ${data.issuedDate}",
                              style: const pw.TextStyle(fontSize: 10),
                            ),
                          ],
                        ),

                        pw.SizedBox(height: 10),

                        pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text(
                              "Exhibition: ${data.ExhibitionName}",
                              style: const pw.TextStyle(fontSize: 10),
                            ),
                            pw.Text(
                              "Date of Exhibition: ${data.ExhibitionDate}",
                              style: const pw.TextStyle(fontSize: 10),
                            ),
                          ],
                        ),

                        pw.SizedBox(height: 8),

                        pw.Text(
                          "GST Number: ${data.gstNumber}",
                          style: const pw.TextStyle(fontSize: 10),
                        ),

                        pw.SizedBox(height: 8),

                        // pw.Text(
                        //   "EXHIBITION VENUE: ${data.Venue}",
                        //   style: pw.TextStyle(
                        //     fontSize: 10,
                        //     fontWeight: pw.FontWeight.bold,
                        //   ),
                        // ),

                        pw.Column(

                          crossAxisAlignment: pw.CrossAxisAlignment.start,

                          children: [

                            pw.Text(

                              "Exhibition Venue: ${data.Venue}",

                              style:  pw.TextStyle(
                                fontWeight:
                                pw.FontWeight.bold,
                              ),
                            ),

                            /// SHOW ONLY FOR INCOMING
                            if (isIncoming) ...[

                               pw.SizedBox(height: 6),

                              pw.Text(

                                "Return Venue: ${data.ReturnVenue}",

                                style:  pw.TextStyle(

                                  fontWeight:
                                  pw.FontWeight.bold,

                                  color: PdfColors.red,
                                ),
                              ),
                            ],
                          ],
                        ),


                        pw.SizedBox(height: 8),

                        pw.Text(
                          "Vehicle No: ${data.vehicleNo}",
                          style: const pw.TextStyle(fontSize: 10),
                        ),

                        pw.SizedBox(height: 20),

                        pw.Table(
                          border: pw.TableBorder.all(width: 0.8),
                          columnWidths: {
                            0: const pw.FixedColumnWidth(40),
                            1: const pw.FlexColumnWidth(),
                            2: const pw.FixedColumnWidth(60),
                          },
                          children: [

                            pw.TableRow(
                              decoration: const pw.BoxDecoration(
                                  color: PdfColors.grey300),
                              children: [
                                _cell("S.No", bold: true),
                                _cell("Item", bold: true),
                                _cell("Qty", bold: true),
                              ],
                            ),

                            ...pageItems.asMap().entries.map((e) {

                              final index = pageIndex * 15 + e.key + 1;

                              return pw.TableRow(
                                children: [
                                  _cell(index.toString()),
                                  _cell(e.value.name),
                                  _cell(e.value.quantity.toString()),
                                ],
                              );
                            }),
                          ],
                        ),

                        pw.SizedBox(height: 40),

                        if (pageIndex == itemChunks.length - 1)
                          pw.Image(signature, height: 80),
                      ],
                    ),
                  ),

                  pw.Spacer(),

                  pw.Image(
                    footer,
                    width: PdfPageFormat.a4.availableWidth,
                    height: 60,
                    fit: pw.BoxFit.fill,
                  ),
                ],
              ),
            );
          },
        ),
      );
    }

    return pdf;
  }

  /// ================= HELPERS =================

  static List<List<TransportItem>> _splitItems(
      List<TransportItem> items,
      int size,
      ) {

    final List<List<TransportItem>> chunks = [];

    for (int i = 0; i < items.length; i += size) {
      chunks.add(
        items.sublist(
          i,
          i + size > items.length ? items.length : i + size,
        ),
      );
    }

    return chunks;
  }

  static pw.Widget _cell(
      String text,
      {bool bold = false}
      ) {

    return pw.Padding(
      padding: const pw.EdgeInsets.all(6),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: 10,
          fontWeight:
          bold ? pw.FontWeight.bold : pw.FontWeight.normal,
        ),
      ),
    );
  }
}


// //
// import 'dart:typed_data';
// import 'package:flutter/services.dart';
// import 'package:pdf/pdf.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:sem_group_new/features/auth/model/transport_letter_model.dart';
//
// class TransportLetterPdf {
//   static Future<pw.Document> generate(TransportLetterModel data) async {
//     final pdf = pw.Document();
//
//     /// LOAD IMAGES
//     final header = pw.MemoryImage(
//       (await rootBundle.load("assets/images/sem_pdf_header.png"))
//           .buffer
//           .asUint8List(),
//     );
//
//     final signature = pw.MemoryImage(
//       (await rootBundle.load("assets/images/pdf_signature.png"))
//           .buffer
//           .asUint8List(),
//     );
//
//     final footer = pw.MemoryImage(
//       (await rootBundle.load("assets/images/footer_pdf.png"))
//           .buffer
//           .asUint8List(),
//     );
//
//     /// ================= FIRST PAGE (LETTER) =================
//     pdf.addPage(
//       pw.Page(
//         pageFormat: PdfPageFormat.a4,
//         margin: const pw.EdgeInsets.all(30),
//         build: (_) {
//           return pw.Container(
//             decoration: pw.BoxDecoration(
//               border: pw.Border.all(color: PdfColors.black, width: 1),
//             ),
//             child: pw.Column(
//               children: [
//                 pw.Padding(
//                   padding: const pw.EdgeInsets.fromLTRB(30, 30, 30, 0),
//                   child: pw.Column(
//                     crossAxisAlignment: pw.CrossAxisAlignment.start,
//                     children: [
//                       pw.Image(header, height: 80),
//                       pw.SizedBox(height: 8),
//
//                       pw.Align(
//                         alignment: pw.Alignment.centerRight,
//                         child: pw.Text(
//                           "Date: ${data.issuedDate}",
//                           style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
//                         ),
//                       ),
//
//                       pw.SizedBox(height: 20),
//
//                       pw.Center(
//                         child: pw.Text(
//                           "TO WHOM IT MAY CONCERN",
//                           style: pw.TextStyle(
//                             fontSize: 14,
//                             fontWeight: pw.FontWeight.bold,
//                             decoration: pw.TextDecoration.underline,
//                           ),
//                         ),
//                       ),
//
//                       pw.SizedBox(height: 20),
//
//                       pw.RichText(
//                         text: pw.TextSpan(
//                           style: const pw.TextStyle(fontSize: 10),
//                           children: [
//                             pw.TextSpan(
//                                 text: "Subject: ",
//                                 style: pw.TextStyle(
//                                     fontWeight: pw.FontWeight.bold)),
//                             const pw.TextSpan(
//                                 text:
//                                 "Permission for the carrying Exhibition Material to "),
//                             pw.TextSpan(
//                               text: data.ExhibitionName,
//                               style: pw.TextStyle(
//                                   fontWeight: pw.FontWeight.bold),
//                             ),
//                           ],
//                         ),
//                       ),
//
//                       pw.SizedBox(height: 16),
//
//                       pw.Text(
//                         "Respected Sir/Madam,",
//                         style: pw.TextStyle(
//                             fontSize: 12, fontWeight: pw.FontWeight.bold),
//                       ),
//
//                       pw.SizedBox(height: 16),
//
//                       pw.RichText(
//                         text: pw.TextSpan(
//                           style:
//                           const pw.TextStyle(fontSize: 10, height: 2.5),
//                           children: [
//                             const pw.TextSpan(
//                               text:
//                               "You are requested to permit the carrying used/Exhibition/Conference Material & Display such as for the Exhibition named ",
//                             ),
//                             pw.TextSpan(
//                               text: data.ExhibitionName,
//                               style: pw.TextStyle(
//                                   fontWeight: pw.FontWeight.bold),
//                             ),
//                             const pw.TextSpan(text: ", scheduled to be held "),
//                             pw.TextSpan(
//                               text: data.Venue,
//                               style: pw.TextStyle(
//                                   fontWeight: pw.FontWeight.bold),
//                             ),
//                             const pw.TextSpan(text: "."),
//                           ],
//                         ),
//                       ),
//
//                       pw.SizedBox(height: 16),
//
//                       pw.Text(
//                         "The material will be back after Exhibition is over and all these materials are ONLY for display basis, "
//                             "NOT FOR SALE & as such it does not attract sales tax, octroi duty or any such other applicable duty. "
//                             "Kindly permit this materials and oblige.",
//                         style:
//                         const pw.TextStyle(fontSize: 10, height: 2.5),
//                       ),
//
//                       pw.SizedBox(height: 30),
//
//                       pw.Text("Exhibition: ${data.ExhibitionName}",
//                           style: pw.TextStyle(
//                               fontWeight: pw.FontWeight.bold, fontSize: 10)),
//                       pw.Text("Venue: ${data.Venue}",
//                           style: pw.TextStyle(
//                               fontWeight: pw.FontWeight.bold, fontSize: 10)),
//                       pw.Text("Exhibition Date: ${data.ExhibitionDate}",
//                           style: pw.TextStyle(
//                               fontWeight: pw.FontWeight.bold, fontSize: 10)),
//                       pw.Text("GSTN Number: ${data.gstNumber}",
//                           style: pw.TextStyle(
//                               fontWeight: pw.FontWeight.bold, fontSize: 10)),
//                       pw.Text("Vehicle No: ${data.vehicleNo}",
//                           style: pw.TextStyle(
//                               fontWeight: pw.FontWeight.bold, fontSize: 10)),
//
//                       pw.SizedBox(height: 40),
//                       pw.Image(signature, height: 80),
//                       pw.Text("Thanks & Regards"),
//                     ],
//                   ),
//                 ),
//                 pw.Spacer(),
//                 pw.Image(footer,
//                     width: PdfPageFormat.a4.availableWidth,
//                     height: 60,
//                     fit: pw.BoxFit.fill),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//
//     /// ================= ITEM PAGES (15 PER PAGE) =================
//     final itemChunks = _splitItems(data.items, 15);
//
//     for (int pageIndex = 0; pageIndex < itemChunks.length; pageIndex++) {
//       final pageItems = itemChunks[pageIndex];
//
//       pdf.addPage(
//         pw.Page(
//           pageFormat: PdfPageFormat.a4,
//           margin: const pw.EdgeInsets.all(30),
//           build: (_) {
//             return pw.Container(
//               decoration: pw.BoxDecoration(
//                 border: pw.Border.all(color: PdfColors.black, width: 1),
//               ),
//               child: pw.Column(
//                 children: [
//                   pw.Padding(
//                     padding: const pw.EdgeInsets.fromLTRB(30, 30, 30, 0),
//                     child: pw.Column(
//                       crossAxisAlignment: pw.CrossAxisAlignment.start,
//                       children: [
//                         pw.Image(header, height: 80),
//                         pw.SizedBox(height: 10),
//
//                         pw.Center(
//                           child: pw.Text("Delivery Challan",
//                               style: pw.TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: pw.FontWeight.bold)),
//                         ),
//                         pw.SizedBox(height: 10),
//                         pw.Row(
//                         mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                         children: [
//                           pw.Text("Document Number: ${data.documnetNo}",
//                               style: pw.TextStyle(fontSize: 10)),
//                           pw.Text("Date: ${data.issuedDate}",
//                               style: pw.TextStyle(fontSize: 10)),
//                         ],
//                       ),
//                         pw.SizedBox(height: 10),
//
//                         pw.Row(
//                         mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                         children: [
//                           pw.Text("Exhibition: ${data.ExhibitionName}",
//                               style: pw.TextStyle(fontSize: 10)),
//                           pw.Text("Date of Exhibition: ${data.ExhibitionDate}",
//                               style: pw.TextStyle(fontSize: 10)),
//                         ],
//                       ),
//
//                       pw.SizedBox(height: 8),
//                       pw.Text("GST Number: ${data.gstNumber}",
//                           style: pw.TextStyle(fontSize: 10)),
//
//                       pw.SizedBox(height: 8),
//                       pw.Text("EXHIBITION VENUE: ${data.Venue}",
//                           style: pw.TextStyle(
//                             fontSize: 10,
//                             fontWeight: pw.FontWeight.bold,
//                           )),
//
//                       pw.SizedBox(height: 8),
//                       pw.Text("Vehicle No: ${data.vehicleNo}",
//                           style: pw.TextStyle(fontSize: 10)),
//
//                       pw.SizedBox(height: 20),
//
//
//                         pw.SizedBox(height: 20),
//
//                         pw.Table(
//                           border: pw.TableBorder.all(width: 0.8),
//                           columnWidths: {
//                             0: const pw.FixedColumnWidth(40),
//                             1: const pw.FlexColumnWidth(),
//                             2: const pw.FixedColumnWidth(60),
//                           },
//                           children: [
//                             pw.TableRow(
//                               decoration: const pw.BoxDecoration(
//                                   color: PdfColors.grey300),
//                               children: [
//                                 _cell("S.No", bold: true),
//                                 _cell("Item", bold: true),
//                                 _cell("Qty", bold: true),
//                               ],
//                             ),
//
//                             ...pageItems.asMap().entries.map((e) {
//                               final index =
//                                   pageIndex * 15 + e.key + 1;
//                               return pw.TableRow(
//                                 children: [
//                                   _cell(index.toString()),
//                                   _cell(e.value.name),
//                                   _cell(e.value.quantity.toString()),
//                                 ],
//                               );
//                             }),
//                           ],
//                         ),
//
//                         pw.SizedBox(height: 40),
//
//                         if (pageIndex == itemChunks.length - 1)
//                           pw.Image(signature, height: 80),
//                       ],
//                     ),
//                   ),
//                   pw.Spacer(),
//                   pw.Image(footer,
//                       width: PdfPageFormat.a4.availableWidth,
//                       height: 60,
//                       fit: pw.BoxFit.fill),
//                 ],
//               ),
//             );
//           },
//         ),
//       );
//     }
//
//     return pdf;
//   }
//
//   /// ================= HELPERS =================
//   static List<List<TransportItem>> _splitItems(
//       List<TransportItem> items, int size) {
//     final List<List<TransportItem>> chunks = [];
//     for (int i = 0; i < items.length; i += size) {
//       chunks.add(
//         items.sublist(i, i + size > items.length ? items.length : i + size),
//       );
//     }
//     return chunks;
//   }
//
//   static pw.Widget _cell(String text, {bool bold = false}) {
//     return pw.Padding(
//       padding: const pw.EdgeInsets.all(6),
//       child: pw.Text(
//         text,
//         style: pw.TextStyle(
//             fontSize: 10,
//             fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal),
//       ),
//     );
//   }
// }
//
//

