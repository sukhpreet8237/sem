import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/summary_viewmodel/supervisor_summary_viewmodel.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/supervisor/supervisor_eexhibition_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/supervisor/supervisor_info_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/supervisor/supervisor_summary_total_cards.dart';

class SupervisorSummaryScreen extends ConsumerWidget {
  final String supervisorId;

  const SupervisorSummaryScreen({
    super.key,
    required this.supervisorId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(
      supervisorSummaryProvider(supervisorId),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Supervisor Summary",
        ),
        centerTitle: true,
      ),

      body: summary.when(
        // ============================================
        // LOADING
        // ============================================

        loading: () {
          return const Center(
            child: CircularProgressIndicator(),
          );
        },

        // ============================================
        // ERROR
        // ============================================

        error: (error, stackTrace) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 50,
                    color: Colors.red,
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    "Failed to load supervisor summary",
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
                        supervisorSummaryProvider(
                          supervisorId,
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

        // ============================================
        // SUCCESS
        // ============================================

        data: (data) {
          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(
                supervisorSummaryProvider(
                  supervisorId,
                ),
              );

              await ref.read(
                supervisorSummaryProvider(
                  supervisorId,
                ).future,
              );
            },

            child: SingleChildScrollView(
              physics:
              const AlwaysScrollableScrollPhysics(),

              padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + MediaQuery.of(context).padding.bottom),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [
                  // ====================================
                  // SUPERVISOR INFORMATION
                  // ====================================

                  SupervisorInfoCard(
                    supervisor: data.supervisor,
                  ),

                  const SizedBox(height: 8),

                  // ====================================
                  // OVERALL TOTALS
                  // ====================================

                  SupervisorSummaryTotalsCard(
                    totals: data.totals,
                  ),

                  const SizedBox(height: 20),

                  // ====================================
                  // EXHIBITION ACTIVITY HEADING
                  // ====================================

                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          "Exhibition Activity",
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
                          color:
                          Colors.blue.withOpacity(
                            .10,
                          ),
                          borderRadius:
                          BorderRadius.circular(20),
                        ),
                        child: Text(
                          data.byExhibition.length
                              .toString(),
                          style: const TextStyle(
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // ====================================
                  // EMPTY EXHIBITIONS
                  // ====================================

                  if (data.byExhibition.isEmpty)
                    const Card(
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: Center(
                          child: Text(
                            "No exhibition activity available",
                          ),
                        ),
                      ),
                    )

                  // ====================================
                  // EXHIBITION LIST
                  // ====================================

                  else
                    ...data.byExhibition.map(
                          (exhibition) =>
                          SupervisorExhibitionCard(
                            exhibition: exhibition,
                          ),
                    ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}