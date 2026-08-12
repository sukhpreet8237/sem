// // ─── lib/features/auth/transporter/transporter_exhibitions_screen.dart ───
//
// import 'package:flutter/material.dart';
// import 'package:sem_group_new/features/auth/model/transporter_model.dart';
// import 'package:sem_group_new/features/auth/view/transporter_transaction_screen.dart';
// import 'package:sem_group_new/theme/app_colors.dart';
//
// class TransporterExhibitionsScreen extends StatelessWidget {
//   final TransporterModel transporter;
//
//   const TransporterExhibitionsScreen(
//       {super.key, required this.transporter});
//
//   String get _initials {
//     final parts = transporter.name.trim().split(' ');
//     if (parts.length >= 2) {
//       return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
//     }
//     return transporter.name.isNotEmpty
//         ? transporter.name[0].toUpperCase()
//         : 'T';
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       body: CustomScrollView(
//         slivers: [
//           // ── APP BAR ───────────────────────────────────────────────
//           SliverAppBar(
//             expandedHeight: 160,
//             pinned: true,
//             backgroundColor: AppColors.primary,
//             foregroundColor: Colors.white,
//             elevation: 0,
//             leading: IconButton(
//               icon: const Icon(Icons.arrow_back_ios_rounded,
//                   color: Colors.white, size: 20),
//               onPressed: () => Navigator.pop(context),
//             ),
//             flexibleSpace: FlexibleSpaceBar(
//               titlePadding:
//               const EdgeInsets.only(left: 20, bottom: 14),
//               title: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     transporter.name,
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w800,
//                     ),
//                   ),
//                   Text(
//                     "${transporter.exhibitions.length} Exhibitions",
//                     style: TextStyle(
//                         color: Colors.white.withOpacity(0.75),
//                         fontSize: 11),
//                   ),
//                 ],
//               ),
//               background: Stack(
//                 fit: StackFit.expand,
//                 children: [
//                   Container(
//                     decoration: const BoxDecoration(
//                       gradient: LinearGradient(
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                         colors: [Color(0xFF0D9488), Color(0xFF0F766E)],
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     right: -30,
//                     top: -20,
//                     child: Container(
//                       width: 160,
//                       height: 160,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.white.withOpacity(0.06),
//                       ),
//                     ),
//                   ),
//                   // Initials avatar
//                   Positioned(
//                     right: 20,
//                     bottom: 40,
//                     child: Container(
//                       width: 60,
//                       height: 60,
//                       decoration: BoxDecoration(
//                         color: Colors.white.withOpacity(0.15),
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       child: Center(
//                         child: Text(
//                           _initials,
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 22,
//                             fontWeight: FontWeight.w800,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           // ── STATS ROW ─────────────────────────────────────────────
//           SliverToBoxAdapter(
//             child: _StatsRow(transporter: transporter),
//           ),
//
//           // ── EXHIBITIONS LIST ──────────────────────────────────────
//           if (transporter.exhibitions.isEmpty)
//             const SliverFillRemaining(
//               child: _EmptyExhibitions(),
//             )
//           else
//             SliverPadding(
//               padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
//               sliver: SliverList(
//                 delegate: SliverChildBuilderDelegate(
//                       (ctx, i) {
//                     final ex = transporter.exhibitions[i];
//                     final relatedTxns = transporter.transactions
//                         .where(
//                             (t) => t.exhibitionName == ex.name)
//                         .toList();
//
//                     return _ExhibitionCard(
//                       exhibition: ex,
//                       transactionCount: relatedTxns.length,
//                       transactionTotal: relatedTxns.fold(
//                           0, (sum, t) => sum + t.totalAmount),
//                       index: i,
//                       onTap: () => Navigator.push(
//                         ctx,
//                         MaterialPageRoute(
//                           builder: (_) =>
//                               TransporterTransactionsScreen(
//                                 transporter: transporter,
//                                 exhibition: ex,
//                                 transactions: relatedTxns,
//                               ),
//                         ),
//                       ),
//                     );
//                   },
//                   childCount: transporter.exhibitions.length,
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }
//
// // ── Stats Row ──────────────────────────────────────────────────────────────
//
// class _StatsRow extends StatelessWidget {
//   final TransporterModel transporter;
//   const _StatsRow({required this.transporter});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: AppColors.surface,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: AppColors.border),
//         boxShadow: [
//           BoxShadow(
//             color: AppColors.primary.withOpacity(0.05),
//             blurRadius: 10,
//             offset: const Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           _StatItem(
//             icon: Icons.phone_outlined,
//             label: "Phone",
//             value: transporter.phone,
//             color: AppColors.primary,
//           ),
//           _VerticalDivider(),
//           _StatItem(
//             icon: Icons.receipt_long_outlined,
//             label: "Transactions",
//             value: "${transporter.transactions.length}",
//             color: const Color(0xFF0891B2),
//           ),
//           _VerticalDivider(),
//           _StatItem(
//             icon: Icons.currency_rupee_rounded,
//             label: "Total Paid",
//             value: "₹${transporter.overallTotal}",
//             color: const Color(0xFF059669),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _StatItem extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final String value;
//   final Color color;
//
//   const _StatItem({
//     required this.icon,
//     required this.label,
//     required this.value,
//     required this.color,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Column(
//         children: [
//           Icon(icon, color: color, size: 18),
//           const SizedBox(height: 4),
//           Text(
//             value,
//             style: TextStyle(
//                 fontSize: 13,
//                 fontWeight: FontWeight.w700,
//                 color: color),
//             overflow: TextOverflow.ellipsis,
//           ),
//           Text(
//             label,
//             style: const TextStyle(
//                 fontSize: 10, color: AppColors.textSecondary),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _VerticalDivider extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 1,
//       height: 40,
//       color: AppColors.border,
//       margin: const EdgeInsets.symmetric(horizontal: 4),
//     );
//   }
// }
//
// // ── Exhibition Card ────────────────────────────────────────────────────────
//
// class _ExhibitionCard extends StatelessWidget {
//   final TransporterExhibition exhibition;
//   final int transactionCount;
//   final int transactionTotal;
//   final int index;
//   final VoidCallback onTap;
//
//   const _ExhibitionCard({
//     required this.exhibition,
//     required this.transactionCount,
//     required this.transactionTotal,
//     required this.index,
//     required this.onTap,
//   });
//
//   static const _accentColors = [
//     Color(0xFF0D9488),
//     Color(0xFF0891B2),
//     Color(0xFF7C3AED),
//     Color(0xFFDB2777),
//     Color(0xFFD97706),
//   ];
//
//   Color get _accent => _accentColors[index % _accentColors.length];
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 12),
//         decoration: BoxDecoration(
//           color: AppColors.surface,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: AppColors.border),
//           boxShadow: [
//             BoxShadow(
//               color: _accent.withOpacity(0.06),
//               blurRadius: 10,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(16),
//           child: Column(
//             children: [
//               // Header
//               Container(
//                 padding: const EdgeInsets.all(14),
//                 decoration:
//                 BoxDecoration(color: _accent.withOpacity(0.05)),
//                 child: Row(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.all(10),
//                       decoration: BoxDecoration(
//                         color: _accent.withOpacity(0.12),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Icon(Icons.store_rounded,
//                           color: _accent, size: 20),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             exhibition.name,
//                             style: const TextStyle(
//                               fontSize: 15,
//                               fontWeight: FontWeight.w700,
//                               color: AppColors.textPrimary,
//                             ),
//                           ),
//                           Text(
//                             exhibition.venue,
//                             style: const TextStyle(
//                                 fontSize: 12,
//                                 color: AppColors.textSecondary),
//                           ),
//                         ],
//                       ),
//                     ),
//                     Icon(Icons.chevron_right_rounded,
//                         color: _accent.withOpacity(0.5)),
//                   ],
//                 ),
//               ),
//               // Details
//               Padding(
//                 padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
//                 child: Column(
//                   children: [
//                     _DetailRow(
//                         icon: Icons.calendar_today_outlined,
//                         text:
//                         "${exhibition.startDate}  →  ${exhibition.endDate}"),
//                     const SizedBox(height: 4),
//                     _DetailRow(
//                         icon: Icons.location_on_outlined,
//                         text:
//                         "${exhibition.city}, ${exhibition.state}"),
//                     const SizedBox(height: 10),
//                     Row(
//                       children: [
//                         _MiniStat(
//                             label: "Transactions",
//                             value: "$transactionCount",
//                             color: _accent),
//                         const SizedBox(width: 8),
//                         _MiniStat(
//                             label: "Total Spent",
//                             value: "₹$transactionTotal",
//                             color: const Color(0xFF059669)),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class _DetailRow extends StatelessWidget {
//   final IconData icon;
//   final String text;
//   const _DetailRow({required this.icon, required this.text});
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Icon(icon, size: 12, color: AppColors.textSecondary),
//         const SizedBox(width: 6),
//         Expanded(
//           child: Text(text,
//               style: const TextStyle(
//                   fontSize: 12, color: AppColors.textSecondary)),
//         ),
//       ],
//     );
//   }
// }
//
// class _MiniStat extends StatelessWidget {
//   final String label;
//   final String value;
//   final Color color;
//   const _MiniStat(
//       {required this.label,
//         required this.value,
//         required this.color});
//
//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Container(
//         padding:
//         const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
//         decoration: BoxDecoration(
//           color: color.withOpacity(0.08),
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: Row(
//           children: [
//             Text(value,
//                 style: TextStyle(
//                     fontSize: 13,
//                     fontWeight: FontWeight.w700,
//                     color: color)),
//             const SizedBox(width: 6),
//             Text(label,
//                 style: TextStyle(
//                     fontSize: 10, color: color.withOpacity(0.7))),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class _EmptyExhibitions extends StatelessWidget {
//   const _EmptyExhibitions();
//
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(24),
//             decoration: BoxDecoration(
//               color: AppColors.primary.withOpacity(0.07),
//               shape: BoxShape.circle,
//             ),
//             child: const Icon(Icons.store_outlined,
//                 size: 52, color: AppColors.primary),
//           ),
//           const SizedBox(height: 16),
//           const Text("No exhibitions assigned",
//               style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w700,
//                   color: AppColors.textPrimary)),
//           const SizedBox(height: 6),
//           const Text(
//             "This transporter hasn't been\nassigned to any exhibition yet",
//             style: TextStyle(
//                 fontSize: 13, color: AppColors.textSecondary),
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     );
//   }
// }






// ─── lib/features/auth/transporter/transporter_exhibitions_screen.dart ───

import 'package:flutter/material.dart';
import 'package:sem_group_new/features/auth/model/transporter_model.dart';
import 'package:sem_group_new/features/auth/repository/transporter_repository.dart';
import 'package:sem_group_new/features/auth/view/transporter_transaction_screen.dart';
import 'package:sem_group_new/theme/app_colors.dart';

class TransporterExhibitionsScreen
    extends StatefulWidget {

  final TransporterModel transporter;

  const TransporterExhibitionsScreen({
    super.key,
    required this.transporter,
  });

  @override
  State<TransporterExhibitionsScreen>
  createState() =>
      _TransporterExhibitionsScreenState();
}

class _TransporterExhibitionsScreenState
    extends State<
        TransporterExhibitionsScreen> {

  late TransporterModel _transporter;

  @override
  void initState() {
    super.initState();
    _transporter = widget.transporter;
  }

  Future<void> _refresh() async {
    final fresh = await TransporterRepository()
        .getDetail(_transporter.id);
    if (mounted) {
      setState(() => _transporter = fresh);
    }
  }

  String get _initials {

    final parts =
    _transporter.name
        .trim()
        .split(' ');

    if (parts.length >= 2) {

      return '${parts[0][0]}${parts[1][0]}'
          .toUpperCase();
    }

    return _transporter
        .name
        .isNotEmpty
        ? _transporter
        .name[0]
        .toUpperCase()
        : 'T';
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      AppColors.background,

      body: RefreshIndicator(

        onRefresh: _refresh,

        child: CustomScrollView(

        slivers: [

          /// APP BAR
          SliverAppBar(

            expandedHeight: 160,

            pinned: true,

            backgroundColor:
            AppColors.primary,

            foregroundColor:
            Colors.white,

            elevation: 0,

            leading: IconButton(

              icon: const Icon(
                Icons
                    .arrow_back_ios_rounded,

                color: Colors.white,
                size: 20,
              ),

              onPressed: () =>
                  Navigator.pop(
                    context,
                  ),
            ),

            flexibleSpace:
            FlexibleSpaceBar(

              titlePadding:
              const EdgeInsets.only(
                left: 20,
                bottom: 14,
              ),

              title: Column(

                mainAxisSize:
                MainAxisSize.min,

                crossAxisAlignment:
                CrossAxisAlignment
                    .start,

                children: [

                  Text(

                    _transporter
                        .name,

                    style:
                    const TextStyle(

                      color:
                      Colors.white,

                      fontSize: 18,

                      fontWeight:
                      FontWeight.w800,
                    ),
                  ),

                  Text(

                    "${_transporter.exhibitions.length} Exhibitions",

                    style: TextStyle(

                      color: Colors.white
                          .withOpacity(
                        0.75,
                      ),

                      fontSize: 11,
                    ),
                  ),
                ],
              ),

              background: Stack(

                fit: StackFit.expand,

                children: [

                  Container(

                    decoration:
                    const BoxDecoration(

                      gradient:
                      LinearGradient(

                        begin:
                        Alignment
                            .topLeft,

                        end:
                        Alignment
                            .bottomRight,

                        colors: [

                          Color(
                            0xFF0D9488,
                          ),

                          Color(
                            0xFF0F766E,
                          ),
                        ],
                      ),
                    ),
                  ),

                  Positioned(

                    right: -30,
                    top: -20,

                    child: Container(

                      width: 160,
                      height: 160,

                      decoration:
                      BoxDecoration(

                        shape:
                        BoxShape.circle,

                        color: Colors.white
                            .withOpacity(
                          0.06,
                        ),
                      ),
                    ),
                  ),

                  Positioned(

                    right: 20,
                    bottom: 40,

                    child: Container(

                      width: 60,
                      height: 60,

                      decoration:
                      BoxDecoration(

                        color: Colors.white
                            .withOpacity(
                          0.15,
                        ),

                        borderRadius:
                        BorderRadius
                            .circular(
                          18,
                        ),
                      ),

                      child: Center(

                        child: Text(

                          _initials,

                          style:
                          const TextStyle(

                            color:
                            Colors.white,

                            fontSize: 22,

                            fontWeight:
                            FontWeight
                                .w800,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// STATS
          SliverToBoxAdapter(
            child: _StatsRow(
              transporter:
              _transporter,
            ),
          ),

          /// EXHIBITIONS
          if (_transporter
              .exhibitions.isEmpty)

            const SliverFillRemaining(
              child:
              _EmptyExhibitions(),
            )

          else

            SliverPadding(

              padding:
              const EdgeInsets
                  .fromLTRB(
                16,
                8,
                16,
                32,
              ),

              sliver: SliverList(

                delegate:
                SliverChildBuilderDelegate(

                      (ctx, i) {

                    final ex =
                    _transporter
                        .exhibitions[i];

                    final relatedTxns =
                    _transporter
                        .transactions
                        .where(
                          (t) =>
                      t.exhibitionName ==
                          ex.name,
                    )
                        .toList();

                    return _ExhibitionCard(

                      exhibition: ex,

                      transactionCount:
                      relatedTxns.length,

                      transactionTotal:
                      relatedTxns.fold(
                        0,
                            (sum, t) =>
                        sum +
                            t.totalAmount,
                      ),

                      index: i,

                      onTap: () async {

                        try {

                          final repo =
                          TransporterRepository();

                          /// FETCH DEALS
                          final deals =
                          await repo
                              .getDeals(
                            _transporter
                                .id,
                          );

                          if (!context
                              .mounted) {
                            return;
                          }

                          await Navigator.push(

                            context,

                            MaterialPageRoute(

                              builder: (_) =>
                                  TransporterTransactionsScreen(

                                    transporter:
                                    _transporter,

                                    exhibition:
                                    ex,

                                    transactions:
                                    relatedTxns,

                                    deals:
                                    deals,
                                  ),
                            ),
                          );

                          await _refresh();

                        } catch (e) {

                          debugPrint(
                            "DEAL ERROR => $e",
                          );

                          ScaffoldMessenger
                              .of(
                              context)
                              .showSnackBar(

                            const SnackBar(

                              content: Text(
                                "Unable to load deal history",
                              ),
                            ),
                          );
                        }
                      },
                    );
                  },

                  childCount:
                  _transporter
                      .exhibitions
                      .length,
                ),
              ),
            ),
        ],
        ),
      ),
    );
  }
}

/// STATS ROW

class _StatsRow
    extends StatelessWidget {

  final TransporterModel
  transporter;

  const _StatsRow({
    required this.transporter,
  });

  @override
  Widget build(
      BuildContext context,
      ) {

    return Container(

      margin:
      const EdgeInsets.fromLTRB(
        16,
        16,
        16,
        8,
      ),

      padding:
      const EdgeInsets.all(16),

      decoration: BoxDecoration(

        color:
        AppColors.surface,

        borderRadius:
        BorderRadius.circular(
          16,
        ),

        border: Border.all(
          color:
          AppColors.border,
        ),

        boxShadow: [

          BoxShadow(

            color:
            AppColors.primary
                .withOpacity(
              0.05,
            ),

            blurRadius: 10,

            offset:
            const Offset(0, 3),
          ),
        ],
      ),

      child: Row(

        children: [

          _StatItem(

            icon:
            Icons.phone_outlined,

            label: "Phone",

            value:
            transporter.phone,

            color:
            AppColors.primary,
          ),

          _VerticalDivider(),

          _StatItem(

            icon: Icons
                .receipt_long_outlined,

            label:
            "Transactions",

            value:
            "${transporter.transactions.length}",

            color:
            const Color(
              0xFF0891B2,
            ),
          ),

          _VerticalDivider(),

          _StatItem(

            icon:
            Icons
                .currency_rupee_rounded,

            label:
            "Total Paid",

            value:
            "₹${transporter.overallTotal}",

            color:
            const Color(
              0xFF059669,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatItem
    extends StatelessWidget {

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatItem({

    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(
      BuildContext context,
      ) {

    return Expanded(

      child: Column(

        children: [

          Icon(
            icon,
            color: color,
            size: 18,
          ),

          const SizedBox(
              height: 4),

          Text(

            value,

            style: TextStyle(

              fontSize: 13,

              fontWeight:
              FontWeight.w700,

              color: color,
            ),

            overflow:
            TextOverflow
                .ellipsis,
          ),

          Text(

            label,

            style:
            const TextStyle(

              fontSize: 10,

              color: AppColors
                  .textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _VerticalDivider
    extends StatelessWidget {

  @override
  Widget build(
      BuildContext context,
      ) {

    return Container(

      width: 1,
      height: 40,

      color:
      AppColors.border,

      margin:
      const EdgeInsets.symmetric(
        horizontal: 4,
      ),
    );
  }
}

/// EXHIBITION CARD

class _ExhibitionCard
    extends StatelessWidget {

  final TransporterExhibition
  exhibition;

  final int transactionCount;
  final int transactionTotal;
  final int index;

  final VoidCallback onTap;

  const _ExhibitionCard({

    required this.exhibition,
    required this.transactionCount,
    required this.transactionTotal,
    required this.index,
    required this.onTap,
  });

  static const _accentColors = [

    Color(0xFF0D9488),
    Color(0xFF0891B2),
    Color(0xFF7C3AED),
    Color(0xFFDB2777),
    Color(0xFFD97706),
  ];

  Color get _accent =>
      _accentColors[
      index %
          _accentColors
              .length];

  @override
  Widget build(
      BuildContext context,
      ) {

    return GestureDetector(

      onTap: onTap,

      child: Container(

        margin:
        const EdgeInsets.only(
          bottom: 12,
        ),

        decoration: BoxDecoration(

          color:
          AppColors.surface,

          borderRadius:
          BorderRadius.circular(
            16,
          ),

          border: Border.all(
            color:
            AppColors.border,
          ),

          boxShadow: [

            BoxShadow(

              color: _accent
                  .withOpacity(
                0.06,
              ),

              blurRadius: 10,

              offset:
              const Offset(
                0,
                3,
              ),
            ),
          ],
        ),

        child: ClipRRect(

          borderRadius:
          BorderRadius.circular(
            16,
          ),

          child: Column(
            children: [

              Container(

                padding:
                const EdgeInsets
                    .all(14),

                decoration:
                BoxDecoration(
                  color: _accent
                      .withOpacity(
                    0.05,
                  ),
                ),

                child: Row(

                  children: [

                    Container(

                      padding:
                      const EdgeInsets
                          .all(10),

                      decoration:
                      BoxDecoration(

                        color: _accent
                            .withOpacity(
                          0.12,
                        ),

                        borderRadius:
                        BorderRadius.circular(
                          12,
                        ),
                      ),

                      child: Icon(
                        Icons
                            .store_rounded,

                        color:
                        _accent,

                        size: 20,
                      ),
                    ),

                    const SizedBox(
                        width: 12),

                    Expanded(

                      child: Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          Text(

                            exhibition
                                .name,

                            style:
                            const TextStyle(

                              fontSize: 15,

                              fontWeight:
                              FontWeight.w700,

                              color:
                              AppColors.textPrimary,
                            ),
                          ),

                          Text(

                            exhibition
                                .venue,

                            style:
                            const TextStyle(

                              fontSize: 12,

                              color: AppColors
                                  .textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Icon(
                      Icons
                          .chevron_right_rounded,

                      color: _accent
                          .withOpacity(
                        0.5,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(

                padding:
                const EdgeInsets
                    .fromLTRB(
                  14,
                  10,
                  14,
                  14,
                ),

                child: Column(

                  children: [

                    _DetailRow(

                      icon: Icons
                          .calendar_today_outlined,

                      text:
                      "${exhibition.startDate} → ${exhibition.endDate}",
                    ),

                    const SizedBox(
                        height: 4),

                    _DetailRow(

                      icon:
                      Icons
                          .location_on_outlined,

                      text:
                      "${exhibition.city}, ${exhibition.state}",
                    ),

                    const SizedBox(
                        height: 10),

                    Row(
                      children: [

                        _MiniStat(

                          label:
                          "Transactions",

                          value:
                          "$transactionCount",

                          color:
                          _accent,
                        ),

                        const SizedBox(
                            width:
                            8),

                        _MiniStat(

                          label:
                          "Total Spent",

                          value:
                          "₹$transactionTotal",

                          color:
                          const Color(
                            0xFF059669,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailRow
    extends StatelessWidget {

  final IconData icon;
  final String text;

  const _DetailRow({

    required this.icon,
    required this.text,
  });

  @override
  Widget build(
      BuildContext context,
      ) {

    return Row(

      children: [

        Icon(
          icon,
          size: 12,
          color: AppColors
              .textSecondary,
        ),

        const SizedBox(
            width: 6),

        Expanded(

          child: Text(

            text,

            style:
            const TextStyle(

              fontSize: 12,

              color: AppColors
                  .textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}

class _MiniStat
    extends StatelessWidget {

  final String label;
  final String value;
  final Color color;

  const _MiniStat({

    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(
      BuildContext context,
      ) {

    return Expanded(

      child: Container(

        padding:
        const EdgeInsets
            .symmetric(
          vertical: 6,
          horizontal: 10,
        ),

        decoration:
        BoxDecoration(

          color:
          color.withOpacity(
            0.08,
          ),

          borderRadius:
          BorderRadius.circular(
            8,
          ),
        ),

        child: Row(

          children: [

            Text(

              value,

              style:
              TextStyle(

                fontSize: 13,

                fontWeight:
                FontWeight.w700,

                color: color,
              ),
            ),

            const SizedBox(
                width: 6),

            Text(

              label,

              style: TextStyle(

                fontSize: 10,

                color: color
                    .withOpacity(
                  0.7,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyExhibitions
    extends StatelessWidget {

  const _EmptyExhibitions();

  @override
  Widget build(
      BuildContext context,
      ) {

    return Center(

      child: Column(

        mainAxisSize:
        MainAxisSize.min,

        children: [

          Container(

            padding:
            const EdgeInsets
                .all(24),

            decoration:
            BoxDecoration(

              color: AppColors
                  .primary
                  .withOpacity(
                0.07,
              ),

              shape:
              BoxShape.circle,
            ),

            child: const Icon(

              Icons
                  .store_outlined,

              size: 52,

              color:
              AppColors.primary,
            ),
          ),

          const SizedBox(
              height: 16),

          const Text(

            "No exhibitions assigned",

            style: TextStyle(

              fontSize: 16,

              fontWeight:
              FontWeight.w700,

              color:
              AppColors.textPrimary,
            ),
          ),

          const SizedBox(
              height: 6),

          const Text(

            "This transporter hasn't been assigned to any exhibition yet",

            style: TextStyle(

              fontSize: 13,

              color: AppColors.textSecondary,
            ),

            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}