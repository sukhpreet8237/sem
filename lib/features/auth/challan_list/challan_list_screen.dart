// ─────────────────────────────────────────────────────────────
// challan_screen.dart
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/challan_list/challan_pdf_preview.dart';
import 'package:sem_group_new/features/auth/challan_list/challan_states.dart';
import 'package:sem_group_new/shared/widgets/app_dropdown.dart';

import '../model/exhibition_model.dart';
import '../model/warehouse_model.dart';

import '../viewmodel/exhibition_viewmodel.dart';
import '../viewmodel/warehouseviewmodel.dart';

import 'challan_card.dart';
import 'challan_provider.dart';

class ChallanScreen
    extends ConsumerStatefulWidget {

  const ChallanScreen({
    super.key,
  });

  @override
  ConsumerState<ChallanScreen>
  createState() =>
      _ChallanScreenState();
}

class _ChallanScreenState
    extends ConsumerState<
        ChallanScreen>
    with TickerProviderStateMixin {

  Warehouse? selectedWarehouse;

  Exhibition? selectedExhibition;

  late TabController _tabController;

  @override
  void initState() {

    super.initState();

    _tabController = TabController(
      length: 2,
      vsync: this,
    );

    /// AUTO REFRESH WHEN TAB CHANGES
    _tabController.addListener(() {

      if (_tabController.index == 0) {

        ref.refresh(
          outgoingChallanProvider,
        );

      } else {

        ref.refresh(
          incomingChallanProvider,
        );
      }
    });

    /// INITIAL REFRESH
    Future.microtask(() {

      ref.refresh(
        outgoingChallanProvider,
      );

      ref.refresh(
        incomingChallanProvider,
      );
    });
  }

  @override
  void dispose() {

    _tabController.dispose();

    super.dispose();
  }

  @override
  Widget build(
      BuildContext context,
      ) {

    final warehouses =
    ref.watch(
      warehouseProvider,
    );

    final exhibitions =
    ref.watch(
      exhibitionProvider,
    );

    final outgoing =
    ref.watch(
      outgoingChallanProvider,
    );

    final incoming =
    ref.watch(
      incomingChallanProvider,
    );

    return Scaffold(

      backgroundColor:
      const Color(
        0xFFF6F8FB,
      ),

      appBar: AppBar(

        elevation: 0,

        centerTitle: true,

        backgroundColor:
        Colors.white,

        title: const Text(

          "Challan History",

          style: TextStyle(

            color: Colors.black,

            fontWeight:
            FontWeight.w700,
          ),
        ),

        bottom: TabBar(

          controller:
          _tabController,

          labelColor:
          Colors.teal,

          unselectedLabelColor:
          Colors.grey,

          indicatorColor:
          Colors.teal,

          tabs: const [

            Tab(
              text: "Outgoing",
            ),

            Tab(
              text: "Incoming",
            ),
          ],
        ),
      ),

      body: Column(

        children: [

          /// FILTERS
          Container(

            margin:
            const EdgeInsets
                .all(16),

            padding:
            const EdgeInsets
                .all(16),

            decoration:
            BoxDecoration(

              color:
              Colors.white,

              borderRadius:
              BorderRadius
                  .circular(
                16,
              ),

              boxShadow: [

                BoxShadow(

                  color: Colors.black
                      .withOpacity(
                    0.04,
                  ),

                  blurRadius: 10,

                  offset:
                  const Offset(
                    0,
                    4,
                  ),
                ),
              ],
            ),

            child: Column(

              children: [

                /// WAREHOUSE
                AppDropdown<Warehouse>(

                  value:
                  selectedWarehouse,

                  label: "Select Warehouse",
                  prefixIcon: Icons.warehouse_outlined,
                  searchHint: "Search warehouse...",

                  items: warehouses,
                  itemLabel: (w) => w.name,

                  onChanged: (w) {

                    if (w == null) {
                      return;
                    }

                    setState(() {
                      selectedWarehouse =
                          w;
                    });

                    ref.read(
                      selectedWarehouseIdProvider
                          .notifier,
                    ).state = w.id;

                    /// REFRESH
                    ref.refresh(
                      outgoingChallanProvider,
                    );

                    ref.refresh(
                      incomingChallanProvider,
                    );
                  },
                ),

                const SizedBox(
                    height: 16),

                /// EXHIBITION
                AppDropdown<Exhibition>(

                  value:
                  selectedExhibition,

                  label: "Select Exhibition",
                  prefixIcon: Icons.event_available_outlined,
                  searchHint: "Search exhibition...",

                  items: exhibitions,
                  itemLabel: (e) => e.name,

                  onChanged: (e) {

                    if (e == null) {
                      return;
                    }

                    setState(() {
                      selectedExhibition =
                          e;
                    });

                    ref.read(
                      selectedExhibitionIdProvider
                          .notifier,
                    ).state = e.id;

                    /// REFRESH
                    ref.refresh(
                      outgoingChallanProvider,
                    );

                    ref.refresh(
                      incomingChallanProvider,
                    );
                  },
                ),
              ],
            ),
          ),

          /// TAB CONTENT
          Expanded(

            child: TabBarView(

              controller:
              _tabController,

              children: [

                /// OUTGOING
                outgoing.when(

                  data: (list) {

                    /// SELECT VALIDATION
                    if (selectedWarehouse ==
                        null ||
                        selectedExhibition ==
                            null) {

                      return const Center(

                        child: Text(

                          "Please select warehouse and exhibition",
                        ),
                      );
                    }

                    /// EMPTY STATE
                    if (list.isEmpty) {

                      return const ChallanEmptyState(
                        isIncoming:
                        false,
                      );
                    }

                    return RefreshIndicator(

                      onRefresh:
                          () async {

                        ref.refresh(
                          outgoingChallanProvider,
                        );
                      },

                      child:
                      ListView.builder(

                        padding:
                        const EdgeInsets
                            .only(
                          bottom: 16,
                        ),

                        itemCount:
                        list.length,

                        itemBuilder:
                            (_, i) {

                          final item =
                          list[i];

                          return ChallanCard(

                            challan:
                            item,

                            isIncoming:
                            false,

                            onTap:
                                () async {

                              final result =
                              await Navigator.push(

                                context,

                                MaterialPageRoute(

                                  builder:
                                      (_) =>
                                      ChallanPdfPreviewScreen(

                                        challan:
                                        item,

                                        isIncoming:
                                        false,
                                      ),
                                ),
                              );

                              /// REFRESH AFTER BACK
                              if (result ==
                                  true) {

                                ref.refresh(
                                  outgoingChallanProvider,
                                );
                              }
                            },
                          );
                        },
                      ),
                    );
                  },

                  loading: () =>
                  const ChallanLoadingState(
                    isIncoming:
                    false,
                  ),

                  error:
                      (_, __) =>
                      ChallanErrorState(

                        message:
                        "Unable to load outgoing challans",

                        onRetry: () {

                          ref.refresh(
                            outgoingChallanProvider,
                          );
                        },
                      ),
                ),

                /// INCOMING
                incoming.when(

                  data: (list) {

                    /// SELECT VALIDATION
                    if (selectedWarehouse ==
                        null ||
                        selectedExhibition ==
                            null) {

                      return const Center(

                        child: Text(

                          "Please select warehouse and exhibition",
                        ),
                      );
                    }

                    /// EMPTY
                    if (list.isEmpty) {

                      return const ChallanEmptyState(
                        isIncoming:
                        true,
                      );
                    }

                    return RefreshIndicator(

                      onRefresh:
                          () async {

                        ref.refresh(
                          incomingChallanProvider,
                        );
                      },

                      child:
                      ListView.builder(

                        padding:
                        const EdgeInsets
                            .only(
                          bottom: 16,
                        ),

                        itemCount:
                        list.length,

                        itemBuilder:
                            (_, i) {

                          final item =
                          list[i];

                          return ChallanCard(

                            challan:
                            item,

                            isIncoming:
                            true,

                            onTap:
                                () async {

                              final result =
                              await Navigator.push(

                                context,

                                MaterialPageRoute(

                                  builder:
                                      (_) =>
                                      ChallanPdfPreviewScreen(

                                        challan:
                                        item,

                                        isIncoming:
                                        true,
                                      ),
                                ),
                              );

                              /// REFRESH AFTER BACK
                              if (result ==
                                  true) {

                                ref.refresh(
                                  incomingChallanProvider,
                                );
                              }
                            },
                          );
                        },
                      ),
                    );
                  },

                  loading: () =>
                  const ChallanLoadingState(
                    isIncoming:
                    true,
                  ),

                  error:
                      (_, __) =>
                      ChallanErrorState(

                        message:
                        "Unable to load incoming challans",

                        onRetry: () {

                          ref.refresh(
                            incomingChallanProvider,
                          );
                        },
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration
  _inputDecoration(
      String hint,
      ) {

    return InputDecoration(

      hintText: hint,

      filled: true,

      fillColor:
      Colors.grey.shade50,

      contentPadding:
      const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),

      border:
      OutlineInputBorder(

        borderRadius:
        BorderRadius.circular(
          14,
        ),

        borderSide:
        BorderSide.none,
      ),

      enabledBorder:
      OutlineInputBorder(

        borderRadius:
        BorderRadius.circular(
          14,
        ),

        borderSide:
        BorderSide(
          color:
          Colors.grey.shade300,
        ),
      ),

      focusedBorder:
      OutlineInputBorder(

        borderRadius:
        BorderRadius.circular(
          14,
        ),

        borderSide:
        const BorderSide(
          color: Colors.teal,
          width: 1.4,
        ),
      ),
    );
  }
}





// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/challan_list/challan_card.dart';
// import 'package:sem_group_new/features/auth/challan_list/challan_model.dart' show ChallanModel;
// import 'package:sem_group_new/features/auth/challan_list/challan_pdf_preview.dart';
// import 'package:sem_group_new/features/auth/challan_list/challan_provider.dart';
// import 'package:sem_group_new/features/auth/challan_list/challan_states.dart';
// import 'package:sem_group_new/theme/app_colors.dart';
//
// class ChallanListScreen extends ConsumerStatefulWidget {
//   const ChallanListScreen({super.key});
//
//   @override
//   ConsumerState<ChallanListScreen> createState() => _ChallanListScreenState();
// }
//
// class _ChallanListScreenState extends ConsumerState<ChallanListScreen>
//     with SingleTickerProviderStateMixin {
//   late final TabController _tabController;
//
//   static const _outgoingColor = AppColors.primary;
//   static const _incomingColor = AppColors.primary;
//
//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 2, vsync: this);
//     _tabController.addListener(() => setState(() {}));
//   }
//
//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }
//
//   Color get _currentAccent => AppColors.primary;
//
//   void _openPdf(ChallanModel challan, bool isIncoming) {
//     Navigator.push(
//       context,
//       PageRouteBuilder(
//         pageBuilder: (_, animation, __) => FadeTransition(
//           opacity: animation,
//           child: ChallanPdfPreviewScreen(
//             challan: challan,
//             isIncoming: isIncoming,
//           ),
//         ),
//         transitionDuration: const Duration(milliseconds: 280),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final outgoingAsync = ref.watch(outgoingChallanProvider);
//     final incomingAsync = ref.watch(incomingChallanProvider);
//
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       body: NestedScrollView(
//         headerSliverBuilder: (_, __) => [
//           SliverAppBar(
//             pinned: true,
//             expandedHeight: 160,
//             backgroundColor: AppColors.primary,
//             foregroundColor: Colors.white,
//             elevation: 0,
//             flexibleSpace: FlexibleSpaceBar(
//               background: const _AppBarBackground(),
//               titlePadding:
//               const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
//               // title: const Text(
//               //   'Challan Documents',
//               //   style: TextStyle(
//               //     color: Colors.white,
//               //     fontWeight: FontWeight.w800,
//               //     fontSize: 18,
//               //     letterSpacing: 0.3,
//               //   ),
//               // ),
//             ),
//             bottom: PreferredSize(
//               preferredSize: const Size.fromHeight(52),
//               child: _ChallanTabBar(
//                 controller: _tabController,
//                 outgoingColor: _outgoingColor,
//                 incomingColor: _incomingColor,
//               ),
//             ),
//           ),
//         ],
//         body: AnimatedBuilder(
//           animation: _tabController,
//           builder: (_, __) => TabBarView(
//             controller: _tabController,
//             children: [
//               _ChallanTabContent(
//                 asyncValue: outgoingAsync,
//                 isIncoming: false,
//                 onRetry: () => ref.invalidate(outgoingChallanProvider),
//                 onTapChallan: (c) => _openPdf(c, false),
//               ),
//               _ChallanTabContent(
//                 asyncValue: incomingAsync,
//                 isIncoming: true,
//                 onRetry: () => ref.invalidate(incomingChallanProvider),
//                 onTapChallan: (c) => _openPdf(c, true),
//               ),
//             ],
//           ),
//         ),
//       ),
//
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () {
//           if (_tabController.index == 0) {
//             ref.invalidate(outgoingChallanProvider);
//           } else {
//             ref.invalidate(incomingChallanProvider);
//           }
//         },
//         backgroundColor: AppColors.primary,
//         foregroundColor: Colors.white,
//         icon: const Icon(Icons.refresh_rounded),
//         label: const Text('Refresh'),
//       ),
//     );
//   }
// }
//
// // ─── TAB BAR ─────────────────────────────────────────────
//
// class _ChallanTabBar extends StatelessWidget {
//   final TabController controller;
//   final Color outgoingColor;
//   final Color incomingColor;
//
//   const _ChallanTabBar({
//     required this.controller,
//     required this.outgoingColor,
//     required this.incomingColor,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
//       height: 44,
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.15),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.white.withOpacity(0.3)),
//       ),
//       child: TabBar(
//         controller: controller,
//         indicator: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(10),
//         ),
//         labelPadding: EdgeInsets.zero,
//         dividerColor: Colors.transparent,
//         tabs: [
//           _Tab(
//             icon: Icons.outbox_rounded,
//             label: 'Outgoing',
//             selected: controller.index == 0,
//             selectedColor: outgoingColor,
//           ),
//           _Tab(
//             icon: Icons.move_to_inbox_rounded,
//             label: 'Incoming',
//             selected: controller.index == 1,
//             selectedColor: incomingColor,
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _Tab extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final bool selected;
//   final Color selectedColor;
//
//   const _Tab({
//     required this.icon,
//     required this.label,
//     required this.selected,
//     required this.selectedColor,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Tab(
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(
//             icon,
//             size: 16,
//             color: selected ? selectedColor : Colors.white,
//           ),
//           const SizedBox(width: 6),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 13,
//               fontWeight: FontWeight.w700,
//               color: selected ? selectedColor : Colors.white,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
//
//
// class _ChallanTabContent extends StatelessWidget {
//   final AsyncValue<List<ChallanModel>> asyncValue;
//   final bool isIncoming;
//   final VoidCallback onRetry;
//   final void Function(ChallanModel) onTapChallan;
//
//   const _ChallanTabContent({
//     required this.asyncValue,
//     required this.isIncoming,
//     required this.onRetry,
//     required this.onTapChallan,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return asyncValue.when(
//       loading: () => ChallanLoadingState(isIncoming: isIncoming),
//       error: (err, _) => ChallanErrorState(
//         message: err.toString(),
//         onRetry: onRetry,
//       ),
//       data: (challans) {
//         if (challans.isEmpty) {
//           return ChallanEmptyState(isIncoming: isIncoming);
//         }
//
//         return Column(
//           children: [
//             // ─── Count header ──────────────────────────────────────
//             _CountHeader(
//                 count: challans.length, isIncoming: isIncoming),
//
//             // ─── List ──────────────────────────────────────────────
//             Expanded(
//               child: ListView.builder(
//                 padding: const EdgeInsets.only(top: 8, bottom: 100),
//                 itemCount: challans.length,
//                 itemBuilder: (_, i) => ChallanCard(
//                   challan: challans[i],
//                   isIncoming: isIncoming,
//                   onTap: () => onTapChallan(challans[i]),
//                 ),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
//
//
// // ─── COUNT HEADER ─────────────────────────────────────────
//
// class _CountHeader extends StatelessWidget {
//   final int count;
//   final bool isIncoming;
//
//   const _CountHeader({required this.count, required this.isIncoming});
//
//   @override
//   Widget build(BuildContext context) {
//     final color = AppColors.primary;
//
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(20, 14, 20, 2),
//       child: Row(
//         children: [
//           Container(
//             padding:
//             const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//             decoration: BoxDecoration(
//               color: color.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Text(
//               '$count ${count == 1 ? 'record' : 'records'}',
//               style: TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.w700,
//                 color: color,
//               ),
//             ),
//           ),
//           const SizedBox(width: 8),
//           Text(
//             'found',
//             style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ─── APPBAR BACKGROUND ────────────────────────────────────
//
// class _AppBarBackground extends StatelessWidget {
//   const _AppBarBackground();
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [
//             AppColors.primary,
//             AppColors.secondary,
//           ],
//         ),
//       ),
//       child: Stack(
//         children: [
//           Positioned(
//             right: -30,
//             top: -20,
//             child: Container(
//               width: 160,
//               height: 160,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Colors.white.withOpacity(0.07),
//               ),
//             ),
//           ),
//           Positioned(
//             left: -20,
//             bottom: -30,
//             child: Container(
//               width: 120,
//               height: 120,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Colors.white.withOpacity(0.05),
//               ),
//             ),
//           ),
//           Positioned(
//             right: 20,
//             bottom: 50,
//             child: Icon(
//               Icons.receipt_long_outlined,
//               size: 70,
//               color: Colors.white.withOpacity(0.1),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
// }
//


