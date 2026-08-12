import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/financeVendor/add_finance_vendor_sheet.dart';
import 'package:sem_group_new/features/auth/financeVendor/finance_summary-card.dart';
import 'package:sem_group_new/features/auth/financeVendor/finance_summary_card_final.dart';
import 'package:sem_group_new/features/auth/financeVendor/finance_vendor_card.dart';
import 'package:sem_group_new/features/auth/financeVendor/finance_vendor_provider.dart';




class FinanceVendorScreen
    extends ConsumerStatefulWidget {
  const FinanceVendorScreen({super.key});

  @override
  ConsumerState<FinanceVendorScreen>
  createState() =>
      _FinanceVendorScreenState();
}

class _FinanceVendorScreenState
    extends ConsumerState<FinanceVendorScreen> {

  final searchController =
  TextEditingController();

  String searchText = "";

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref
          .read(
        financeVendorProvider
            .notifier,
      )
          .load();
    });
  }

  @override
  Widget build(BuildContext context) {

    final state =
    ref.watch(financeVendorProvider);

    final vendors =
    state.vendors
        .where(
          (e) =>
          e.vendorName
              .toLowerCase()
              .contains(
            searchText
                .toLowerCase(),
          ),
    )
        .toList();

    double totalTaxable = 0;
    double totalPaid = 0;
    double totalBalance = 0;

    for (final e in state.vendors) {
      totalTaxable +=
          e.taxableAmount;

      totalPaid +=
          e.paidAmount;

      totalBalance +=
          e.remainingBalance;
    }

    return Scaffold(
      backgroundColor:
      Colors.grey.shade100,

      appBar: AppBar(
        title:
        const Text(
          "Finance Vendors",
        ),
        centerTitle: true,
      ),

      body: RefreshIndicator(
        onRefresh: () async {
          await ref
              .read(financeVendorProvider.notifier,
          )
              .refresh();
        },

        child: state.loading
            ? const Center(
          child:
          CircularProgressIndicator(),
        )
            : ListView(
          padding:
          const EdgeInsets.all(
            16,
          ),
          children: [

            /// SEARCH

            TextField(
              controller:
              searchController,
              onChanged: (v) {
                setState(() {
                  searchText = v;
                });
              },
              decoration:
              InputDecoration(
                hintText:
                "Search Vendor",

                prefixIcon:
                const Icon(
                  Icons.search,
                ),

                filled: true,

                fillColor:
                Colors.white,

                border:
                OutlineInputBorder(
                  borderRadius:
                  BorderRadius
                      .circular(
                    14,
                  ),
                  borderSide:
                  BorderSide
                      .none,
                ),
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
                    "₹${totalTaxable.toStringAsFixed(0)}",
                    icon:
                    Icons.account_balance_wallet,
                  ),
                ),

                const SizedBox(
                  width: 12,
                ),

                Expanded(
                  child:
                  FinanceSummaryCard(
                    title:
                    "Paid",
                    value:
                    "₹${totalPaid.toStringAsFixed(0)}",
                    icon:
                    Icons.payments,
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 12,
            ),

            FinanceSummaryCard(
              title:
              "Remaining Balance",

              value:
              "₹${totalBalance.toStringAsFixed(0)}",

              icon:
              Icons.currency_rupee,
            ),

            const SizedBox(
              height: 20,
            ),

            Text(
              "Finance Vendors (${vendors.length})",

              style:
              const TextStyle(
                fontSize: 18,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 14,
            ),

            if (vendors.isEmpty)
              const Padding(
                padding:
                EdgeInsets.only(
                  top: 50,
                ),
                child: Center(
                  child: Text(
                    "No Vendors Found",
                  ),
                ),
              ),

            ...vendors.map(
                  (vendor) =>
                  Padding(
                    padding:
                    const EdgeInsets.only(
                      bottom: 14,
                    ),
                    child:
                    FinanceVendorCard(
                      vendor:
                      vendor,

                      onTap: () async {
                        await Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder:
                                (_) => FinanceVendorDetailScreen(vendor: vendor,),
                          ),
                        );
                        ref
                            .read(financeVendorProvider.notifier)
                            .load();
                      },
                    ),
                  ),
            ),
          ],
        ),
      ),

      floatingActionButton:
      FloatingActionButton.extended(
        onPressed: () {

          showModalBottomSheet(
            context: context,

            isScrollControlled:
            true,

            builder: (_) =>
            const AddFinanceVendorSheet(),
          );
        },

        icon: const Icon(
          Icons.add,
        ),

        label: const Text(
          "Add Entry",
        ),
      ),
    );
  }
}