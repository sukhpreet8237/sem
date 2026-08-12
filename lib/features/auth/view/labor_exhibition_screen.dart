// ─── lib/features/auth/labour/labour_exhibitions_screen.dart ───

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/core/constants/date_helper.dart';
import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
import 'package:sem_group_new/features/auth/model/labour_exhibition_model.dart';
import 'package:sem_group_new/features/auth/model/labour_model.dart';
import 'package:sem_group_new/features/auth/repository/exhibition__repository.dart';
import 'package:sem_group_new/features/auth/view/labour_stall_list_screen.dart';
import 'package:sem_group_new/features/auth/view/labour_transaction_screen.dart';
import 'package:sem_group_new/features/auth/viewmodel/labour_viewmodel.dart';
import 'package:sem_group_new/theme/app_colors.dart';

class LabourExhibitionsScreen extends ConsumerStatefulWidget {
  final Labour labour;

  const LabourExhibitionsScreen({
    super.key,
    required this.labour,
  });

  @override
  ConsumerState<LabourExhibitionsScreen> createState() =>
      _LabourExhibitionsScreenState();
}

class _LabourExhibitionsScreenState
    extends ConsumerState<LabourExhibitionsScreen> {

  @override

  Future<void> _openFirstStallForm(
      Exhibition exhibition,
      ) async {
    final stallNoCtrl = TextEditingController();
    final stallNameCtrl = TextEditingController();
    final stallSizeCtrl = TextEditingController();
    final agreementCtrl = TextEditingController();

    bool saving = false;

    final added = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,

      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Container(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom:
                MediaQuery.of(context).viewInsets.bottom +
                    MediaQuery.of(context).padding.bottom +
                    20,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    const Center(
                      child: SizedBox(
                        width: 45,
                        child: Divider(
                          thickness: 4,
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      "Assign Exhibition",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      exhibition.name,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextField(
                      controller: stallNoCtrl,
                      decoration: const InputDecoration(
                        labelText: "Stall No",
                        hintText: "Example: A-102",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(
                          Icons.numbers_rounded,
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    TextField(
                      controller: stallNameCtrl,
                      decoration: const InputDecoration(
                        labelText: "Stall Name",
                        hintText: "Example: Registration Counter",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(
                          Icons.storefront_outlined,
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    TextField(
                      controller: stallSizeCtrl,
                      decoration: const InputDecoration(
                        labelText: "Stall Size",
                        hintText: "Example: 12x12",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(
                          Icons.aspect_ratio_rounded,
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    TextField(
                      controller: agreementCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "Agreement Amount",
                        hintText: "Example: 15000",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(
                          Icons.currency_rupee_rounded,
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: saving
                            ? null
                            : () async {
                          // VALIDATION
                          if (stallNoCtrl.text
                              .trim()
                              .isEmpty) {
                            ScaffoldMessenger.of(
                              context,
                            ).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Please enter stall number",
                                ),
                              ),
                            );
                            return;
                          }

                          if (stallNameCtrl.text
                              .trim()
                              .isEmpty) {
                            ScaffoldMessenger.of(
                              context,
                            ).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Please enter stall name",
                                ),
                              ),
                            );
                            return;
                          }

                          if (stallSizeCtrl.text
                              .trim()
                              .isEmpty) {
                            ScaffoldMessenger.of(
                              context,
                            ).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Please enter stall size",
                                ),
                              ),
                            );
                            return;
                          }

                          final amount = int.tryParse(
                            agreementCtrl.text.trim(),
                          );

                          if (amount == null ||
                              amount <= 0) {
                            ScaffoldMessenger.of(
                              context,
                            ).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Enter valid agreement amount",
                                ),
                              ),
                            );
                            return;
                          }

                          setSheetState(() {
                            saving = true;
                          });

                          try {
                            await ref
                                .read(
                              labourStallProvider
                                  .notifier,
                            )
                                .addStall(
                              labourId:
                              widget.labour.id,

                              exhibitionId:
                              exhibition.id,

                              stallNo:
                              stallNoCtrl.text
                                  .trim(),

                              stallName:
                              stallNameCtrl.text
                                  .trim(),

                              stallSize:
                              stallSizeCtrl.text
                                  .trim(),

                              agreementAmount:
                              amount,
                            );

                            if (!context.mounted) {
                              return;
                            }

                            Navigator.pop(
                              context,
                              true,
                            );
                          } catch (e) {
                            if (!context.mounted) {
                              return;
                            }

                            ScaffoldMessenger.of(
                              context,
                            ).showSnackBar(
                              SnackBar(
                                content: Text(
                                  e
                                      .toString()
                                      .replaceFirst(
                                    "Exception: ",
                                    "",
                                  ),
                                ),
                              ),
                            );

                            setSheetState(() {
                              saving = false;
                            });
                          }
                        },

                        icon: saving
                            ? const SizedBox(
                          width: 20,
                          height: 20,
                          child:
                          CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                            : const Icon(
                          Icons.add_rounded,
                        ),

                        label: Text(
                          saving
                              ? "Adding..."
                              : "Add Exhibition & Stall",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    // stallNoCtrl.dispose();
    // stallNameCtrl.dispose();
    // stallSizeCtrl.dispose();
    // agreementCtrl.dispose();

    if (added == true && mounted) {
      // IMPORTANT:
      // refresh labour exhibition list
      await ref
          .read(
        labourExhibitionProvider.notifier,
      )
          .load(widget.labour.id);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Exhibition and stall added successfully",
          ),
        ),
      );
    }
  }

  // Future<void> _openExhibitionSelector() async {
  //   try {
  //     // Show loading
  //     showDialog(
  //       context: context,
  //       barrierDismissible: false,
  //       builder: (_) => const Center(
  //         child: CircularProgressIndicator(),
  //       ),
  //     );
  //
  //     // Get ALL exhibitions from your existing API
  //     final allExhibitions =
  //     await ExhibitionRepository().getExhibitions();
  //
  //     if (!mounted) return;
  //
  //     // close loading
  //     Navigator.pop(context);
  //
  //     if (allExhibitions.isEmpty) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(
  //           content: Text("No exhibitions available"),
  //         ),
  //       );
  //       return;
  //     }
  //
  //     final selectedExhibition =
  //     await showModalBottomSheet<Exhibition>(
  //       context: context,
  //       isScrollControlled: true,
  //       useSafeArea: true,
  //       backgroundColor: Colors.transparent,
  //       builder: (_) => _ExhibitionSelectorSheet(
  //         exhibitions: allExhibitions,
  //       ),
  //     );
  //
  //     if (selectedExhibition == null || !mounted) {
  //       return;
  //     }
  //
  //     debugPrint(
  //       "SELECTED EXHIBITION => ${selectedExhibition.id}",
  //     );
  //
  //     debugPrint(
  //       "SELECTED NAME => ${selectedExhibition.name}",
  //     );
  //     await _openFirstStallForm(selectedExhibition);
  //     // We will add the stall form in the next step.
  //   } catch (e) {
  //     if (!mounted) return;
  //
  //     // close loading dialog if it is still open
  //     if (Navigator.canPop(context)) {
  //       Navigator.pop(context);
  //     }
  //
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text(
  //           "Unable to load exhibitions: $e",
  //         ),
  //       ),
  //     );
  //   }
  // }


  Future<void> _openExhibitionSelector() async {
    try {
      // 1. Show loading
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const Center(
          child: CircularProgressIndicator(),
        ),
      );

      // 2. Get all exhibitions
      final allExhibitions =
      await ExhibitionRepository().getExhibitions();

      if (!mounted) return;

      // 3. Close loading
      Navigator.pop(context);

      if (allExhibitions.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("No exhibitions available"),
          ),
        );
        return;
      }

      // 4. Open exhibition selector
      final selectedExhibition =
      await showModalBottomSheet<Exhibition>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        backgroundColor: Colors.transparent,
        builder: (_) => _ExhibitionSelectorSheet(
          exhibitions: allExhibitions,
        ),
      );

      if (selectedExhibition == null || !mounted) {
        return;
      }

      debugPrint(
        "SELECTED EXHIBITION => ${selectedExhibition.id}",
      );

      debugPrint(
        "SELECTED NAME => ${selectedExhibition.name}",
      );

      // ============================================
      // NEW FLOW
      // Link labour with selected exhibition
      // ============================================

      await ref
          .read(labourExhibitionProvider.notifier)
          .linkExhibition(
        labourId: widget.labour.id,
        exhibitionId: selectedExhibition.id,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Exhibition linked successfully",
          ),
        ),
      );

    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString().replaceFirst(
              "Exception: ",
              "",
            ),
          ),
        ),
      );
    }
  }


  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(labourExhibitionProvider.notifier).load(widget.labour.id);
    });
  }

  String get _initials {
    final parts = widget.labour.name.trim().split(' ');

    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }

    return widget.labour.name.isNotEmpty
        ? widget.labour.name[0].toUpperCase()
        : 'L';
  }

  @override

  Widget build(BuildContext context) {
    final exhibitionState = ref.watch(labourExhibitionProvider);
    final liveLabour = ref.watch(labourListProvider).maybeWhen(
          data: (list) => list.firstWhere(
            (l) => l.id == widget.labour.id,
            orElse: () => widget.labour,
          ),
          orElse: () => widget.labour,
        );
    return Scaffold(
      backgroundColor: AppColors.background,
      body: exhibitionState.when(
          loading: () => const Center(
            child: CircularProgressIndicator(),
          ),

          error: (e, _) => Center(
            child: Text(e.toString()),
          ),

      data: (exhibitions) {
      return RefreshIndicator(
        onRefresh: () async {
          await ref
              .read(labourExhibitionProvider.notifier)
              .load(widget.labour.id);
          await ref.read(labourListProvider.notifier).loadLabours();
        },
        child: CustomScrollView(
          slivers: [
            // ── APP BAR ───────────────────────────────────────────────
            SliverAppBar(
              expandedHeight: 160,
              pinned: true,
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_ios_rounded,
                    color: Colors.white, size: 20),
                onPressed: () => Navigator.pop(context),
              ),
              actions: [
                IconButton(
                  tooltip: "Add Exhibition",
                  onPressed: _openExhibitionSelector,
                  icon: const Icon(
                    Icons.add_circle_outline_rounded,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 8),
              ],

              flexibleSpace: FlexibleSpaceBar(
                titlePadding: const EdgeInsets.only(left: 20, bottom: 14),
                title: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      liveLabour.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      "${exhibitions.length} Exhibitions",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.75),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF0D9488), Color(0xFF0F766E)],
                        ),
                      ),
                    ),
                    // Decorative circles
                    Positioned(
                      right: -30,
                      top: -20,
                      child: Container(
                        width: 160,
                        height: 160,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.06),
                        ),
                      ),
                    ),
                    // Avatar
                    Positioned(
                      right: 20,
                      bottom: 40,
                      child: Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Center(
                          child: Text(
                            _initials,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── STATS ROW ─────────────────────────────────────────────
            SliverToBoxAdapter(
              child: _StatsRow(labour: liveLabour),
            ),

            // ── EXHIBITIONS LIST ──────────────────────────────────────
            if (exhibitions.isEmpty)
              const SliverFillRemaining(
                child: _EmptyExhibitions(),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                        (ctx, i) {
                      final ex = exhibitions[i];
                      // Get transactions for this exhibition

                      final relatedTxns = liveLabour.transactions.where((t) {
                        return t.exhibitionName.trim().toLowerCase() ==
                            ex.exhibition.name.trim().toLowerCase();
                      }).toList();

                      // final relatedTxns = labour.transactions
                      //     .where((t) => t.exhibitionName == ex.name)
                      //     .toList();

                      return _ExhibitionCard(
                        exhibition: ex,
                        transactionCount: relatedTxns.length,
                        transactionTotal: relatedTxns.fold(
                            0, (sum, t) => sum + t.totalAmount),
                        index: i,
                        onTap: () async {
                          await Navigator.push(
                            ctx,
                            MaterialPageRoute(
                              builder: (_) =>
                                  LabourTransactionsScreen(
                                    labour: liveLabour,
                                    exhibition: ex,
                                    transactions: relatedTxns,
                                  ),
                            ),
                          );
                          ref
                              .read(labourExhibitionProvider.notifier)
                              .load(widget.labour.id);
                          ref.read(labourListProvider.notifier).loadLabours();
                        },    onStallsTap: () {
                        // Navigator.push(
                        //   ctx, MaterialPageRoute(
                        //     builder: (_) => LabourStallListScreen(
                        //       labour: widget.labour,
                        //       labourExhibition: ex,
                        //     ),
                        //   ),
                        // );
                      },
                      );
                    },



                    childCount: exhibitions.length,
                  ),
                ),
              ),
          ],
        ),
      );
  }));
  }
}

// ── Stats Row ──────────────────────────────────────────────────────────────

class _StatsRow extends StatelessWidget {
  final Labour labour;
  const _StatsRow({required this.labour});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          _StatItem(
            icon: Icons.phone_outlined,
            label: "Phone",
            value: labour.phoneNumber,
            color: AppColors.primary,
          ),
          _Divider(),
          _StatItem(
            icon: Icons.receipt_long_outlined,
            label: "Transactions",
            value: "${labour.transactions.length}",
            color: const Color(0xFF0891B2),
          ),
          _Divider(),
          _StatItem(
            icon: Icons.currency_rupee_rounded,
            label: "Total Paid",
            value: "₹${labour.overallTotal}",
            color: const Color(0xFF059669),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: color,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 40,
      color: AppColors.border,
      margin: const EdgeInsets.symmetric(horizontal: 4),
    );
  }
}

// ── Exhibition Card ────────────────────────────────────────────────────────

class _ExhibitionCard extends StatelessWidget {
  // final LabourExhibition exhibition;

  final LabourExhibitionModel exhibition;
  final int transactionCount;
  final int transactionTotal;
  final int index;
  final VoidCallback onTap;
  final VoidCallback onStallsTap;

  const _ExhibitionCard({
    required this.exhibition,
    required this.transactionCount,
    required this.transactionTotal,
    required this.index,
    required this.onTap,
    required this.onStallsTap,
  });

  static const _accentColors = [
    Color(0xFF0D9488),
    Color(0xFF0891B2),
    Color(0xFF7C3AED),
    Color(0xFFDB2777),
    Color(0xFFD97706),
  ];

  Color get _accent => _accentColors[index % _accentColors.length];

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: _accent.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Column(
            children: [
              // ── Header ───────────────────────────────────────────
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: _accent.withOpacity(0.05),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: _accent.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.store_rounded,
                          color: _accent, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            exhibition.exhibition.name,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            exhibition.exhibition.venue,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right_rounded,
                        color: _accent.withOpacity(0.5)),
                  ],
                ),
              ),

              // ── Details ──────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.calendar_today_outlined,
                            size: 12, color: AppColors.textSecondary),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            "${DateHelper.formatDateTime(exhibition.exhibition.startDate)} → ${DateHelper.formatDateTime(exhibition.exhibition.endDate)}",
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.location_on_outlined,
                            size: 12, color: AppColors.textSecondary),
                        const SizedBox(width: 6),
                        Text(
                          "${exhibition.exhibition.city}, ${exhibition.exhibition.state}",
                         // "${exhibition.city}, ${exhibition.state}",
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // Txn summary bar
                    Row(
                      children: [
                        _MiniStat(
                          label: "Agreement",
                          value: "₹${exhibition.totalAgreementAmount}",
                          color: _accent,
                        ),

                        const SizedBox(width: 8),

                        _MiniStat(
                          label: "Paid",
                          value: "₹${exhibition.totalPaid}",
                          color: Colors.green,
                        ),

                        const SizedBox(width: 8),

                        _MiniStat(
                          label: "Remaining",
                          value: "₹${exhibition.totalRemaining}",
                          color: Colors.orange,
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: onStallsTap,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: _accent.withOpacity(0.07),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: _accent.withOpacity(0.15),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.store_mall_directory_outlined,
                              size: 18,
                              color: _accent,
                            ),

                            const SizedBox(width: 8),

                            Text(
                              "View Stalls",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: _accent,
                              ),
                            ),

                            const Spacer(),

                            Text(
                              "${exhibition.stalls.length} Stalls",
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppColors.textSecondary,
                              ),
                            ),

                            const SizedBox(width: 6),

                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 12,
                              color: _accent,
                            ),
                          ],
                        ),
                      ),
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

class _MiniStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _MiniStat({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 8,
          horizontal: 4,
        ),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),

            const SizedBox(height: 3),

            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w500,
                color: color.withOpacity(0.75),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyExhibitions extends StatelessWidget {
  const _EmptyExhibitions();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.07),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.store_outlined,
                size: 52, color: AppColors.primary),
          ),
          const SizedBox(height: 16),
          const Text(
            "No exhibitions assigned",
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary),
          ),
          const SizedBox(height: 6),
          const Text(
            "This worker hasn't been\nassigned to any exhibition yet",
            style: TextStyle(
                fontSize: 13, color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _ExhibitionSelectorSheet extends StatefulWidget {
  final List<Exhibition> exhibitions;

  const _ExhibitionSelectorSheet({
    required this.exhibitions,
  });

  @override
  State<_ExhibitionSelectorSheet> createState() =>
      _ExhibitionSelectorSheetState();
}

class _ExhibitionSelectorSheetState
    extends State<_ExhibitionSelectorSheet> {

  final TextEditingController _searchCtrl =
  TextEditingController();

  late List<Exhibition> _filtered;

  @override
  void initState() {
    super.initState();

    _filtered = List.from(widget.exhibitions);
  }

  void _search(String value) {
    final query = value.trim().toLowerCase();

    setState(() {
      if (query.isEmpty) {
        _filtered = List.from(widget.exhibitions);
      } else {
        _filtered = widget.exhibitions.where((ex) {
          return ex.name.toLowerCase().contains(query) ||
              ex.city.toLowerCase().contains(query) ||
              ex.venue.toLowerCase().contains(query);
        }).toList();
      }
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.78,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [

          // Handle
          const SizedBox(height: 10),

          Container(
            width: 45,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
          ),

          const SizedBox(height: 18),

          // Header
          const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 20,
            ),
            child: Row(
              children: [
                Icon(
                  Icons.event_available_rounded,
                  color: AppColors.primary,
                ),

                SizedBox(width: 10),

                Text(
                  "Select Exhibition",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Search
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            child: TextField(
              controller: _searchCtrl,
              onChanged: _search,
              decoration: InputDecoration(
                hintText: "Search exhibition...",
                prefixIcon: const Icon(
                  Icons.search_rounded,
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          Expanded(
            child: _filtered.isEmpty
                ? const Center(
              child: Text(
                "No exhibitions found",
              ),
            )
                : ListView.separated(
              padding: const EdgeInsets.fromLTRB(
                16,
                4,
                16,
                24,
              ),
              itemCount: _filtered.length,
              separatorBuilder: (_, __) =>
              const SizedBox(height: 8),
              itemBuilder: (_, index) {
                final ex = _filtered[index];

                return Material(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(14),
                  child: InkWell(
                    borderRadius:
                    BorderRadius.circular(14),

                    onTap: () {
                      Navigator.pop(
                        context,
                        ex,
                      );
                    },

                    child: Container(
                      padding:
                      const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        borderRadius:
                        BorderRadius.circular(14),
                        border: Border.all(
                          color:
                          Colors.grey.shade200,
                        ),
                      ),
                      child: Row(
                        children: [

                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: AppColors.primary
                                  .withOpacity(0.08),
                              borderRadius:
                              BorderRadius.circular(
                                12,
                              ),
                            ),
                            child: const Icon(
                              Icons
                                  .storefront_rounded,
                              color:
                              AppColors.primary,
                            ),
                          ),

                          const SizedBox(width: 12),

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,
                              children: [

                                Text(
                                  ex.name,
                                  style:
                                  const TextStyle(
                                    fontWeight:
                                    FontWeight.w700,
                                    fontSize: 14,
                                  ),
                                ),

                                const SizedBox(
                                  height: 4,
                                ),

                                Text(
                                  ex.venue.isEmpty
                                      ? "Venue not available"
                                      : ex.venue,
                                  maxLines: 1,
                                  overflow:
                                  TextOverflow.ellipsis,
                                  style:
                                  const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),

                                if (ex.city.isNotEmpty)
                                  Padding(
                                    padding:
                                    const EdgeInsets
                                        .only(
                                      top: 2,
                                    ),
                                    child: Text(
                                      ex.city,
                                      style:
                                      const TextStyle(
                                        fontSize: 11,
                                        color:
                                        Colors.grey,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),

                          const Icon(
                            Icons
                                .arrow_forward_ios_rounded,
                            size: 14,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ),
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