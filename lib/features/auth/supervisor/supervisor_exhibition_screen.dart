// ─── lib/features/auth/supervisor/supervisor_exhibitions_screen.dart ───

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/core/constants/date_helper.dart';
import 'package:sem_group_new/features/auth/supervisor/supervisor_modal.dart';
import 'package:sem_group_new/features/auth/supervisor/supervisor_transaction_Screen.dart';
import 'package:sem_group_new/features/auth/supervisor/supervisor_viewmodal.dart';
import 'package:sem_group_new/theme/app_colors.dart';

class SupervisorExhibitionsScreen extends ConsumerWidget {
  final SupervisorModel supervisor;

  const SupervisorExhibitionsScreen({super.key, required this.supervisor});

  String get _initials {
    final parts = supervisor.fullName.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return supervisor.fullName.isNotEmpty
        ? supervisor.fullName[0].toUpperCase()
        : 'S';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final liveSupervisor = ref.watch(supervisorListProvider).maybeWhen(
          data: (list) => list.firstWhere(
            (s) => s.id == supervisor.id,
            orElse: () => supervisor,
          ),
          orElse: () => supervisor,
        );
    return Scaffold(
      backgroundColor: AppColors.background,
      body: RefreshIndicator(
        onRefresh: () => ref.read(supervisorListProvider.notifier).load(),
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
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 20, bottom: 14),
              title: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    liveSupervisor.fullName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    "${liveSupervisor.exhibitions.length} Exhibitions",
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.75),
                        fontSize: 11),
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
                  Positioned(
                    right: -30, top: -20,
                    child: Container(
                      width: 160, height: 160,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.06),
                      ),
                    ),
                  ),
                  // Avatar in header
                  Positioned(
                    right: 20, bottom: 40,
                    child: Container(
                      width: 60, height: 60,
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
            child: _StatsRow(supervisor: liveSupervisor),
          ),

          // ── EXHIBITIONS ───────────────────────────────────────────
          if (liveSupervisor.exhibitions.isEmpty)
            const SliverFillRemaining(child: _EmptyExhibitions())
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (ctx, i) {
                    final ex = liveSupervisor.exhibitions[i];
                    final relatedTxns = liveSupervisor.transactions
                        .where((t) => t.exhibitionName == ex.name)
                        .toList();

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
                            builder: (_) => SupervisorTransactionsScreen(
                              supervisor: liveSupervisor,
                              exhibition: ex,
                              transactions: relatedTxns,
                            ),
                          ),
                        );
                        ref.read(supervisorListProvider.notifier).load();
                      },
                    );
                  },
                  childCount: liveSupervisor.exhibitions.length,
                ),
              ),
            ),
        ],
        ),
      ),
    );
  }
}

// ── Stats Row ──────────────────────────────────────────────────────────────

class _StatsRow extends StatelessWidget {
  final SupervisorModel supervisor;
  const _StatsRow({required this.supervisor});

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
            value: supervisor.mobileNumber,
            color: AppColors.primary,
          ),
          _Divider(),
          _StatItem(
            icon: Icons.receipt_long_outlined,
            label: "Transactions",
            value: "${supervisor.transactions.length}",
            color: const Color(0xFF0891B2),
          ),
          _Divider(),
          _StatItem(
            icon: Icons.currency_rupee_rounded,
            label: "Total Paid",
            value: "₹${supervisor.totalTransactionAmount}",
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
                fontSize: 13, fontWeight: FontWeight.w700, color: color),
            overflow: TextOverflow.ellipsis,
          ),
          Text(label,
              style: const TextStyle(
                  fontSize: 10, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1, height: 40,
      color: AppColors.border,
      margin: const EdgeInsets.symmetric(horizontal: 4),
    );
  }
}

// ── Exhibition Card ────────────────────────────────────────────────────────

class _ExhibitionCard extends StatelessWidget {
  final SupervisorExhibition exhibition;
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
    Color(0xFF0D9488), Color(0xFF0891B2), Color(0xFF7C3AED),
    Color(0xFFDB2777), Color(0xFFD97706),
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
              // Header
              Container(
                padding: const EdgeInsets.all(14),
                decoration:
                BoxDecoration(color: _accent.withOpacity(0.05)),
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
                          Text(exhibition.name,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              )),
                          Text(exhibition.venue,
                              style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary)),
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right_rounded,
                        color: _accent.withOpacity(0.5)),
                  ],
                ),
              ),
              // Details
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
                child: Column(
                  children: [
                    _DetailRow(
                      icon: Icons.calendar_today_outlined,
                      text:
                      "${DateHelper.formatDate(exhibition.startDate)} → ${DateHelper.formatDate(exhibition.endDate)}",
                    ),

                    // _DetailRow(
                    //   icon: Icons.calendar_today_outlined,
                    //   text: "${exhibition.startDate}  →  ${exhibition.endDate}",
                    // ),
                    const SizedBox(height: 4),
                    _DetailRow(
                      icon: Icons.location_on_outlined,
                      text: "${exhibition.city}, ${exhibition.state}",
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _MiniStat(
                            label: "Transactions",
                            value: "$transactionCount",
                            color: _accent),
                        const SizedBox(width: 8),
                        _MiniStat(
                            label: "Total Spent",
                            value: "₹$transactionTotal",
                            color: const Color(0xFF059669)),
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

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _DetailRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 12, color: AppColors.textSecondary),
        const SizedBox(width: 6),
        Expanded(
          child: Text(text,
              style: const TextStyle(
                  fontSize: 12, color: AppColors.textSecondary)),
        ),
      ],
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _MiniStat(
      {required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Text(value,
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: color)),
            const SizedBox(width: 6),
            Text(label,
                style: TextStyle(
                    fontSize: 10, color: color.withOpacity(0.7))),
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
          const Text("No exhibitions assigned",
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary)),
          const SizedBox(height: 6),
          const Text(
            "This supervisor hasn't been\nassigned to any exhibition yet",
            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}