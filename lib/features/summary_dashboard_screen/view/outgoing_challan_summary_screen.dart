import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/summary_viewmodel/outgoing_challan_summary_viemodel.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/outgoing_challan/outgoing_challan_total_crads.dart';
import 'package:sem_group_new/shared/widgets/app_dropdown.dart';
import '../widgets/outgoing_challan/outgoing_monthly_challan_card.dart';

class OutgoingChallanSummaryScreen
    extends ConsumerStatefulWidget {
  const OutgoingChallanSummaryScreen({
    super.key,
  });

  @override
  ConsumerState<OutgoingChallanSummaryScreen>
  createState() =>
      _OutgoingChallanSummaryScreenState();
}

class _OutgoingChallanSummaryScreenState
    extends ConsumerState<OutgoingChallanSummaryScreen> {

  // ============================================================
  // SELECTED MONTH + YEAR
  // ============================================================

  late int selectedMonth;
  late int selectedYear;

  final List<String> months = const [
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December",
  ];

  // ============================================================
  // INITIAL VALUE
  // ============================================================

  @override
  void initState() {
    super.initState();

    final now = DateTime.now();

    selectedMonth = now.month;
    selectedYear = now.year;
  }

  // ============================================================
  // YEAR LIST
  // ============================================================

  List<int> get years {
    final currentYear = DateTime.now().year;

    return List.generate(
      7,
          (index) => currentYear - 5 + index,
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {

    // ==========================================================
    // PROVIDER PARAMETERS
    // ==========================================================

    final params = OutgoingChallanSummaryParams(
      year: selectedYear,
      month: selectedMonth,
    );

    // ==========================================================
    // WATCH PROVIDER
    // ==========================================================

    final summaryAsync = ref.watch(
      outgoingChallanSummaryProvider(params),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Outgoing Challan Summary",
        ),
        centerTitle: true,
      ),

      body: Column(
        children: [

          // ====================================================
          // MONTH + YEAR FILTER
          // ====================================================

          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [

                    // ===========================================
                    // FILTER TITLE
                    // ===========================================

                    const Row(
                      children: [
                        Icon(
                          Icons.filter_alt_outlined,
                        ),

                        SizedBox(width: 8),

                        Text(
                          "Select Period",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    Row(
                      children: [

                        // =======================================
                        // MONTH DROPDOWN
                        // =======================================

                        Expanded(
                          child:
                          AppDropdown<int>(
                            value: selectedMonth,
                            label: "Month",
                            prefixIcon: Icons.calendar_month,
                            searchHint: "Search month...",

                            items: List.generate(12, (index) => index + 1),
                            itemLabel: (monthNumber) => months[monthNumber - 1],

                            onChanged: (value) {
                              if (value == null) {
                                return;
                              }

                              setState(() {
                                selectedMonth = value;
                              });
                            },
                          ),
                        ),

                        const SizedBox(width: 12),

                        // =======================================
                        // YEAR DROPDOWN
                        // =======================================

                        Expanded(
                          child:
                          AppDropdown<int>(
                            value: selectedYear,
                            label: "Year",
                            prefixIcon: Icons.date_range,
                            searchHint: "Search year...",

                            items: years,
                            itemLabel: (year) => year.toString(),

                            onChanged: (value) {
                              if (value == null) {
                                return;
                              }

                              setState(() {
                                selectedYear = value;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ====================================================
          // SUMMARY DATA
          // ====================================================

          Expanded(
            child: summaryAsync.when(

              // =================================================
              // LOADING
              // =================================================

              loading: () {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              },

              // =================================================
              // ERROR
              // =================================================

              error: (error, stackTrace) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment:
                      MainAxisAlignment.center,
                      children: [

                        const Icon(
                          Icons.error_outline,
                          size: 55,
                          color: Colors.red,
                        ),

                        const SizedBox(height: 16),

                        const Text(
                          "Failed to load outgoing challan summary",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          error.toString(),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 20),

                        // =======================================
                        // RETRY
                        // =======================================

                        ElevatedButton.icon(
                          onPressed: () {
                            ref.invalidate(
                              outgoingChallanSummaryProvider(
                                params,
                              ),
                            );
                          },
                          icon: const Icon(
                            Icons.refresh,
                          ),
                          label: const Text(
                            "Retry",
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },

              // =================================================
              // SUCCESS
              // =================================================

              data: (data) {
                return RefreshIndicator(
                  onRefresh: () async {

                    ref.invalidate(
                      outgoingChallanSummaryProvider(
                        params,
                      ),
                    );

                    await ref.read(
                      outgoingChallanSummaryProvider(
                        params,
                      ).future,
                    );
                  },

                  child: ListView(
                    physics:
                    const AlwaysScrollableScrollPhysics(),

                    padding: const EdgeInsets.fromLTRB(
                      16,
                      0,
                      16,
                      30,
                    ),

                    children: [

                      // =========================================
                      // PERIOD
                      // =========================================

                      Card(
                        child: Padding(
                          padding:
                          const EdgeInsets.all(16),
                          child: Row(
                            children: [

                              const CircleAvatar(
                                child: Icon(
                                  Icons.calendar_today,
                                ),
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [

                                    const Text(
                                      "Showing Summary For",
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                    ),

                                    const SizedBox(height: 3),

                                    Text(
                                      "${data.filter.monthName} ${data.filter.year}",
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight:
                                        FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // =========================================
                      // TOTAL SUMMARY
                      // =========================================

                      OutgoingChallanTotalsCard(
                        totals: data.summary,
                      ),

                      const SizedBox(height: 8),

                      // =========================================
                      // CHALLANS HEADER
                      // =========================================

                      Row(
                        children: [

                          const Expanded(
                            child: Text(
                              "Outgoing Challans",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ),

                          Container(
                            padding:
                            const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.deepOrange
                                  .withOpacity(.10),
                              borderRadius:
                              BorderRadius.circular(20),
                            ),
                            child: Text(
                              data.challans.length
                                  .toString(),
                              style: const TextStyle(
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // =========================================
                      // EMPTY LIST
                      // =========================================

                      if (data.challans.isEmpty)

                        const Card(
                          child: Padding(
                            padding:
                            EdgeInsets.symmetric(
                              vertical: 40,
                              horizontal: 20,
                            ),
                            child: Column(
                              children: [

                                Icon(
                                  Icons.outbox_outlined,
                                  size: 50,
                                  color: Colors.grey,
                                ),

                                SizedBox(height: 12),

                                Text(
                                  "No outgoing challans found for this month",
                                  textAlign:
                                  TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )

                      else

                      // =======================================
                      // CHALLAN LIST
                      // =======================================

                        ...data.challans.map(
                              (challan) =>
                              OutgoingMonthlyChallanCard(
                                challan: challan,
                              ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}