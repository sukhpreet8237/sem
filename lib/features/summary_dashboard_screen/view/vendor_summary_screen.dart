import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/summary_viewmodel/vendor_summary_viewmodel.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/vendor/vendor_exhibition_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/vendor/vendor_info_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/vendor/vendor_summary_total__cards.dart';


class VendorSummaryScreen extends ConsumerWidget {
  final String vendorId;

  const VendorSummaryScreen({
    super.key,
    required this.vendorId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(
      vendorSummaryProvider(vendorId),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Vendor Summary",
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
                mainAxisAlignment:
                MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 50,
                    color: Colors.red,
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    "Failed to load vendor summary",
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
                        vendorSummaryProvider(
                          vendorId,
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
                vendorSummaryProvider(
                  vendorId,
                ),
              );

              await ref.read(
                vendorSummaryProvider(
                  vendorId,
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
                  // VENDOR INFORMATION
                  // ====================================

                  VendorInfoCard(
                    vendor: data.vendor,
                  ),

                  const SizedBox(height: 8),

                  // ====================================
                  // VENDOR TOTALS
                  // ====================================

                  VendorSummaryTotalsCard(
                    totals: data.totals,
                  ),

                  const SizedBox(height: 20),

                  // ====================================
                  // EXHIBITION ACTIVITY TITLE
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
                          Colors.purple.withOpacity(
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
                  // EXHIBITION LIST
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
                  else
                    ...data.byExhibition.map(
                          (exhibition) =>
                          VendorExhibitionCard(
                            exhibition: exhibition,
                          ),
                    ),

                  // ====================================
                  // API NOTE
                  // ====================================

                  if (data.note.isNotEmpty) ...[
                    const SizedBox(height: 8),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color:
                        Colors.orange.withOpacity(.08),
                        borderRadius:
                        BorderRadius.circular(12),
                        border: Border.all(
                          color:
                          Colors.orange.withOpacity(.3),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.info_outline,
                            color: Colors.orange,
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: Text(
                              data.note,
                              style: const TextStyle(
                                fontSize: 13,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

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