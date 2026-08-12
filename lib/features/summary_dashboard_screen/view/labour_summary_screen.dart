import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/model/labour_summary_model.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/summary_viewmodel/labour_summary_viewmodel.dart';
import '../widgets/labour/labour_exhibition_card.dart';
import '../widgets/labour/labour_summary_totals_card.dart';

class LabourSummaryScreen extends ConsumerWidget {
  final String labourId;

  const LabourSummaryScreen({
    super.key,
    required this.labourId,
  });

  @override
  Widget build(
      BuildContext context,
      WidgetRef ref,
      ) {
    final summaryAsync = ref.watch(
      labourSummaryProvider(labourId),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Labour Summary",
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
                    "Failed to load labour summary",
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
                        labourSummaryProvider(
                          labourId,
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
          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(
                labourSummaryProvider(
                  labourId,
                ),
              );

              await ref.read(
                labourSummaryProvider(
                  labourId,
                ).future,
              );
            },

            child: ListView(
              physics:
              const AlwaysScrollableScrollPhysics(),

              padding: const EdgeInsets.all(16),

              children: [
                // ===============================================
                // LABOUR INFORMATION
                // ===============================================

                _LabourInfoCard(
                  labour: summary.labour,
                ),

                const SizedBox(height: 16),

                // ===============================================
                // GRAND TOTALS
                // ===============================================

                LabourSummaryTotalsCard(
                  totals: summary.totals,
                ),

                // ===============================================
                // EXHIBITIONS HEADER
                // ===============================================

                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        "Exhibitions",
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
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
                        Colors.indigo.withOpacity(.10),
                        borderRadius:
                        BorderRadius.circular(20),
                      ),
                      child: Text(
                        summary.byExhibition.length
                            .toString(),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // ===============================================
                // NO EXHIBITIONS
                // ===============================================

                if (summary.byExhibition.isEmpty)
                  const _EmptyExhibitions()

                // ===============================================
                // EXHIBITION LIST
                // ===============================================

                else
                  ...summary.byExhibition.map(
                        (exhibition) {
                      return LabourExhibitionCard(
                        exhibition: exhibition,
                      );
                    },
                  ),

                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }
}

// =============================================================
// LABOUR INFO CARD
// =============================================================

class _LabourInfoCard extends StatelessWidget {
  final LabourSummaryInfo labour;

  const _LabourInfoCard({
    required this.labour,
  });

  Widget detailRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    if (value.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(
        top: 9,
      ),
      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 18,
            color: Colors.blueGrey,
          ),

          const SizedBox(width: 9),

          Text(
            "$title: ",
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black54,
            ),
          ),

          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            // ==================================================
            // NAME
            // ==================================================

            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color:
                    Colors.indigo.withOpacity(.10),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.engineering_outlined,
                    color: Colors.indigo,
                    size: 25,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        labour.name.isEmpty
                            ? "Unknown Labour"
                            : labour.name,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      if (labour.labourType
                          .isNotEmpty) ...[
                        const SizedBox(height: 5),

                        Container(
                          padding:
                          const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue
                                .withOpacity(.08),
                            borderRadius:
                            BorderRadius.circular(
                              20,
                            ),
                          ),
                          child: Text(
                            labour.labourType,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight:
                              FontWeight.w600,
                              color: Colors.blue,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),

            // ==================================================
            // PHONE
            // ==================================================

            detailRow(
              icon: Icons.phone_outlined,
              title: "Phone",
              value: labour.phoneNumber,
            ),

            // ==================================================
            // ADDRESS
            // ==================================================

            detailRow(
              icon: Icons.location_on_outlined,
              title: "Address",
              value: labour.address,
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================
// EMPTY EXHIBITIONS
// =============================================================

class _EmptyExhibitions extends StatelessWidget {
  const _EmptyExhibitions();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: 35,
        horizontal: 20,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.grey.withOpacity(.20),
        ),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.event_busy_outlined,
            size: 45,
            color: Colors.grey,
          ),

          SizedBox(height: 10),

          Text(
            "No exhibition data available",
            style: TextStyle(
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}