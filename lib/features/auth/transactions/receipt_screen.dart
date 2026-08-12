import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:sem_group_new/core/constants/date_helper.dart';
import 'package:share_plus/share_plus.dart';

import 'package:sem_group_new/features/auth/view/dashboard_screen.dart';

class ReceiptScreen extends StatelessWidget {
  final Map<String, dynamic> receiptData;

  const ReceiptScreen({
    super.key,
    required this.receiptData,
  });

  Future<void> downloadPdf() async {
    final data = receiptData["data"];

    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (_) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Center(
                child: pw.Text(
                  "SEM GROUP",
                  style: pw.TextStyle(
                    fontSize: 24,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),

              pw.SizedBox(height: 10),

              pw.Center(
                child: pw.Text(
                  "Transaction Receipt",
                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),

              pw.SizedBox(height: 20),

              pw.Divider(),

              pw.Text("Receipt ID : ${data["_id"]}"),
              pw.Text(
                  "Exhibition : ${data["exhibition_name"] ?? "-"}"),
              pw.Text(
                  "Payment Mode : ${data["payment_mode"] ?? "-"}"),
              pw.Text(
                  "Total Amount : ₹${data["total_amount"] ?? 0}"),

              pw.Divider(),

              pw.SizedBox(height: 10),

              pw.Text(
                "Purpose Details",
                style: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                ),
              ),

              pw.SizedBox(height: 10),

              ...List.generate(
                (data["purposes"] as List).length,
                    (index) {
                  final p = data["purposes"][index];

                  return pw.Row(
                    mainAxisAlignment:
                    pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        p["purpose"].toString(),
                      ),
                      pw.Text(
                        "₹${p["amount"]}",
                      ),
                    ],
                  );
                },
              ),

              pw.Divider(),

              pw.Align(
                alignment: pw.Alignment.centerRight,
                child: pw.Text(
                  "Grand Total : ₹${data["total_amount"]}",
                  style: pw.TextStyle(
                    fontWeight: pw.FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (format) async => pdf.save(),
    );
  }

  Future<void> shareReceipt() async {
    final data = receiptData["data"];

    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (_) {
          return pw.Column(
            children: [
              pw.Text(
                "SEM GROUP RECEIPT",
                style: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                  fontSize: 22,
                ),
              ),

              pw.SizedBox(height: 20),

              pw.Text(
                "Receipt ID : ${data["_id"]}",
              ),

              pw.Text(
                "Total Amount : ₹${data["total_amount"]}",
              ),
            ],
          );
        },
      ),
    );

    final directory =
    await getTemporaryDirectory();

    final path =
        "${directory.path}/receipt_${DateTime.now().millisecondsSinceEpoch}.pdf";

    final file = File(path);

    await file.writeAsBytes(
      await pdf.save(),
    );

    await Share.shareXFiles(
      [XFile(path)],
      text: "SEM Group Transaction Receipt",
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = receiptData["data"];

    final paymentTo =
        receiptData["payment_to"] ?? "-";

    final paymentBy =
        receiptData["payment_by"] ?? "-";

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        title: const Text(
          "Receipt",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          16 + MediaQuery.of(context).padding.bottom,
        ),
        child: Column(
          children: [
            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.green.withOpacity(.12),
              ),
              child: const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 70,
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              "Payment Successful",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              "Receipt Generated Successfully",
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 24),

            Card(
              elevation: 8,
              shadowColor:
              Colors.black.withOpacity(.08),
              shape: RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(20),
              ),
              child: Padding(
                padding:
                const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      "SEM GROUP",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight:
                        FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      "Transaction Receipt",
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Divider(),

                    _row(
                      "Receipt ID",
                      data["_id"] ?? "-",
                    ),

                    _row(
                      "Exhibition",
                      data["exhibition_name"] ?? "-",
                    ),

                    _row(
                      "Payment To",
                      paymentTo,
                    ),

                    _row(
                      "Payment By",
                      paymentBy,
                    ),

                    _row(
                      "Payment Mode",
                      data["payment_mode"] ?? "-",
                    ),

                    _row(
                      "Date",
                      DateHelper.formatDate(
                        data["transaction_date"] ??
                            "",
                      ),
                    ),

                    const SizedBox(height: 15),

                    Container(
                      width: double.infinity,
                      padding:
                      const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius:
                        BorderRadius.circular(
                            12),
                      ),
                      child: const Text(
                        "Purpose Breakdown",
                        style: TextStyle(
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    ...List.generate(
                      (data["purposes"] as List)
                          .length,
                          (index) {
                        final p =
                        data["purposes"]
                        [index];

                        return ListTile(
                          contentPadding:
                          EdgeInsets.zero,
                          dense: true,
                          leading: const Icon(
                            Icons
                                .account_balance_wallet,
                            color: Colors.green,
                          ),
                          title: Text(
                            p["purpose"]
                                .toString(),
                          ),
                          trailing: Text(
                            "₹${p["amount"]}",
                            style:
                            const TextStyle(
                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),
                        );
                      },
                    ),

                    const Divider(),

                    Row(
                      children: [
                        const Text(
                          "Grand Total",
                          style: TextStyle(
                            fontWeight:
                            FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),

                        const Spacer(),

                        Text(
                          "₹${data["total_amount"] ?? 0}",
                          style:
                          const TextStyle(
                            color:
                            Colors.green,
                            fontWeight:
                            FontWeight
                                .bold,
                            fontSize: 22,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                icon:
                const Icon(Icons.download),
                label:
                const Text("Download PDF"),
                style:
                ElevatedButton.styleFrom(
                  backgroundColor:
                  Colors.green,
                  foregroundColor:
                  Colors.white,
                ),
                onPressed: downloadPdf,
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.share),
                label:
                const Text("Share Receipt"),
                onPressed: shareReceipt,
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style:
                ElevatedButton.styleFrom(
                  backgroundColor:
                  Colors.black87,
                  foregroundColor:
                  Colors.white,
                ),
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                      const DashboardScreen(),
                    ),
                        (route) => false,
                  );
                },
                child: const Text(
                  "Done",
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  static Widget _row(
      String title,
      String value,
      ) {
    return Padding(
      padding:
      const EdgeInsets.symmetric(
        vertical: 8,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontWeight:
                FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}