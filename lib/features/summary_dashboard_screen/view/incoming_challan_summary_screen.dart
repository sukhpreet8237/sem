import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/summary_viewmodel/incoming_challan_summary_view_model.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/incoming_challan/incoming_challan_total_cards.dart';
import 'package:sem_group_new/shared/widgets/app_dropdown.dart';
import '../widgets/incoming_challan/incoming_monthly_challan_card.dart';

class IncomingChallanSummaryScreen
    extends ConsumerStatefulWidget {
  const IncomingChallanSummaryScreen({
    super.key,
  });

  @override
  ConsumerState<IncomingChallanSummaryScreen>
  createState() =>
      _IncomingChallanSummaryScreenState();
}

class _IncomingChallanSummaryScreenState
    extends ConsumerState<IncomingChallanSummaryScreen> {

  // ============================================================
  // SELECTED MONTH / YEAR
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
  // INIT
  // ============================================================

  @override
  void initState() {
    super.initState();

    final now = DateTime.now();

    selectedMonth = now.month;
    selectedYear = now.year;
  }

  // ============================================================
  // YEARS
  // ============================================================

  List<int> get years {
    final currentYear = DateTime.now().year;

    return List.generate(
      7,
          (index) => currentYear - 5 + index,
    );
  }

  @override
  Widget build(BuildContext context) {

    // ==========================================================
    // CREATE PROVIDER PARAMETERS
    // ==========================================================

    final params = IncomingChallanSummaryParams(
      year: selectedYear,
      month: selectedMonth,
    );

    // ==========================================================
    // WATCH API
    // ==========================================================

    final summaryAsync = ref.watch(
      incomingChallanSummaryProvider(params),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Incoming Challan Summary",
        ),
        centerTitle: true,
      ),

      body: Column(
        children: [

          // ====================================================
          // MONTH / YEAR FILTER
          // ====================================================

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [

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
                        // MONTH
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
                        // YEAR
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
          // API RESULT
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
                          "Failed to load incoming challan summary",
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

                        ElevatedButton.icon(
                          onPressed: () {
                            ref.invalidate(
                              incomingChallanSummaryProvider(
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
                      incomingChallanSummaryProvider(
                        params,
                      ),
                    );

                    await ref.read(
                      incomingChallanSummaryProvider(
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
                      // PERIOD HEADER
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
                      // TOTALS
                      // =========================================

                      IncomingChallanTotalsCard(
                        totals: data.summary,
                      ),

                      const SizedBox(height: 8),

                      // =========================================
                      // CHALLANS TITLE
                      // =========================================

                      Row(
                        children: [

                          const Expanded(
                            child: Text(
                              "Incoming Challans",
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
                              color: Colors.blue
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
                      // EMPTY CHALLANS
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
                                  Icons.inbox_outlined,
                                  size: 50,
                                  color: Colors.grey,
                                ),

                                SizedBox(height: 12),

                                Text(
                                  "No incoming challans found for this month",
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

                      // =========================================
                      // CHALLAN LIST
                      // =========================================

                      else
                        ...data.challans.map(
                              (challan) =>
                              IncomingMonthlyChallanCard(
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