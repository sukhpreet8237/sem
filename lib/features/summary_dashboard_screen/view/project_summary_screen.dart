import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/project_summary/project_exhibition_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/project_summary/project_expense_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/project_summary/project_financial_overview_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/project_summary/project_highlights_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/project_summary/project_logistics_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/project_summary/project_new_clients_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/project_summary/project_revenue_card.dart';

import '../summary_viewmodel/project_summary_viewmodel.dart';



class ProjectSummaryScreen extends ConsumerWidget {
  final int year;
  final int month;

  const ProjectSummaryScreen({
    super.key,
    required this.year,
    required this.month,
  });

  @override
  Widget build(
      BuildContext context,
      WidgetRef ref,
      ) {
    final summaryAsync = ref.watch(
      projectSummaryProvider(
        ProjectSummaryParams(
          year: year,
          month: month,
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Project Summary",
        ),
      ),

      body: summaryAsync.when(
        // =====================================================
        // LOADING
        // =====================================================

        loading: () {
          return const Center(
            child: CircularProgressIndicator(),
          );
        },

        // =====================================================
        // ERROR
        // =====================================================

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
                    "Failed to load project summary",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    error.toString(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton.icon(
                    onPressed: () {
                      ref.invalidate(
                        projectSummaryProvider(
                          ProjectSummaryParams(
                            year: year,
                            month: month,
                          ),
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

        // =====================================================
        // SUCCESS
        // =====================================================

        data: (summary) {
          final data = summary.data;

          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(
                projectSummaryProvider(
                  ProjectSummaryParams(
                    year: year,
                    month: month,
                  ),
                ),
              );

              await ref.read(
                projectSummaryProvider(
                  ProjectSummaryParams(
                    year: year,
                    month: month,
                  ),
                ).future,
              );
            },

            child: ListView(
              physics:
              const AlwaysScrollableScrollPhysics(),

              padding: const EdgeInsets.all(16),

              children: [
                // ===============================================
                // MONTH HEADER
                // ===============================================

                _ProjectMonthHeader(
                  monthName:
                  summary.filter.monthName,
                  year: summary.filter.year,
                ),

                const SizedBox(height: 16),

                // ===============================================
                // FINANCIAL OVERVIEW
                // ===============================================

                ProjectFinancialOverviewCard(
                  revenue: data.revenue,
                  expenses: data.expenses,
                  profit: data.profit,
                ),

                // ===============================================
                // REVENUE
                // ===============================================

                ProjectRevenueCard(
                  revenue: data.revenue,
                ),

                // ===============================================
                // EXPENSES
                // ===============================================

                ProjectExpenseCard(
                  expenses: data.expenses,
                ),

                // ===============================================
                // EXHIBITIONS
                // ===============================================

                ProjectExhibitionCard(
                  exhibitions:
                  data.exhibitions,
                ),

                // ===============================================
                // LOGISTICS
                // ===============================================

                ProjectLogisticsCard(
                  logistics: data.logistics,
                ),

                // ===============================================
                // NEW CLIENTS
                // ===============================================

                ProjectNewClientsCard(
                  newClients:
                  data.newClients,
                ),

                // ===============================================
                // HIGHLIGHTS
                // ===============================================

                ProjectHighlightsCard(
                  highlights:
                  data.highlights,
                ),

                // ===============================================
                // API NOTES
                // ===============================================

                if (summary.notes.isNotEmpty)
                  _ProjectNotesCard(
                    notes: summary.notes,
                  ),

                const SizedBox(height: 20
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// =============================================================
// MONTH HEADER
// =============================================================

class _ProjectMonthHeader extends StatelessWidget {
  final String monthName;
  final int year;

  const _ProjectMonthHeader({
    required this.monthName,
    required this.year,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.indigo.withOpacity(.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.indigo.withOpacity(.15),
        ),
      ),
      child: Row(
        children: [
          // ====================================================
          // ICON
          // ====================================================

          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color:
              Colors.indigo.withOpacity(.12),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.calendar_month_outlined,
              color: Colors.indigo,
              size: 25,
            ),
          ),

          const SizedBox(width: 13),

          // ====================================================
          // DATE
          // ====================================================

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                const Text(
                  "Monthly Project Summary",
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  "$monthName $year",
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================
// NOTES CARD
// =============================================================

class _ProjectNotesCard extends StatelessWidget {
  final List<String> notes;

  const _ProjectNotesCard({
    required this.notes,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(
        bottom: 16,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: Colors.blueGrey,
                ),

                SizedBox(width: 8),

                Text(
                  "Notes",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            ...notes.map(
                  (note) {
                return Padding(
                  padding: const EdgeInsets.only(
                    bottom: 10,
                  ),
                  child: Row(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding:
                        EdgeInsets.only(top: 6),
                        child: Icon(
                          Icons.circle,
                          size: 6,
                          color: Colors.blueGrey,
                        ),
                      ),

                      const SizedBox(width: 9),

                      Expanded(
                        child: Text(
                          note,
                          style: const TextStyle(
                            fontSize: 13,
                            height: 1.4,
                            color: Colors.black54,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}