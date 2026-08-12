// ─── lib/features/auth/transporter/transporter_transactions_screen.dart ───

import 'package:flutter/material.dart';
import 'package:sem_group_new/features/auth/model/transporter_model.dart';
import 'package:sem_group_new/theme/app_colors.dart';

class TransporterTransactionsScreen extends StatelessWidget {
  final TransporterModel transporter;
  final TransporterExhibition exhibition;
  final List<TransporterTransaction> transactions;
  final List<TransporterDealModel> deals;

  const TransporterTransactionsScreen({
    super.key,
    required this.transporter,
    required this.exhibition,
    required this.transactions,
    required this.deals,
  });

  int get _grandTotal =>
      transactions.fold(0, (sum, t) => sum + t.totalAmount);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        top: false,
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
              titlePadding:
              const EdgeInsets.only(left: 20, bottom: 14),
              title: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    exhibition.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    transporter.name,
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
                  Positioned(
                    right: 16,
                    bottom: 10,
                    child: Icon(Icons.local_shipping_rounded,
                        size: 64,
                        color: Colors.white.withOpacity(0.10)),
                  ),
                ],
              ),
            ),
          ),

          // ── EXHIBITION INFO ────────────────────────────────────────
          SliverToBoxAdapter(
            child: _ExhibitionInfoCard(
              exhibition: exhibition,
              transporter: transporter,
            ),
          ),

          // ── SUMMARY CARD ──────────────────────────────────────────
          SliverToBoxAdapter(
            child: _SummaryCard(
              totalTxns: transactions.length,
              grandTotal: _grandTotal,
            ),
          ),

          // ── SECTION TITLE ─────────────────────────────────────────
          if (transactions.isNotEmpty)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    Container(
                      width: 3,
                      height: 14,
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
          if (transactions.isEmpty)
            const SliverFillRemaining(
                child: _EmptyTransactions())
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (ctx, i) => _TransactionCard(
                    transaction: transactions[i],
                    index: i,
                  ),
                  childCount: transactions.length,
                ),
              ),
            ),

          SliverToBoxAdapter(

            child: Container(

              margin: const EdgeInsets.fromLTRB(
                16,
                8,
                16,
                24,
              ),

              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(

                color: Colors.white,

                borderRadius:
                BorderRadius.circular(16),

                border: Border.all(
                  color: AppColors.border,
                ),
              ),

              child: Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  const Text(

                    "DEAL HISTORY",

                    style: TextStyle(
                      fontSize: 13,
                      fontWeight:
                      FontWeight.w800,
                      letterSpacing: 1,
                    ),
                  ),

                  const SizedBox(height: 16),

                  SingleChildScrollView(

                    scrollDirection:
                    Axis.horizontal,

                    child: DataTable(

                      columnSpacing: 30,

                      headingRowColor:
                      MaterialStateProperty.all(
                        AppColors.primary
                            .withOpacity(0.08),
                      ),

                      columns: const [

                        DataColumn(
                          label: Text(
                            "Exhibition",
                          ),
                        ),

                        DataColumn(
                          label: Text(
                            "Vehicle",
                          ),
                        ),

                        DataColumn(
                          label: Text(
                            "Deal Amount",
                          ),
                        ),
                        DataColumn(label: Text("Amount Paid")),
                        DataColumn(label: Text("Total Vehicle")),
                      ],

                      rows: deals.map((d) {

                        return DataRow(

                          cells: [

                            DataCell(
                              Text(
                                d.exhibitionName,
                              ),
                            ),

                            DataCell(
                              Text(
                                d.vehicleNo,
                              ),
                            ),

                            DataCell(
                              Text(
                                "₹${d.totalAmount}",
                              ),
                            ),
                            DataCell(Text("₹$_grandTotal")),
                            DataCell(Text("${transactions.length}")),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                ],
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
  final TransporterExhibition exhibition;
  final TransporterModel transporter;

  const _ExhibitionInfoCard(
      {required this.exhibition, required this.transporter});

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
                    Text(
                      exhibition.name,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      exhibition.organiser,
                      style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary),
                    ),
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
                  text:
                  "${exhibition.venue}, ${exhibition.city}",
                ),
              ),
              Expanded(
                child: _DetailItem(
                  icon: Icons.calendar_today_outlined,
                  text:
                  "${exhibition.startDate} → ${exhibition.endDate}",
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Transporter info row
          Row(
            children: [
              Expanded(
                child: _DetailItem(
                  icon: Icons.local_shipping_outlined,
                  text: transporter.name,
                ),
              ),
              Expanded(
                child: _DetailItem(
                  icon: Icons.phone_outlined,
                  text: transporter.phone,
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
                    style: TextStyle(
                        color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 2),
                Text(
                  "$totalTxns",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 1,
            height: 50,
            color: Colors.white.withOpacity(0.2),
            margin: const EdgeInsets.symmetric(horizontal: 16),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Amount Paid",
                    style: TextStyle(
                        color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 2),
                Text(
                  "₹$grandTotal",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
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

// ── Transaction Card ───────────────────────────────────────────────────────

class _TransactionCard extends StatefulWidget {
  final TransporterTransaction transaction;
  final int index;

  const _TransactionCard(
      {required this.transaction, required this.index});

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
            // ── Main Row ─────────────────────────────────────────
            GestureDetector(
              onTap: () =>
                  setState(() => _expanded = !_expanded),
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
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Text(
                            txn.transactionDate,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              _PillTag(
                                label: txn.paymentMode
                                    .toUpperCase(),
                                color: _modeColor,
                              ),
                              // Vehicle number badge
                              if (txn.vehicleNumber != null &&
                                  txn.vehicleNumber!
                                      .isNotEmpty) ...[
                                const SizedBox(width: 6),
                                _PillTag(
                                  label: txn.vehicleNumber!
                                      .toUpperCase(),
                                  color:
                                  const Color(0xFF0891B2),
                                  icon: Icons
                                      .directions_car_rounded,
                                ),
                              ],
                              if (txn.remark.isNotEmpty) ...[
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    txn.remark,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: AppColors
                                          .textSecondary,
                                    ),
                                    overflow:
                                    TextOverflow.ellipsis,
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
                          duration:
                          const Duration(milliseconds: 200),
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

            // ── Expanded: purpose breakdown ───────────────────────
            AnimatedCrossFade(
              firstChild: const SizedBox(width: double.infinity),
              secondChild:
              _PurposesBreakdown(purposes: txn.purposes),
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
  final List<TransporterPurposeDetail> purposes;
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
                  width: 6,
                  height: 6,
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
          // Total row
          const Divider(height: 16, color: AppColors.border),
          Row(
            children: [
              const Expanded(
                child: Text(
                  "Total",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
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

// ── Pill Tag ───────────────────────────────────────────────────────────────

class _PillTag extends StatelessWidget {
  final String label;
  final Color color;
  final IconData? icon;

  const _PillTag({required this.label, required this.color, this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 9, color: color),
            const SizedBox(width: 3),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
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
            style: TextStyle(
                fontSize: 13, color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}