import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/financeVendor/add_finance_vendor_sheet.dart';
import 'package:sem_group_new/features/auth/financeVendor/add_payment_sheet.dart';
import 'package:sem_group_new/features/auth/financeVendor/finance_summary_card_final.dart';
import 'package:sem_group_new/features/auth/financeVendor/finance_vendor_detail_provider.dart';
import 'package:sem_group_new/features/auth/financeVendor/finance_vendor_model.dart';
import 'package:sem_group_new/features/auth/financeVendor/ledger_table.dart';

class FinanceVendorDetailScreen
    extends ConsumerStatefulWidget {

  final FinanceVendor vendor;

  const FinanceVendorDetailScreen({
    super.key,
    required this.vendor,
  });

  @override
  ConsumerState<FinanceVendorDetailScreen>
  createState() =>
      _FinanceVendorDetailScreenState();
}

class _FinanceVendorDetailScreenState
    extends ConsumerState<FinanceVendorDetailScreen> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {

      ref
          .read(
        financeVendorDetailProvider
            .notifier,
      )
          .load(
        widget.vendor.vendorId,
      );
    });
  }

  @override
  Widget build(BuildContext context) {

    final state =
    ref.watch(
      financeVendorDetailProvider,
    );

    final summary =
        state.summary ?? {};

    return Scaffold(
      backgroundColor:
      Colors.grey.shade100,

      appBar: AppBar(
        title: Text(
          widget.vendor.vendorName,
        ),
        centerTitle: true,
      ),

      body: state.loading
          ? const Center(
        child:
        CircularProgressIndicator(),
      )
          : RefreshIndicator(
        onRefresh: () async {

          await ref
              .read(
            financeVendorDetailProvider
                .notifier,
          )
              .load(
            widget.vendor.vendorId,
          );
        },

        child: ListView(
          padding:
          const EdgeInsets.all(
            16,
          ),
          children: [

            /// HEADER CARD

            Container(
              padding:
              const EdgeInsets.all(
                18,
              ),

              decoration:
              BoxDecoration(
                color:
                Colors.white,

                borderRadius:
                BorderRadius.circular(
                  18,
                ),
              ),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,

                children: [

                  Text(
                    widget.vendor
                        .vendorName,

                    style:
                    const TextStyle(
                      fontSize: 22,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 8,
                  ),

                  Text(
                    widget.vendor
                        .category,
                  ),

                  const SizedBox(
                    height: 6,
                  ),

                  Row(
                    children: [

                      const Icon(
                        Icons.phone,
                        size: 18,
                      ),

                      const SizedBox(
                        width: 8,
                      ),

                      Text(
                        widget.vendor
                            .phoneNo,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(
              height: 18,
            ),

            /// SUMMARY

            Row(
              children: [

                Expanded(
                  child:
                  FinanceSummaryCard(
                    title:
                    "Taxable",

                    value:
                    "₹${summary["taxableAmount"] ?? 0}",

                    icon:
                    Icons.receipt_long,
                  ),
                ),

                const SizedBox(
                  width: 12,
                ),

                Expanded(
                  child:
                  FinanceSummaryCard(
                    title:
                    "GST",

                    value:
                    "₹${summary["gstBalance"] ?? 0}",

                    icon:
                    Icons.account_balance,
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 12,
            ),

            Row(
              children: [

                Expanded(
                  child:
                  FinanceSummaryCard(
                    title:
                    "Paid",

                    value:
                    "₹${summary["paidAmount"] ?? 0}",

                    icon:
                    Icons.payments,
                  ),
                ),

                const SizedBox(
                  width: 12,
                ),

                Expanded(
                  child:
                  FinanceSummaryCard(
                    title:
                    "Balance",

                    value:
                    "₹${summary["remainingBalance"] ?? 0}",

                    icon:
                    Icons.currency_rupee,
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 24,
            ),

            const Text(
              "Vendor Ledger",

              style: TextStyle(
                fontSize: 18,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 12,
            ),

            LedgerTable(
              rows: state.ledger,
            ),

            const SizedBox(
              height: 100,
            ),
          ],
        ),
      ),

      /// ACTIONS

      floatingActionButton:
      Column(
        mainAxisAlignment:
        MainAxisAlignment.end,

        children: [

          FloatingActionButton.extended(
            heroTag: "payment",

            backgroundColor:
            Colors.green,

            onPressed: () async {

              await showModalBottomSheet(
                context: context,

                isScrollControlled:
                true,

                builder: (_) =>
                    AddPaymentSheet(vendorId: widget.vendor.vendorId,),
              );

              ref.read(financeVendorDetailProvider.notifier,).load(widget.vendor.vendorId,);
            },

            icon: const Icon(
              Icons.payments,
            ),

            label: const Text(
              "Add Payment",
            ),
          ),

          const SizedBox(
            height: 12,
          ),

          FloatingActionButton.extended(
            heroTag: "taxable",

            onPressed: () async {

              await showModalBottomSheet(
                context: context,

                isScrollControlled:
                true,

                builder: (_) =>
                    AddFinanceVendorSheet(
                      vendorId: widget.vendor.vendorId,
                    ),
              );

              ref
                  .read(financeVendorDetailProvider.notifier,).load(widget.vendor.vendorId,
              );
            },

            icon: const Icon(
              Icons.add,
            ),

            label: const Text(
              "Add Taxable",
            ),
          ),
        ],
      ),
    );
  }
}