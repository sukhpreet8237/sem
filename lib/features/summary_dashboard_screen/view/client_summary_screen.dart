import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/client/client_exhibition_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/client/client_info_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/client/client_total_cards.dart';

import '../summary_viewmodel/client_summary_viewmodel.dart';




class ClientSummaryScreen extends ConsumerWidget {
  final String clientId;

  const ClientSummaryScreen({
    super.key,
    required this.clientId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(
      clientSummaryProvider(clientId),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Client Summary",
        ),
        centerTitle: true,
      ),

      body: summary.when(
        // ======================================================
        // LOADING
        // ======================================================

        loading: () {
          return const Center(
            child: CircularProgressIndicator(),
          );
        },

        // ======================================================
        // ERROR
        // ======================================================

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
                    "Failed to load client summary",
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
                        clientSummaryProvider(
                          clientId,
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

        // ======================================================
        // DATA
        // ======================================================

        data: (data) {
          return RefreshIndicator(
            onRefresh: () async {
              // Remove old provider result.
              ref.invalidate(
                clientSummaryProvider(
                  clientId,
                ),
              );

              // Fetch latest result.
              await ref.read(
                clientSummaryProvider(
                  clientId,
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
                  // ==================================================
                  // CLIENT INFORMATION
                  // ==================================================

                  ClientInfoCard(
                    client: data.client,
                  ),

                  const SizedBox(height: 8),

                  // ==================================================
                  // OVERALL FINANCIAL TOTALS
                  // ==================================================

                  ClientTotalsCard(
                    totals: data.totals,
                  ),

                  const SizedBox(height: 20),

                  // ==================================================
                  // EXHIBITIONS TITLE
                  // ==================================================

                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          "Exhibition Summary",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),

                      // Number of exhibitions.
                      Container(
                        padding:
                        const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color:
                          Colors.blue.withOpacity(.10),
                          borderRadius:
                          BorderRadius.circular(20),
                        ),
                        child: Text(
                          data.exhibitions.length
                              .toString(),
                          style: const TextStyle(
                            fontWeight:
                            FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // ==================================================
                  // EXHIBITION LIST
                  // ==================================================

                  if (data.exhibitions.isEmpty)
                    Container(
                      width: double.infinity,
                      padding:
                      const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.grey
                            .withOpacity(.08),
                        borderRadius:
                        BorderRadius.circular(12),
                      ),
                      child: const Column(
                        children: [
                          Icon(
                            Icons.event_busy,
                            size: 40,
                            color: Colors.grey,
                          ),

                          SizedBox(height: 10),

                          Text(
                            "No exhibition summary available",
                            textAlign:
                            TextAlign.center,
                          ),
                        ],
                      ),
                    )
                  else
                    ...data.exhibitions.map(
                          (exhibition) =>
                          ClientExhibitionCard(
                            exhibition: exhibition,
                          ),
                    ),

                  // ==================================================
                  // API NOTE
                  // ==================================================

                  if (data.note.isNotEmpty) ...[
                    const SizedBox(height: 8),

                    Container(
                      width: double.infinity,
                      padding:
                      const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.orange
                            .withOpacity(.08),
                        borderRadius:
                        BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.orange
                              .withOpacity(.30),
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
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,
                              children: [
                                const Text(
                                  "Important Note",
                                  style: TextStyle(
                                    fontWeight:
                                    FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(
                                  height: 5,
                                ),

                                Text(
                                  data.note,
                                  style:
                                  const TextStyle(
                                    fontSize: 13,
                                    height: 1.4,
                                  ),
                                ),
                              ],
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