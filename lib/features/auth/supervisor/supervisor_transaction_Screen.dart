// ─── lib/features/auth/supervisor/supervisor_transactions_screen.dart ───

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/core/constants/date_helper.dart';
import 'package:sem_group_new/features/DealAmount/deal_amount_model.dart';
import 'package:sem_group_new/features/DealAmount/deal_amount_provider.dart';
import 'package:sem_group_new/features/DealAmount/deal_amount_repository.dart';
import 'package:sem_group_new/features/auth/supervisor/supervisor_modal.dart';
import 'package:sem_group_new/features/auth/supervisor/supervisor_viewmodal.dart';
import 'package:sem_group_new/theme/app_colors.dart';
import 'package:sem_group_new/features/auth/RoleBasedPermission/SessionManager.dart';
import 'package:sem_group_new/features/DealAmount/add_deal_amount_sheet.dart';
import 'package:intl/intl.dart';

import 'package:sem_group_new/features/DealAmount/transactionPurposeTotal/purpose_total_provider.dart';

import 'package:sem_group_new/features/DealAmount/transactionPurposeTotal/purpose_total_model.dart';


    typedef TotalsKey = ({
    String exhibitionId,
    String supervisorId,
    });


class SupervisorTransactionsScreen extends ConsumerStatefulWidget {
  final SupervisorModel supervisor;
  final SupervisorExhibition exhibition;
  final List<SupervisorTransaction> transactions;



  const SupervisorTransactionsScreen({
    super.key,
    required this.supervisor,
    required this.exhibition,
    required this.transactions,
  });

  @override
  ConsumerState<SupervisorTransactionsScreen> createState() =>
      _SupervisorTransactionsScreenState();
}

class _SupervisorTransactionsScreenState extends ConsumerState<SupervisorTransactionsScreen> {


  ({String exhibitionId, bool isSupervisor, String personId}) get _totalsKey => (
  exhibitionId: widget.exhibition.id,
  personId: widget.supervisor.id,
  isSupervisor: true,
  );

  List<DealAmount> _dealAmounts = [];
  bool _loadingDeals = true;
  String? _dealError;

  int get _dealTotal => _dealAmounts.fold(0, (sum, d) => sum + d.totalAmount);

  List<SupervisorTransaction> get _liveTransactions {
    final supervisorList = ref.watch(supervisorListProvider).maybeWhen(
          data: (list) => list,
          orElse: () => <SupervisorModel>[],
        );
    final liveSupervisor = supervisorList.firstWhere(
      (s) => s.id == widget.supervisor.id,
      orElse: () => widget.supervisor,
    );
    return liveSupervisor.transactions
        .where((t) => t.exhibitionName == widget.exhibition.name)
        .toList();
  }

  int get _grandTotal => _liveTransactions.fold(0, (sum, t) => sum + t.totalAmount,);

  void _openAddDealAmount() {
    AddDealAmountSheet.show(
      context,
      exhibitionId: widget.exhibition.id,
      exhibitionName: widget.exhibition.name,
      personId: widget.supervisor.id,
      isSupervisor: true,

      onSuccess: (updatedList) {
        setState(() {
          _dealAmounts = updatedList;
        });

        ref.invalidate(
          purposeTotalsProvider(
            _totalsKey,
          ),
        );
      },
    );
  }

  void _openEditDealAmount(DealAmount deal) {
    AddDealAmountSheet.show(
      context,
      exhibitionId: widget.exhibition.id,
      exhibitionName: widget.exhibition.name,
      personId: widget.supervisor.id,
      isSupervisor: true,
      editingDeal: deal,
      onSuccess: (updatedList) {
        setState(() => _dealAmounts = updatedList);

        _loadDealAmounts();

        ref.invalidate(
          purposeTotalsProvider(_totalsKey),
        );
      },
    );
  }

  Future<void> _deleteDealAmount(DealAmount deal) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Deal Amount'),
        content: const Text(
          'Are you sure you want to delete this deal amount?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    final success = await ref
        .read(dealAmountProvider(widget.exhibition.id).notifier)
        .deleteDealAmount(deal.id);

    if (success) {
      _loadDealAmounts();

      ref.invalidate(purposeTotalsProvider(_totalsKey));

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Deal amount deleted successfully'),
          ),
        );
      }
    }
  }


  @override
  void initState() {
    super.initState();
    _loadDealAmounts();
  }

  Future<void> _loadDealAmounts() async {
    setState(() {
      _loadingDeals = true;
      _dealError = null;
    });

    try {
      final repo = DealAmountRepository();

      final data =
      await repo.getDealAmountsByPerson(
        personId: widget.supervisor.id,
        isSupervisor: true,
      );

      if (mounted) {
        setState(() {
          _dealAmounts = data;
          _loadingDeals = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _dealError = e.toString();
          _loadingDeals = false;
        });
      }
    }
  }

  // int get _grandTotal =>
  //     transactions.fold(0, (sum, t) => sum + t.totalAmount);

  @override
  Widget build(BuildContext context) {

    final totalsAsync =
    ref.watch(
      purposeTotalsProvider(
        _totalsKey,
      ),
    );
    return Scaffold(
      backgroundColor: AppColors.background,
      body: RefreshIndicator(
        onRefresh: () async {
          await _loadDealAmounts();
          ref.invalidate(purposeTotalsProvider(_totalsKey));
          await ref.read(supervisorListProvider.notifier).load();
        },
        child: CustomScrollView(
        slivers: [
          // ── APP BAR ───────────────────────────────────────────────
          SliverAppBar(
            expandedHeight: 155,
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
                    widget.exhibition.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    widget.supervisor.fullName,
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

                  ElevatedButton.icon(
                    onPressed: () {
                      AddDealAmountSheet.show(
                        context,
                        exhibitionId: widget.exhibition.id,
                        exhibitionName: widget.exhibition.name,
                        personId: SessionManager.userId,
                        isSupervisor: true,
                        onSuccess: (updatedList) {
                          setState(() {
                            _dealAmounts = updatedList;
                          });

                          ref.invalidate(
                            purposeTotalsProvider(
                              _totalsKey,
                            ),
                          );
                        },
                      );
                    },
                    icon: const Icon(Icons.add),
                    label: const Text("Add Expense"),
                  ),

                  // ElevatedButton.icon(
                  //   onPressed: _openAddDealAmount,
                  //   icon: const Icon(Icons.add),
                  //   label: const Text("Add Deal Amount"),
                  // )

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
                  Positioned(
                    right: 16, bottom: 10,
                    child: Icon(Icons.manage_accounts_rounded,
                        size: 64, color: Colors.white.withOpacity(0.10)),
                  ),
                ],
              ),
            ),
          ),

          // ── EXHIBITION INFO CARD ──────────────────────────────────
          SliverToBoxAdapter(
            child: _ExhibitionInfoCard(
              exhibition: widget.exhibition,
              supervisor: widget.supervisor,
            ),
          ),

          // ── SUMMARY CARD ──────────────────────────────────────────
          SliverToBoxAdapter(
            child: _SummaryCard(
              totalTxns: _liveTransactions.length,
              grandTotal: _grandTotal,
            ),
          ),


          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              16,
              24,
              16,
              6,
            ),
            sliver: SliverToBoxAdapter(
              child: _SectionHeader(
                title: "PURPOSE COMPARISON",
                trailing: IconButton(
                  onPressed: () {
                    ref.invalidate(
                      purposeTotalsProvider(
                        _totalsKey,
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.refresh_rounded,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              16,
              0,
              16,
              0,
            ),
            sliver: SliverToBoxAdapter(
              child: _PurposeComparisonTable(
                dealAmounts: _dealAmounts,
                totalsAsync: totalsAsync,
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              16,
              24,
              16,
              6,
            ),
            sliver: SliverToBoxAdapter(
              child: _SectionHeader(
                title: "Add Expense",
                trailing: TextButton.icon(
                  onPressed: () {
                    _openAddDealAmount();
                    //   context,
                    //   exhibitionId: widget.exhibition.id,
                    //   exhibitionName: widget.exhibition.name,
                    //   personId: widget.supervisor.id,
                    //   isSupervisor: true,
                    // );
                  },
                  icon: const Icon(
                    Icons.add_rounded,
                    size: 14,
                  ),
                  label: const Text("Add"),
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              16,
              0,
              16,
              0,
            ),
            sliver: SliverToBoxAdapter(
              child: _loadingDeals
                  ? const _DealLoadingCard()
                  : _dealError != null
                  ? _DealErrorCard(
                message: _dealError!,
                onRetry: _loadDealAmounts,
              )
                  : _dealAmounts.isEmpty
                  ? _DealEmptyCard(
                onAdd: () {

                  _openAddDealAmount();
                  // AddDealAmountSheet.show(
                  //   context,
                  //   exhibitionId:
                  //   widget.exhibition.id,
                  //   exhibitionName:
                  //   widget.exhibition.name,
                  //   personId:
                  //   widget.supervisor.id,
                  //   isSupervisor: true,
                  // );
                },
              )
                  : _DealAmountsList(
                dealAmounts: _dealAmounts,
                onEdit: _openEditDealAmount,
                onDelete: _deleteDealAmount,
              )
            ),
          ),


          // ── SECTION TITLE ─────────────────────────────────────────
          if (_liveTransactions.isNotEmpty)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    Container(
                      width: 3, height: 14,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      "TRANSACTION HISTORY",
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textSecondary,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // ── TRANSACTIONS ──────────────────────────────────────────
          if (_liveTransactions.isEmpty)
            const SliverFillRemaining(child: _EmptyTransactions())
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (ctx, i) => _TransactionCard(
                    transaction: _liveTransactions[i],
                    index: i,
                  ),
                  childCount: _liveTransactions.length,
                ),
              ),
            ),
        ],
        ),
      ),
    );
  }
}

// ── Exhibition Info Card ───────────────────────────────────────────────────

class _ExhibitionInfoCard extends StatelessWidget {
  final SupervisorExhibition exhibition;
  final SupervisorModel supervisor;

  const _ExhibitionInfoCard(
      {required this.exhibition, required this.supervisor});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.store_rounded,
                    color: AppColors.primary, size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(exhibition.name,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        )),
                    Text(exhibition.organiser,
                        style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(height: 1, color: AppColors.border),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _DetailItem(
                  icon: Icons.location_on_outlined,
                  text: "${exhibition.venue} "
                   //   "${exhibition.city}",
                ),
              ),
              Expanded(
                child: _DetailItem(icon: Icons.calendar_today_outlined,
                  text: "${DateHelper.formatDate(exhibition.startDate)} → ${DateHelper.formatDate(exhibition.endDate)}",
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Supervisor info row
          Row(
            children: [
              Expanded(
                child: _DetailItem(
                  icon: Icons.manage_accounts_outlined,
                  text: supervisor.fullName,
                ),
              ),
              Expanded(
                child: _DetailItem(
                  icon: Icons.email_outlined,
                  text: supervisor.gmail,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DetailItem extends StatelessWidget {
  final IconData icon;
  final String text;
  const _DetailItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 12, color: AppColors.textSecondary),
        const SizedBox(width: 4),
        Expanded(
          child: Text(text,
              style: const TextStyle(
                  fontSize: 11, color: AppColors.textSecondary)),
        ),
      ],
    );
  }
}

// ── Summary Card ───────────────────────────────────────────────────────────

class _SummaryCard extends StatelessWidget {
  final int totalTxns;
  final int grandTotal;
  const _SummaryCard(
      {required this.totalTxns, required this.grandTotal});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0D9488), Color(0xFF0F766E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.25),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Total Transactions",
                    style:
                    TextStyle(color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 2),
                Text("$totalTxns",
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w800)),
              ],
            ),
          ),
          Container(
            width: 1, height: 50,
            color: Colors.white.withOpacity(0.2),
            margin: const EdgeInsets.symmetric(horizontal: 16),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Amount Paid",
                    style:
                    TextStyle(color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 2),
                Text("₹$grandTotal",
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w800)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Transaction Card ───────────────────────────────────────────────────────

class _TransactionCard extends StatefulWidget {
  final SupervisorTransaction transaction;
  final int index;

  const _TransactionCard({required this.transaction, required this.index});

  @override
  State<_TransactionCard> createState() => _TransactionCardState();
}

class _TransactionCardState extends State<_TransactionCard> {
  bool _expanded = false;

  static const _modeColors = {
    'cash': Color(0xFF059669),
    'online': Color(0xFF0891B2),
    'upi': Color(0xFF7C3AED),
    'cheque': Color(0xFFD97706),
  };

  static const _modeIcons = {
    'cash': Icons.payments_rounded,
    'online': Icons.phone_android_rounded,
    'upi': Icons.qr_code_rounded,
    'cheque': Icons.article_rounded,
  };

  Color get _modeColor =>
      _modeColors[widget.transaction.paymentMode.toLowerCase()] ??
          AppColors.primary;

  IconData get _modeIcon =>
      _modeIcons[widget.transaction.paymentMode.toLowerCase()] ??
          Icons.payment;

  @override
  Widget build(BuildContext context) {
    final txn = widget.transaction;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Column(
          children: [
            // Main row
            GestureDetector(
              onTap: () => setState(() => _expanded = !_expanded),
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    // Mode icon
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: _modeColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(_modeIcon,
                          color: _modeColor, size: 20),
                    ),
                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            DateHelper.formatDate(txn.transactionDate),
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),

                          // Text(
                          //   txn.transactionDate,
                          //   style: const TextStyle(
                          //     fontSize: 13,
                          //     fontWeight: FontWeight.w600,
                          //     color: AppColors.textPrimary,
                          //   ),
                          // ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              _PillTag(
                                label: txn.paymentMode.toUpperCase(),
                                color: _modeColor,
                              ),
                              if (txn.remark.isNotEmpty) ...[
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    txn.remark,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: AppColors.textSecondary,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Amount + toggle
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "₹${txn.totalAmount}",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        AnimatedRotation(
                          turns: _expanded ? 0.5 : 0,
                          duration: const Duration(milliseconds: 200),
                          child: const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            size: 18,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Expanded: purpose breakdown
            AnimatedCrossFade(
              firstChild: const SizedBox(width: double.infinity),
              secondChild: _PurposesBreakdown(purposes: txn.purposes),
              crossFadeState: _expanded
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 250),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Purposes Breakdown ─────────────────────────────────────────────────────

class _PurposesBreakdown extends StatelessWidget {
  final List<SupervisorPurposeDetail> purposes;
  const _PurposesBreakdown({required this.purposes});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
      child: Column(
        children: [
          const Divider(height: 1, color: AppColors.border),
          const SizedBox(height: 10),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "PURPOSE BREAKDOWN",
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: AppColors.textSecondary,
                letterSpacing: 1.1,
              ),
            ),
          ),
          const SizedBox(height: 8),
          ...purposes.map((p) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              children: [
                Container(
                  width: 6, height: 6,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _capitalize(p.purpose),
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Text(
                  "₹${p.amount}",
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          )),
          const Divider(height: 16, color: AppColors.border),
          Row(
            children: [
              const Expanded(
                child: Text("Total",
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary)),
              ),
              Text(
                "₹${purposes.fold(0, (s, p) => s + p.amount)}",
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _capitalize(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}

class _PillTag extends StatelessWidget {
  final String label;
  final Color color;
  const _PillTag({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(label,
          style: TextStyle(
              fontSize: 9, fontWeight: FontWeight.w700, color: color)),
    );
  }
}

class _EmptyTransactions extends StatelessWidget {
  const _EmptyTransactions();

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
            child: const Icon(Icons.receipt_long_outlined,
                size: 52, color: AppColors.primary),
          ),
          const SizedBox(height: 16),
          const Text("No transactions",
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary)),
          const SizedBox(height: 6),
          const Text(
            "No payments recorded for\nthis exhibition yet",
            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _DealLoadingCard extends StatelessWidget {
  const _DealLoadingCard();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border)),
      child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        SizedBox(
            width: 18, height: 18,
            child: CircularProgressIndicator(strokeWidth: 2)),
        SizedBox(width: 12),
        Text('Loading deal amounts…',
            style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
      ]),
    );
  }
}

class _DealErrorCard extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _DealErrorCard({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: AppColors.error.withOpacity(0.06),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.error.withOpacity(0.25))),
      child: Row(children: [
        const Icon(Icons.error_outline_rounded,
            color: AppColors.error, size: 20),
        const SizedBox(width: 10),
        Expanded(
            child: Text(message,
                style: const TextStyle(fontSize: 13, color: AppColors.error))),
        TextButton(
          onPressed: onRetry,
          style: TextButton.styleFrom(
              foregroundColor: AppColors.error,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap),
          child: const Text('Retry',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
        ),
      ]),
    );
  }
}

class _DealAmountsList extends StatelessWidget {
  final List<DealAmount> dealAmounts;

  final Function(DealAmount) onEdit;
  final Function(DealAmount) onDelete;

  const _DealAmountsList({
    super.key,
    required this.dealAmounts,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border)),
      child: Column(children: [
        for (int i = 0; i < dealAmounts.length; i++) ...[
          if (i > 0)
            const Divider(height: 1, indent: 16, endIndent: 16,
                color: AppColors.border),
          _DealAmountRow(
            item: dealAmounts[i],
            index: i,
            onEdit: () => onEdit(dealAmounts[i]),
            onDelete: () => onDelete(dealAmounts[i]),
          ),
        ],
        Container(
          padding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.04),
            borderRadius:
            const BorderRadius.vertical(bottom: Radius.circular(16)),
          ),
          child: Row(children: [
            const Icon(Icons.calculate_rounded,
                size: 14, color: AppColors.primary),
            const SizedBox(width: 8),
            const Text("Total Deal Budget",
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary)),
            const Spacer(),
            Text(
              "₹${dealAmounts.fold<int>(0, (s, d) => s + d.totalAmount)}",
              style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary),
            ),



          ]),
        ),
      ]),
    );
  }
}

class _DealEmptyCard extends StatelessWidget {
  final VoidCallback onAdd;
  const _DealEmptyCard({required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border)),
      child: Row(children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.08),
              shape: BoxShape.circle),
          child: const Icon(Icons.account_balance_wallet_outlined,
              color: AppColors.primary, size: 22),
        ),
        const SizedBox(width: 14),
        const Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('No deal amounts yet',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary)),
            SizedBox(height: 2),
            Text('Tap Add to set a budget for this labour',
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          ]),
        ),
        IconButton(
          onPressed: onAdd,
          icon: const Icon(Icons.add_circle_rounded,
              color: AppColors.primary, size: 28),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
      ]),
    );
  }
}

class _DealAmountRow extends StatelessWidget {
  final DealAmount item;
  final int index;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  const _DealAmountRow({required this.item, required this.index,  required this.onEdit,
    required this.onDelete,});

  static const _rowColors = [
    Color(0xFF0D9488), Color(0xFF0891B2), Color(0xFF7C3AED),
    Color(0xFFDB2777), Color(0xFFD97706), Color(0xFF059669),
  ];
  Color get _color => _rowColors[index % _rowColors.length];

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      ...item.purposes.map((purpose) {
        final emoji = kPurposeIcons[purpose.purpose] ?? '💼';
        final label = kPurposeLabels[purpose.purpose] ?? purpose.purpose;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(children: [
            Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                  color: _color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10)),
              child: Center(
                  child: Text(emoji,
                      style: const TextStyle(fontSize: 16))),
            ),
            const SizedBox(width: 12),
            Expanded(
                child: Text(label,
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary))),
            Text("₹${purpose.amount}",
                style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: _color)),
          ]),
        );
      }),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
        child: Row(mainAxisAlignment: MainAxisAlignment.end, children: [

          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == "edit") {
                onEdit();
              } else if (value == "delete") {
                onDelete();
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(
                value: "edit",
                child: Text("Edit"),
              ),
              PopupMenuItem(
                value: "delete",
                child: Text("Delete"),
              ),
            ],
          ),

          Text('Total: ₹${item.totalAmount}',
              style: TextStyle(
                  color: _color,
                  fontWeight: FontWeight.w800,
                  fontSize: 13)),
        ]),
      ),


    ]);
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final Widget? trailing;
  const _SectionHeader({required this.title, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Container(
          width: 3, height: 14,
          decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(4))),
      const SizedBox(width: 8),
      Text(title,
          style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
              letterSpacing: 1.2)),
      if (trailing != null) ...[const Spacer(), trailing!],
    ]);
  }
}

class _PurposeComparisonTable extends StatelessWidget {
  final List<DealAmount> dealAmounts;
  final AsyncValue<PurposeTotalsResponse> totalsAsync;

  const _PurposeComparisonTable({
    required this.dealAmounts,
    required this.totalsAsync,
  });

  /// Build a flat map: purpose → deal amount (from ALL deal records)
  Map<String, int> _buildDealMap() {
    final map = <String, int>{};
    for (final deal in dealAmounts) {
      for (final p in deal.purposes) {
        final key = p.purpose.toLowerCase();
        map[key] = (map[key] ?? 0) + p.amount;
      }
    }
    return map;
  }

  @override
  Widget build(BuildContext context) {
    return totalsAsync.when(
      loading: () => _tableShell(
        child: const Padding(
          padding: EdgeInsets.all(24),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 16, height: 16,
                  child: CircularProgressIndicator(
                      strokeWidth: 2, color: AppColors.primary),
                ),
                SizedBox(width: 10),
                Text("Loading comparison…",
                    style: TextStyle(
                        fontSize: 12, color: AppColors.textSecondary)),
              ],
            ),
          ),
        ),
      ),
      error: (e, _) => _tableShell(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            const Icon(Icons.info_outline_rounded,
                color: AppColors.textSecondary, size: 16),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                "Transaction totals unavailable. Add transactions to see comparison.",
                style: const TextStyle(
                    fontSize: 12, color: AppColors.textSecondary),
              ),
            ),
          ]),
        ),
      ),
      data: (totals) {
        final dealMap = _buildDealMap();

        // Collect all unique purposes from BOTH sources
        final allPurposes = <String>{};
        for (final key in dealMap.keys) allPurposes.add(key);
        for (final t in totals.purposeTotals) {
          allPurposes.add(t.purpose.toLowerCase());
        }

        // Build txn map: purpose → total_amount
        final txnMap = <String, PurposeTotalItem>{};
        for (final t in totals.purposeTotals) {
          txnMap[t.purpose.toLowerCase()] = t;
        }

        final rows = allPurposes.toList()..sort();

        // Grand totals
        final dealGrand =
        dealMap.values.fold(0, (s, v) => s + v);
        final txnGrand = totals.grandTotal;
        final diff = dealGrand - txnGrand;

        return _tableShell(
          child: Column(children: [
            // ── Table header ─────────────────────────────────────
            Container(
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(14)),
              ),
              child: _TableRow(
                isHeader: true,
                purpose: "Purpose",
                dealAmount: "Expense Amt",
                txnTotal: "Deal Amount",
                diff: "Diff",
              ),
            ),

            // ── Data rows ─────────────────────────────────────────
            ...rows.asMap().entries.map((entry) {
              final i = entry.key;
              final purpose = entry.value;
              final deal = dealMap[purpose] ?? 0;
              final txn = txnMap[purpose]?.totalAmount ?? 0;
              final rowDiff = deal - txn;
              final isLast = i == rows.length - 1;

              return Container(
                decoration: BoxDecoration(
                  color: i.isEven
                      ? Colors.white
                      : AppColors.primary.withOpacity(0.03),
                  borderRadius: isLast && rows.length > 0
                      ? BorderRadius.zero
                      : null,
                ),
                child: _TableRow(
                  isHeader: false,
                  purpose: _cap(purpose),
                  dealAmount: deal > 0 ? _fmt(deal) : "—",
                  txnTotal: txn > 0 ? _fmt(txn) : "—",
                  diff: rowDiff == 0
                      ? "✓"
                      : rowDiff > 0
                      ? "-${_fmt(rowDiff)}"
                      : "+${_fmt(rowDiff.abs())}",
                  dealColor: deal > 0 ? AppColors.textPrimary : AppColors.textSecondary,
                  txnColor: txn > 0 ? AppColors.textPrimary : AppColors.textSecondary,
                  diffColor: rowDiff == 0
                      ? const Color(0xFF059669)
                      : rowDiff > 0
                      ? const Color(0xFFDC2626)
                      : const Color(0xFF059669),
                  hasBorder: !isLast,
                ),
              );
            }),

            // ── Grand total row ───────────────────────────────────
            Container(
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.06),
                borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(14)),
                border: const Border(
                    top: BorderSide(color: AppColors.border, width: 1.5)),
              ),
              child: _TableRow(
                isHeader: false,
                isTotal: true,
                purpose: "Total",
                dealAmount: _fmt(dealGrand),
                txnTotal: _fmt(txnGrand),
                diff: diff == 0
                    ? "✓ Balanced"
                    : diff > 0
                    ? "-${_fmt(diff)} remaining"
                    : "+${_fmt(diff.abs())} extra",
                dealColor: AppColors.primary,
                txnColor: AppColors.primary,
                diffColor: diff == 0
                    ? const Color(0xFF059669)
                    : diff > 0
                    ? const Color(0xFFDC2626)
                    : const Color(0xFF059669),
              ),
            ),

            // ── Legend ────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
              child: Row(children: [
                _LegendDot(color: const Color(0xFF059669), label: "On budget"),
                const SizedBox(width: 16),
                _LegendDot(color: const Color(0xFFDC2626), label: "Over budget"),
                const SizedBox(width: 16),
                _LegendDot(color: const Color(0xFF059669), label: "Under spent", outlined: true),
              ]),
            ),
          ]),
        );
      },
    );
  }

  Widget _tableShell({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }
}


String _fmt(int v) => NumberFormat('#,##,###').format(v);
String _cap(String s) => s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

// ── Table Row ─────────────────────────────────────────────────────────────────

class _TableRow extends StatelessWidget {
  final bool isHeader;
  final bool isTotal;
  final String purpose;
  final String dealAmount;
  final String txnTotal;
  final String diff;
  final Color? dealColor;
  final Color? txnColor;
  final Color? diffColor;
  final bool hasBorder;

  const _TableRow({
    required this.isHeader,
    required this.purpose,
    required this.dealAmount,
    required this.txnTotal,
    required this.diff,
    this.isTotal = false,
    this.dealColor,
    this.txnColor,
    this.diffColor,
    this.hasBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    final purposeStyle = isHeader
        ? const TextStyle(
        color: Colors.white,
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.3)
        : isTotal
        ? const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 13,
        fontWeight: FontWeight.w800)
        : const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 13,
        fontWeight: FontWeight.w500);

    TextStyle _valStyle(Color? color) => isHeader
        ? const TextStyle(
        color: Colors.white,
        fontSize: 11,
        fontWeight: FontWeight.w700)
        : isTotal
        ? TextStyle(
        color: color ?? AppColors.primary,
        fontSize: 13,
        fontWeight: FontWeight.w800)
        : TextStyle(
        color: color ?? AppColors.textPrimary,
        fontSize: 13,
        fontWeight: FontWeight.w600);

    return Container(
      decoration: hasBorder
          ? const BoxDecoration(
          border: Border(
              bottom: BorderSide(color: AppColors.border, width: 0.5)))
          : null,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      child: Row(children: [
        // Purpose column — wider
        Expanded(
          flex: 3,
          child: Text(purpose, style: purposeStyle,
              overflow: TextOverflow.ellipsis),
        ),
        // Deal Amount column
        Expanded(
          flex: 3,
          child: Text(dealAmount,
              style: _valStyle(dealColor),
              textAlign: TextAlign.center),
        ),
        // Transaction Total column
        Expanded(
          flex: 3,
          child: Text(txnTotal,
              style: _valStyle(txnColor),
              textAlign: TextAlign.center),
        ),
        // Diff column — narrower
        Expanded(
          flex: 3,
          child: Text(diff,
              style: _valStyle(diffColor).copyWith(fontSize: isTotal ? 11 : 12),
              textAlign: TextAlign.right,
              overflow: TextOverflow.ellipsis),
        ),
      ]),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  final bool outlined;
  const _LegendDot(
      {required this.color, required this.label, this.outlined = false});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Container(
        width: 10, height: 10,
        decoration: BoxDecoration(
          color: outlined ? Colors.transparent : color,
          borderRadius: BorderRadius.circular(3),
          border: outlined ? Border.all(color: color, width: 1.5) : null,
        ),
      ),
      const SizedBox(width: 5),
      Text(label,
          style: const TextStyle(
              fontSize: 9, color: AppColors.textSecondary)),
    ]);
  }
}