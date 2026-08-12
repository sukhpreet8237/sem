
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/DealAmount/add_deal_amount_sheet.dart';
// import 'package:sem_group_new/features/DealAmount/deal_amount_model.dart';
// import 'package:sem_group_new/features/DealAmount/deal_amount_repository.dart';
// import 'package:sem_group_new/features/auth/model/labour_model.dart';
// import 'package:sem_group_new/theme/app_colors.dart';
//
// class LabourTransactionsScreen extends ConsumerStatefulWidget {
//   final Labour labour;
//   final LabourExhibition exhibition;
//   final List<LabourTransaction> transactions;
//
//   const LabourTransactionsScreen({
//     super.key,
//     required this.labour,
//     required this.exhibition,
//     required this.transactions,
//   });
//
//   @override
//   ConsumerState<LabourTransactionsScreen> createState() =>
//       _LabourTransactionsScreenState();
// }
//
// class _LabourTransactionsScreenState
//     extends ConsumerState<LabourTransactionsScreen> {
//   List<DealAmount> _dealAmounts = [];
//   bool _loadingDeals = true;
//   String? _dealError;
//
//   int get _grandTotal =>
//       widget.transactions.fold(0, (sum, t) => sum + t.totalAmount);
//
//   int get _dealTotal =>
//       _dealAmounts.fold(0, (sum, d) => sum + d.totalAmount);
//
//   @override
//   void initState() {
//     super.initState();
//     _loadDealAmounts();
//   }
//
//   Future<void> _loadDealAmounts() async {
//     setState(() {
//       _loadingDeals = true;
//       _dealError = null;
//     });
//     try {
//       final repo = DealAmountRepository();
//       final data = await repo.getDealAmountsByLabour(widget.labour.id);
//       if (mounted) {
//         setState(() {
//           _dealAmounts = data;
//           _loadingDeals = false;
//         });
//       }
//     } catch (e) {
//       if (mounted) {
//         setState(() {
//           _dealError = e.toString();
//           _loadingDeals = false;
//         });
//       }
//     }
//   }
//
//   void _openAddDealAmount() {
//     AddDealAmountSheet.show(
//       context,
//       exhibitionId: widget.exhibition.id,
//       exhibitionName: widget.exhibition.name,
//       labourId: widget.labour.id,
//       onSuccess: (updatedList) {
//         setState(() => _dealAmounts = updatedList);
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       body: CustomScrollView(
//         slivers: [
//           // ── APP BAR ───────────────────────────────────────────────────────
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
//             actions: [
//               IconButton(
//                 onPressed: _loadingDeals ? null : _loadDealAmounts,
//                 icon: _loadingDeals
//                     ? const SizedBox(
//                   width: 18,
//                   height: 18,
//                   child: CircularProgressIndicator(
//                       strokeWidth: 2, color: Colors.white),
//                 )
//                     : const Icon(Icons.refresh_rounded, color: Colors.white),
//                 tooltip: 'Refresh',
//               ),
//               IconButton(
//                 onPressed: _openAddDealAmount,
//                 icon: const Icon(Icons.add_circle_outline_rounded,
//                     color: Colors.white),
//                 tooltip: 'Add Deal Amount',
//               ),
//             ],
//             flexibleSpace: FlexibleSpaceBar(
//               titlePadding: const EdgeInsets.only(left: 20, bottom: 14),
//               title: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     widget.exhibition.name,
//                     style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 17,
//                         fontWeight: FontWeight.w800),
//                   ),
//                   Text(
//                     widget.labour.name,
//                     style: TextStyle(
//                         color: Colors.white.withOpacity(0.75), fontSize: 11),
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
//                   Positioned(
//                     right: 16,
//                     bottom: 10,
//                     child: Icon(Icons.receipt_long_rounded,
//                         size: 64, color: Colors.white.withOpacity(0.10)),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           // ── EXHIBITION INFO CARD ──────────────────────────────────────────
//           SliverToBoxAdapter(
//             child: _ExhibitionInfoCard(exhibition: widget.exhibition),
//           ),
//
//           // ── FINANCIAL SUMMARY CARD ────────────────────────────────────────
//           SliverToBoxAdapter(
//             child: _FinancialSummaryCard(
//               totalTxns: widget.transactions.length,
//               grandTotal: _grandTotal,
//               dealTotal: _dealTotal,
//               dealCount: _dealAmounts.length,
//             ),
//           ),
//
//           // ── OVERALL STATS ROW (Total / Paid / Pending from API) ───────────
//           SliverToBoxAdapter(
//             child: _OverallStatsRow(labour: widget.labour),
//           ),
//
//           // ── DEAL AMOUNTS SECTION ──────────────────────────────────────────
//           SliverPadding(
//             padding: const EdgeInsets.fromLTRB(16, 22, 16, 6),
//             sliver: SliverToBoxAdapter(
//               child: _SectionHeader(
//                 title: "DEAL AMOUNTS",
//                 trailing: TextButton.icon(
//                   onPressed: _openAddDealAmount,
//                   icon: const Icon(Icons.add_rounded, size: 14),
//                   label: const Text("Add"),
//                   style: TextButton.styleFrom(
//                     foregroundColor: AppColors.primary,
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 10, vertical: 4),
//                     textStyle: const TextStyle(
//                         fontSize: 12, fontWeight: FontWeight.w700),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//
//           SliverPadding(
//             padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
//             sliver: SliverToBoxAdapter(
//               child: _loadingDeals
//                   ? const _DealLoadingCard()
//                   : _dealError != null
//                   ? _DealErrorCard(
//                 message: _dealError!,
//                 onRetry: _loadDealAmounts,
//               )
//                   : _dealAmounts.isEmpty
//                   ? _DealEmptyCard(onAdd: _openAddDealAmount)
//                   : _DealAmountsList(dealAmounts: _dealAmounts),
//             ),
//           ),
//
//           // ── TRANSACTION HISTORY SECTION ───────────────────────────────────
//           SliverPadding(
//             padding: const EdgeInsets.fromLTRB(16, 24, 16, 6),
//             sliver: SliverToBoxAdapter(
//               child: _SectionHeader(
//                 title: "TRANSACTION HISTORY",
//                 trailing: widget.transactions.isNotEmpty
//                     ? _PillBadge(
//                     label: '${widget.transactions.length}',
//                     color: AppColors.primary)
//                     : null,
//               ),
//             ),
//           ),
//
//           if (widget.transactions.isEmpty)
//             const SliverToBoxAdapter(child: _EmptyTransactions())
//           else
//             SliverPadding(
//               padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
//               sliver: SliverList(
//                 delegate: SliverChildBuilderDelegate(
//                       (ctx, i) => _TransactionCard(
//                     transaction: widget.transactions[i],
//                     index: i,
//                     labourName: widget.labour.name,
//                   ),
//                   childCount: widget.transactions.length,
//                 ),
//               ),
//             ),
//         ],
//       ),
//
//       floatingActionButton: _dealAmounts.isEmpty && !_loadingDeals
//           ? FloatingActionButton.extended(
//         onPressed: _openAddDealAmount,
//         backgroundColor: AppColors.primary,
//         foregroundColor: Colors.white,
//         icon: const Icon(Icons.currency_rupee_rounded),
//         label: const Text("Add Deal Amount",
//             style: TextStyle(fontWeight: FontWeight.w700)),
//       )
//           : null,
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  OVERALL STATS ROW  — Total / Paid / Pending chips
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _OverallStatsRow extends StatelessWidget {
//   final Labour labour;
//
//   const _OverallStatsRow({required this.labour});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
//       child: Row(
//         children: [
//           _StatChip(
//             label: 'Total',
//             value: '₹${labour.overallTotal}',
//             color: AppColors.primary,
//             icon: Icons.account_balance_wallet_outlined,
//           ),
//           const SizedBox(width: 8),
//           _StatChip(
//             label: 'Paid',
//             value: '₹${labour.overallPaid}',
//             color: const Color(0xFF059669),
//             icon: Icons.check_circle_outline_rounded,
//           ),
//           const SizedBox(width: 8),
//           _StatChip(
//             label: 'Pending',
//             value: '₹${labour.overallPending}',
//             color: const Color(0xFFDC2626),
//             icon: Icons.pending_outlined,
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _StatChip extends StatelessWidget {
//   final String label;
//   final String value;
//   final Color color;
//   final IconData icon;
//
//   const _StatChip({
//     required this.label,
//     required this.value,
//     required this.color,
//     required this.icon,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//         decoration: BoxDecoration(
//           color: color.withOpacity(0.07),
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: color.withOpacity(0.18)),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Icon(icon, size: 12, color: color),
//                 const SizedBox(width: 4),
//                 Text(label,
//                     style: TextStyle(
//                         fontSize: 10,
//                         fontWeight: FontWeight.w600,
//                         color: color)),
//               ],
//             ),
//             const SizedBox(height: 4),
//             Text(value,
//                 style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w800,
//                     color: color)),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  FINANCIAL SUMMARY CARD
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _FinancialSummaryCard extends StatelessWidget {
//   final int totalTxns;
//   final int grandTotal;
//   final int dealTotal;
//   final int dealCount;
//
//   const _FinancialSummaryCard({
//     required this.totalTxns,
//     required this.grandTotal,
//     required this.dealTotal,
//     required this.dealCount,
//   });
//
//   int get _balance => dealTotal - grandTotal;
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.fromLTRB(16, 16, 16, 4),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           colors: [Color(0xFF0D9488), Color(0xFF0F766E)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(18),
//         boxShadow: [
//           BoxShadow(
//             color: AppColors.primary.withOpacity(0.25),
//             blurRadius: 14,
//             offset: const Offset(0, 5),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
//             child: Row(
//               children: [
//                 _SummaryItem(
//                     label: "Transactions",
//                     value: "$totalTxns",
//                     icon: Icons.receipt_long_rounded),
//                 _VerticalDivider(),
//                 _SummaryItem(
//                     label: "Total Amount",
//                     value: "₹$grandTotal",
//                     icon: Icons.payments_rounded),
//                 _VerticalDivider(),
//                 _SummaryItem(
//                     label: "Deal Budget",
//                     value: dealCount > 0 ? "₹$dealTotal" : "—",
//                     icon: Icons.account_balance_wallet_rounded),
//               ],
//             ),
//           ),
//           if (dealCount > 0)
//             Container(
//               width: double.infinity,
//               padding:
//               const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.12),
//                 borderRadius:
//                 const BorderRadius.vertical(bottom: Radius.circular(18)),
//               ),
//               child: Row(
//                 children: [
//                   Icon(
//                     _balance >= 0
//                         ? Icons.trending_up_rounded
//                         : Icons.trending_down_rounded,
//                     color: _balance >= 0
//                         ? const Color(0xFF6EE7B7)
//                         : const Color(0xFFFCA5A5),
//                     size: 18,
//                   ),
//                   const SizedBox(width: 8),
//                   Text(
//                     _balance >= 0
//                         ? "₹${_balance.abs()} remaining in budget"
//                         : "₹${_balance.abs()} over budget",
//                     style: TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.w600,
//                         color: _balance >= 0
//                             ? const Color(0xFF6EE7B7)
//                             : const Color(0xFFFCA5A5)),
//                   ),
//                 ],
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }
//
// class _SummaryItem extends StatelessWidget {
//   final String label;
//   final String value;
//   final IconData icon;
//
//   const _SummaryItem(
//       {required this.label, required this.value, required this.icon});
//
//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Column(
//         children: [
//           Icon(icon, color: Colors.white70, size: 16),
//           const SizedBox(height: 4),
//           Text(value,
//               style: const TextStyle(
//                   color: Colors.white,
//                   fontSize: 16,
//                   fontWeight: FontWeight.w800)),
//           Text(label,
//               style: const TextStyle(color: Colors.white70, fontSize: 10)),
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
//       height: 44,
//       color: Colors.white.withOpacity(0.2),
//       margin: const EdgeInsets.symmetric(horizontal: 4),
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  DEAL AMOUNTS LIST
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _DealAmountsList extends StatelessWidget {
//   final List<DealAmount> dealAmounts;
//
//   const _DealAmountsList({required this.dealAmounts});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: AppColors.border)),
//       child: Column(
//         children: [
//           for (int i = 0; i < dealAmounts.length; i++) ...[
//             if (i > 0)
//               const Divider(
//                   height: 1,
//                   indent: 16,
//                   endIndent: 16,
//                   color: AppColors.border),
//             _DealAmountRow(item: dealAmounts[i], index: i),
//           ],
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//             decoration: BoxDecoration(
//               color: AppColors.primary.withOpacity(0.04),
//               borderRadius:
//               const BorderRadius.vertical(bottom: Radius.circular(16)),
//             ),
//             child: Row(
//               children: [
//                 const Icon(Icons.calculate_rounded,
//                     size: 14, color: AppColors.primary),
//                 const SizedBox(width: 8),
//                 const Text("Total Deal Budget",
//                     style: TextStyle(
//                         fontSize: 13,
//                         fontWeight: FontWeight.w700,
//                         color: AppColors.primary)),
//                 const Spacer(),
//                 Text(
//                   "₹${dealAmounts.fold<int>(0, (s, d) => s + d.totalAmount)}",
//                   style: const TextStyle(
//                       fontSize: 15,
//                       fontWeight: FontWeight.w800,
//                       color: AppColors.primary),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _DealAmountRow extends StatelessWidget {
//   final DealAmount item;
//   final int index;
//
//   const _DealAmountRow({required this.item, required this.index});
//
//   static const _rowColors = [
//     Color(0xFF0D9488),
//     Color(0xFF0891B2),
//     Color(0xFF7C3AED),
//     Color(0xFFDB2777),
//     Color(0xFFD97706),
//     Color(0xFF059669),
//   ];
//
//   Color get _color => _rowColors[index % _rowColors.length];
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         ...item.purposes.map((purpose) {
//           final emoji = kPurposeIcons[purpose.purpose] ?? '💼';
//           final label =
//               kPurposeLabels[purpose.purpose] ?? purpose.purpose;
//           return Padding(
//             padding:
//             const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//             child: Row(
//               children: [
//                 Container(
//                   width: 36,
//                   height: 36,
//                   decoration: BoxDecoration(
//                       color: _color.withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(10)),
//                   child: Center(
//                       child: Text(emoji,
//                           style: const TextStyle(fontSize: 16))),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                     child: Text(label,
//                         style: const TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w600,
//                             color: AppColors.textPrimary))),
//                 Text("₹${purpose.amount}",
//                     style: TextStyle(
//                         fontSize: 15,
//                         fontWeight: FontWeight.w800,
//                         color: _color)),
//               ],
//             ),
//           );
//         }),
//         Padding(
//           padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.end,
//             children: [
//               Text('Total: ₹${item.totalAmount}',
//                   style: TextStyle(
//                       color: _color,
//                       fontWeight: FontWeight.w800,
//                       fontSize: 13)),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// // ── Deal state cards ──────────────────────────────────────────────────────────
//
// class _DealLoadingCard extends StatelessWidget {
//   const _DealLoadingCard();
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: AppColors.border)),
//       child: const Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           SizedBox(
//               width: 18,
//               height: 18,
//               child: CircularProgressIndicator(strokeWidth: 2)),
//           SizedBox(width: 12),
//           Text('Loading deal amounts…',
//               style:
//               TextStyle(fontSize: 13, color: AppColors.textSecondary)),
//         ],
//       ),
//     );
//   }
// }
//
// class _DealErrorCard extends StatelessWidget {
//   final String message;
//   final VoidCallback onRetry;
//
//   const _DealErrorCard({required this.message, required this.onRetry});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//           color: AppColors.error.withOpacity(0.06),
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(color: AppColors.error.withOpacity(0.25))),
//       child: Row(
//         children: [
//           const Icon(Icons.error_outline_rounded,
//               color: AppColors.error, size: 20),
//           const SizedBox(width: 10),
//           Expanded(
//               child: Text(message,
//                   style: const TextStyle(
//                       fontSize: 13, color: AppColors.error))),
//           TextButton(
//             onPressed: onRetry,
//             style: TextButton.styleFrom(
//                 foregroundColor: AppColors.error,
//                 padding: const EdgeInsets.symmetric(horizontal: 8),
//                 minimumSize: Size.zero,
//                 tapTargetSize: MaterialTapTargetSize.shrinkWrap),
//             child: const Text('Retry',
//                 style:
//                 TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _DealEmptyCard extends StatelessWidget {
//   final VoidCallback onAdd;
//
//   const _DealEmptyCard({required this.onAdd});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: AppColors.border)),
//       child: Row(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(10),
//             decoration: BoxDecoration(
//                 color: AppColors.primary.withOpacity(0.08),
//                 shape: BoxShape.circle),
//             child: const Icon(Icons.account_balance_wallet_outlined,
//                 color: AppColors.primary, size: 22),
//           ),
//           const SizedBox(width: 14),
//           const Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text('No deal amounts yet',
//                     style: TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w700,
//                         color: AppColors.textPrimary)),
//                 SizedBox(height: 2),
//                 Text('Tap Add to set a budget for this labour',
//                     style: TextStyle(
//                         fontSize: 12, color: AppColors.textSecondary)),
//               ],
//             ),
//           ),
//           IconButton(
//             onPressed: onAdd,
//             icon: const Icon(Icons.add_circle_rounded,
//                 color: AppColors.primary, size: 28),
//             padding: EdgeInsets.zero,
//             constraints: const BoxConstraints(),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  TRANSACTION CARD  — full detail with labour name, pending, purposes
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _TransactionCard extends StatefulWidget {
//   final LabourTransaction transaction;
//   final int index;
//   final String labourName;
//
//   const _TransactionCard({
//     required this.transaction,
//     required this.index,
//     required this.labourName,
//   });
//
//   @override
//   State<_TransactionCard> createState() => _TransactionCardState();
// }
//
// class _TransactionCardState extends State<_TransactionCard> {
//   bool _expanded = false;
//
//   static const _modeColors = {
//     'cash': Color(0xFF059669),
//     'online': Color(0xFF0891B2),
//     'upi': Color(0xFF7C3AED),
//     'cheque': Color(0xFFD97706),
//   };
//
//   static const _modeIcons = {
//     'cash': Icons.payments_rounded,
//     'online': Icons.phone_android_rounded,
//     'upi': Icons.qr_code_rounded,
//     'cheque': Icons.article_rounded,
//   };
//
//   Color get _modeColor =>
//       _modeColors[widget.transaction.paymentMode.toLowerCase()] ??
//           AppColors.primary;
//
//   IconData get _modeIcon =>
//       _modeIcons[widget.transaction.paymentMode.toLowerCase()] ??
//           Icons.payment;
//
//   @override
//   Widget build(BuildContext context) {
//     final txn = widget.transaction;
//     final hasPending = txn.pendingAmount > 0;
//
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       decoration: BoxDecoration(
//         color: AppColors.surface,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: AppColors.border),
//         boxShadow: [
//           BoxShadow(
//               color: Colors.black.withOpacity(0.03),
//               blurRadius: 8,
//               offset: const Offset(0, 2)),
//         ],
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(16),
//         child: Column(
//           children: [
//             // ── Header row (always visible) ───────────────────────────────
//             GestureDetector(
//               onTap: () => setState(() => _expanded = !_expanded),
//               behavior: HitTestBehavior.opaque,
//               child: Padding(
//                 padding: const EdgeInsets.all(14),
//                 child: Row(
//                   children: [
//                     // Payment mode icon
//                     Container(
//                       padding: const EdgeInsets.all(10),
//                       decoration: BoxDecoration(
//                           color: _modeColor.withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(12)),
//                       child: Icon(_modeIcon, color: _modeColor, size: 22),
//                     ),
//                     const SizedBox(width: 12),
//                     // Date + tags
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(txn.transactionDate,
//                               style: const TextStyle(
//                                   fontSize: 13,
//                                   fontWeight: FontWeight.w600,
//                                   color: AppColors.textPrimary)),
//                           const SizedBox(height: 5),
//                           Wrap(
//                             spacing: 6,
//                             runSpacing: 4,
//                             children: [
//                               _PillTag(
//                                   label: txn.paymentMode.toUpperCase(),
//                                   color: _modeColor),
//                               _PillTag(
//                                   label: txn.category.toUpperCase(),
//                                   color: const Color(0xFF6366F1)),
//                               if (hasPending)
//                                 _PillTag(
//                                     label: 'PENDING ₹${txn.pendingAmount}',
//                                     color: const Color(0xFFDC2626)),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     // Amount + chevron
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.end,
//                       children: [
//                         Text("₹${txn.totalAmount}",
//                             style: const TextStyle(
//                                 fontSize: 17,
//                                 fontWeight: FontWeight.w800,
//                                 color: AppColors.primary)),
//                         const SizedBox(height: 2),
//                         AnimatedRotation(
//                           turns: _expanded ? 0.5 : 0,
//                           duration: const Duration(milliseconds: 200),
//                           child: const Icon(
//                               Icons.keyboard_arrow_down_rounded,
//                               size: 18,
//                               color: AppColors.textSecondary),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//
//             // ── Expandable detail panel ───────────────────────────────────
//             AnimatedCrossFade(
//               firstChild: const SizedBox(width: double.infinity),
//               secondChild: _TransactionDetail(
//                   txn: txn, labourName: widget.labourName),
//               crossFadeState: _expanded
//                   ? CrossFadeState.showSecond
//                   : CrossFadeState.showFirst,
//               duration: const Duration(milliseconds: 250),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // ── Expanded detail section ───────────────────────────────────────────────────
//
// class _TransactionDetail extends StatelessWidget {
//   final LabourTransaction txn;
//   final String labourName;
//
//   const _TransactionDetail(
//       {required this.txn, required this.labourName});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       decoration: const BoxDecoration(
//           border: Border(top: BorderSide(color: AppColors.border))),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Info rows
//           Container(
//             padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
//             color: Colors.grey.shade50,
//             child: Column(
//               children: [
//                 _InfoRow(
//                     icon: Icons.person_outline_rounded,
//                     label: 'Labour',
//                     value: labourName),
//                 const SizedBox(height: 6),
//                 _InfoRow(
//                     icon: Icons.store_outlined,
//                     label: 'Exhibition',
//                     value: txn.exhibitionName),
//                 if (txn.remark.isNotEmpty) ...[
//                   const SizedBox(height: 6),
//                   _InfoRow(
//                       icon: Icons.notes_rounded,
//                       label: 'Remark',
//                       value: txn.remark),
//                 ],
//                 const SizedBox(height: 6),
//                 _InfoRow(
//                   icon: Icons.pending_actions_outlined,
//                   label: 'Pending',
//                   value: '₹${txn.pendingAmount}',
//                   valueColor: txn.pendingAmount > 0
//                       ? const Color(0xFFDC2626)
//                       : const Color(0xFF059669),
//                 ),
//               ],
//             ),
//           ),
//
//           // Purpose breakdown
//           if (txn.purposes.isNotEmpty) ...[
//             const Divider(height: 1, color: AppColors.border),
//             const Padding(
//               padding: EdgeInsets.fromLTRB(14, 12, 14, 8),
//               child: Text(
//                 "PURPOSE BREAKDOWN",
//                 style: TextStyle(
//                     fontSize: 10,
//                     fontWeight: FontWeight.w700,
//                     color: AppColors.textSecondary,
//                     letterSpacing: 1.1),
//               ),
//             ),
//             ...txn.purposes.map((p) => _PurposeRow(detail: p)),
//           ],
//
//           // Total row
//           const Divider(height: 1, color: AppColors.border),
//           Padding(
//             padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
//             child: Row(
//               children: [
//                 const Icon(Icons.calculate_outlined,
//                     size: 14, color: AppColors.primary),
//                 const SizedBox(width: 6),
//                 const Text('Total Amount',
//                     style: TextStyle(
//                         fontSize: 13,
//                         fontWeight: FontWeight.w700,
//                         color: AppColors.primary)),
//                 const Spacer(),
//                 Text('₹${txn.totalAmount}',
//                     style: const TextStyle(
//                         fontSize: 15,
//                         fontWeight: FontWeight.w800,
//                         color: AppColors.primary)),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _InfoRow extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final String value;
//   final Color? valueColor;
//
//   const _InfoRow({
//     required this.icon,
//     required this.label,
//     required this.value,
//     this.valueColor,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Icon(icon, size: 14, color: AppColors.textSecondary),
//         const SizedBox(width: 8),
//         SizedBox(
//           width: 74,
//           child: Text(label,
//               style: const TextStyle(
//                   fontSize: 12, color: AppColors.textSecondary)),
//         ),
//         Expanded(
//           child: Text(value,
//               style: TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w600,
//                   color: valueColor ?? AppColors.textPrimary)),
//         ),
//       ],
//     );
//   }
// }
//
// class _PurposeRow extends StatelessWidget {
//   final PurposeDetail detail;
//
//   const _PurposeRow({required this.detail});
//
//   String _capitalize(String s) =>
//       s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
//       child: Row(
//         children: [
//           Container(
//               width: 6,
//               height: 6,
//               decoration: const BoxDecoration(
//                   color: AppColors.primary, shape: BoxShape.circle)),
//           const SizedBox(width: 10),
//           Expanded(
//               child: Text(_capitalize(detail.purpose),
//                   style: const TextStyle(
//                       fontSize: 13,
//                       fontWeight: FontWeight.w500,
//                       color: AppColors.textPrimary))),
//           Text('₹${detail.amount}',
//               style: const TextStyle(
//                   fontSize: 13,
//                   fontWeight: FontWeight.w700,
//                   color: AppColors.primary)),
//         ],
//       ),
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  SHARED SMALL WIDGETS
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _SectionHeader extends StatelessWidget {
//   final String title;
//   final Widget? trailing;
//
//   const _SectionHeader({required this.title, this.trailing});
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Container(
//           width: 3,
//           height: 14,
//           decoration: BoxDecoration(
//               color: AppColors.primary,
//               borderRadius: BorderRadius.circular(4)),
//         ),
//         const SizedBox(width: 8),
//         Text(title,
//             style: const TextStyle(
//                 fontSize: 11,
//                 fontWeight: FontWeight.w700,
//                 color: AppColors.textSecondary,
//                 letterSpacing: 1.2)),
//         if (trailing != null) ...[const Spacer(), trailing!],
//       ],
//     );
//   }
// }
//
// class _PillTag extends StatelessWidget {
//   final String label;
//   final Color color;
//
//   const _PillTag({required this.label, required this.color});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
//       decoration: BoxDecoration(
//           color: color.withOpacity(0.1),
//           borderRadius: BorderRadius.circular(5)),
//       child: Text(label,
//           style: TextStyle(
//               fontSize: 9, fontWeight: FontWeight.w700, color: color)),
//     );
//   }
// }
//
// class _PillBadge extends StatelessWidget {
//   final String label;
//   final Color color;
//
//   const _PillBadge({required this.label, required this.color});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
//       decoration: BoxDecoration(
//           color: color.withOpacity(0.1),
//           borderRadius: BorderRadius.circular(20)),
//       child: Text(label,
//           style: TextStyle(
//               fontSize: 11, fontWeight: FontWeight.w700, color: color)),
//     );
//   }
// }
//
// class _ExhibitionInfoCard extends StatelessWidget {
//   final LabourExhibition exhibition;
//
//   const _ExhibitionInfoCard({required this.exhibition});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.fromLTRB(16, 16, 16, 4),
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//           color: AppColors.surface,
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(color: AppColors.border)),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                     color: AppColors.primary.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(10)),
//                 child: const Icon(Icons.store_rounded,
//                     color: AppColors.primary, size: 18),
//               ),
//               const SizedBox(width: 10),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(exhibition.name,
//                         style: const TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w700,
//                             color: AppColors.textPrimary)),
//                     Text(exhibition.organiser,
//                         style: const TextStyle(
//                             fontSize: 12,
//                             color: AppColors.textSecondary)),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 10),
//           const Divider(height: 1, color: AppColors.border),
//           const SizedBox(height: 10),
//           Row(
//             children: [
//               Expanded(
//                   child: _DetailRow(
//                       icon: Icons.location_on_outlined,
//                       text: "${exhibition.venue}, ${exhibition.city}")),
//               Expanded(
//                   child: _DetailRow(
//                       icon: Icons.calendar_today_outlined,
//                       text:
//                       "${exhibition.startDate} → ${exhibition.endDate}")),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _DetailRow extends StatelessWidget {
//   final IconData icon;
//   final String text;
//
//   const _DetailRow({required this.icon, required this.text});
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Icon(icon, size: 12, color: AppColors.textSecondary),
//         const SizedBox(width: 4),
//         Expanded(
//             child: Text(text,
//                 style: const TextStyle(
//                     fontSize: 11, color: AppColors.textSecondary))),
//       ],
//     );
//   }
// }
//
// class _EmptyTransactions extends StatelessWidget {
//   const _EmptyTransactions();
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 32),
//       child: Center(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                   color: AppColors.primary.withOpacity(0.07),
//                   shape: BoxShape.circle),
//               child: const Icon(Icons.receipt_long_outlined,
//                   size: 44, color: AppColors.primary),
//             ),
//             const SizedBox(height: 14),
//             const Text("No transactions yet",
//                 style: TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w700,
//                     color: AppColors.textPrimary)),
//             const SizedBox(height: 4),
//             const Text("No payments recorded for this exhibition",
//                 style: TextStyle(
//                     fontSize: 12, color: AppColors.textSecondary)),
//           ],
//         ),
//       ),
//     );
//   }
// }






// ─── lib/features/auth/view/labour_transaction_screen.dart ───

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sem_group_new/core/constants/date_helper.dart';
import 'package:sem_group_new/features/DealAmount/add_deal_amount_sheet.dart';
import 'package:sem_group_new/features/DealAmount/deal_amount_model.dart';
import 'package:sem_group_new/features/DealAmount/deal_amount_provider.dart';
import 'package:sem_group_new/features/DealAmount/deal_amount_repository.dart';
import 'package:sem_group_new/features/DealAmount/transactionPurposeTotal/purpose_total_model.dart';
import 'package:sem_group_new/features/DealAmount/transactionPurposeTotal/purpose_total_provider.dart';
import 'package:sem_group_new/features/LabourTypeDayAndTender/add_work_payment_sheet.dart';
import 'package:sem_group_new/features/LabourTypeDayAndTender/labor_work_payment_list_screen.dart';
import 'package:sem_group_new/features/LabourTypeDayAndTender/work_payment_model.dart';
import 'package:sem_group_new/features/LabourTypeDayAndTender/work_payment_provider.dart';
import 'package:sem_group_new/features/LabourTypeDayAndTender/work_payment_repository.dart';
import 'package:sem_group_new/features/auth/RoleBasedPermission/SessionManager.dart';
import 'package:sem_group_new/features/auth/model/labour_exhibition_model.dart';
import 'package:sem_group_new/features/auth/model/labour_model.dart';
import 'package:sem_group_new/features/auth/model/labour_stall_model.dart';
import 'package:sem_group_new/features/auth/view/labour_stall_list_screen.dart';
import 'package:sem_group_new/features/auth/viewmodel/labour_viewmodel.dart';
import 'package:sem_group_new/theme/app_colors.dart';


    typedef TotalsKey = ({
    String exhibitionId,
    String labourId,
    });


class LabourTransactionsScreen extends ConsumerStatefulWidget {
  final Labour labour;
 // final LabourExhibition exhibition;
  final LabourExhibitionModel exhibition;
  final List<LabourTransaction> transactions;

  const LabourTransactionsScreen({
    super.key,
    required this.labour,
    required this.exhibition,
    required this.transactions,
  });

  @override
  ConsumerState<LabourTransactionsScreen> createState() =>
      _LabourTransactionsScreenState();
}

class _LabourTransactionsScreenState extends ConsumerState<LabourTransactionsScreen> {


  ({String exhibitionId,String userId,})




  get _workPaymentKey => (

  exhibitionId:widget.exhibition.id,

  userId:SessionManager.userId,
  );

  List<DealAmount> _dealAmounts = [];
  bool _loadingDeals = true;
  String? _dealError;

  List<LabourTransaction> get _liveTransactions {
    final labourList = ref.watch(labourListProvider).maybeWhen(
          data: (list) => list,
          orElse: () => <Labour>[],
        );
    final liveLabour = labourList.firstWhere(
      (l) => l.id == widget.labour.id,
      orElse: () => widget.labour,
    );
    return liveLabour.transactions.where((t) {
      return t.exhibitionName.trim().toLowerCase() ==
          widget.exhibition.exhibition.name.trim().toLowerCase();
    }).toList();
  }

  int get _grandTotal =>
      _liveTransactions.fold(0, (sum, t) => sum + t.totalAmount);

  int get _dealTotal => _dealAmounts.fold(0, (sum, d) => sum + d.totalAmount);

  ({String exhibitionId, bool isSupervisor, String personId}) get _totalsKey => (
 // exhibitionId: widget.exhibition.id,
  exhibitionId: widget.exhibition.exhibition.id,
  personId: widget.labour.id,
  isSupervisor: false,
  );

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      _loadDealAmounts();
    });
  }

  // Future<void> _loadDealAmounts() async {
  //   setState(() {
  //     _loadingDeals = true;
  //     _dealError = null;
  //   });
  //   try {
  //     final repo = DealAmountRepository();
  //     final data = await repo.getDealAmountsByPerson( personId:widget.labour.id, isSupervisor: false);
  //     final filtered = data.where((deal) {
  //       return deal.exhibitionId == widget.exhibition.id;
  //     }).toList();
  //
  //     setState(() {
  //       _dealAmounts = filtered;
  //       _loadingDeals = false;
  //     });
  //
  //     if (mounted) {
  //       setState(() {
  //         _dealAmounts = data;
  //         _loadingDeals = false;
  //       });
  //     }
  //   } catch (e) {
  //     if (mounted) {
  //       setState(() {
  //         _dealError = e.toString();
  //         _loadingDeals = false;
  //       });
  //     }
  //   }
  // }


  Future<void> _openEditStall(
      LabourStall stall,
      String exhibitionId,
      ) async {
    final stallNoController =
    TextEditingController(text: stall.stallNo);

    final stallNameController =
    TextEditingController(text: stall.stallName);

    final stallSizeController =
    TextEditingController(text: stall.stallSize);

    final rateController =
    TextEditingController(
      text: stall.rate.toStringAsFixed(0),
    );

    final remarksController =
    TextEditingController(text: stall.remarks);

    final wageDaysController =
    TextEditingController(
      text: stall.wageDays.toStringAsFixed(0),
    );

    final pmsController =
    TextEditingController(
      text: stall.pms.toStringAsFixed(0),
    );

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        bool isLoading = false;

        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom:
                MediaQuery.of(context).viewInsets.bottom +
                    MediaQuery.of(context).padding.bottom +
                    20,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Edit Stall",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextFormField(
                      controller: stallNoController,
                      decoration: const InputDecoration(
                        labelText: "Stall No",
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 12),

                    TextFormField(
                      controller: stallNameController,
                      decoration: const InputDecoration(
                        labelText: "Stall Name",
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 12),

                    TextFormField(
                      controller: stallSizeController,
                      decoration: const InputDecoration(
                        labelText: "Stall Size",
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // WAGES
                    if (stall.stallType == "WAGES")
                      TextFormField(
                        controller: wageDaysController,
                        keyboardType:
                        TextInputType.number,
                        decoration:
                        const InputDecoration(
                          labelText: "Wage Days",
                          border:
                          OutlineInputBorder(),
                        ),
                      ),

                    if (stall.stallType == "WAGES")
                      const SizedBox(height: 12),

                    // TENDER
                    if (stall.stallType == "TENDER")
                      TextFormField(
                        controller: pmsController,
                        keyboardType:
                        TextInputType.number,
                        decoration:
                        const InputDecoration(
                          labelText: "PMS",
                          border:
                          OutlineInputBorder(),
                        ),
                      ),

                    if (stall.stallType == "TENDER")
                      const SizedBox(height: 12),

                    TextFormField(
                      controller: rateController,
                      keyboardType:
                      TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "Rate",
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 12),

                    TextFormField(
                      controller: remarksController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: "Remarks",
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: isLoading
                            ? null
                            : () async {
                          try {
                            setModalState(() {
                              isLoading = true;
                            });

                            await ref
                                .read(
                              labourStallProvider
                                  .notifier,
                            )
                                .updateStall(
                              labourId:
                              widget.labour.id,

                              exhibitionId:
                              exhibitionId,

                              stallId:
                              stall.id,

                              stallType:
                              stall.stallType,

                              stallNo:
                              stallNoController
                                  .text
                                  .trim(),

                              stallName:
                              stallNameController
                                  .text
                                  .trim(),

                              stallSize:
                              stallSizeController
                                  .text
                                  .trim(),

                              remarks:
                              remarksController
                                  .text
                                  .trim(),

                              wageDays:
                              stall.stallType ==
                                  "WAGES"
                                  ? double.tryParse(
                                wageDaysController
                                    .text
                                    .trim(),
                              )
                                  : null,

                              pms:
                              stall.stallType ==
                                  "TENDER"
                                  ? double.tryParse(
                                pmsController
                                    .text
                                    .trim(),
                              )
                                  : null,

                              rate:
                              double.tryParse(
                                rateController.text
                                    .trim(),
                              ),
                            );

                            if (!mounted) return;

                            Navigator.pop(
                              sheetContext,
                            );

                            ScaffoldMessenger.of(
                              this.context,
                            ).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Stall updated successfully",
                                ),
                              ),
                            );
                          } catch (e) {
                            setModalState(() {
                              isLoading = false;
                            });

                            if (!mounted) return;

                            ScaffoldMessenger.of(
                              this.context,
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
                          }
                        },
                        child: isLoading
                            ? const SizedBox(
                          height: 20,
                          width: 20,
                          child:
                          CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                            : const Text(
                          "Update Stall",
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

    // stallNoController.dispose();
    // stallNameController.dispose();
    // stallSizeController.dispose();
    // rateController.dispose();
    // remarksController.dispose();
    // wageDaysController.dispose();
    // pmsController.dispose();
  }

  Future<void> _deleteStall(
      LabourStall stall,
      String exhibitionId,
      ) async {
    try {
      debugPrint("========== DELETE STALL ==========");
      debugPrint("LABOUR ID => ${widget.labour.id}");
      debugPrint("EXHIBITION ID => $exhibitionId");
      debugPrint("STALL ID => ${stall.id}");
      debugPrint("==================================");

      await ref
          .read(labourStallProvider.notifier)
          .deleteStall(
        labourId: widget.labour.id,
        exhibitionId: exhibitionId,
        stallId: stall.id,
      );

      if (!mounted) return;

      // Get fresh exhibitions/stalls from backend.
      await ref
          .read(labourExhibitionProvider.notifier)
          .load(widget.labour.id);

      if (!mounted) return;

      debugPrint("STALL DELETE + REFRESH SUCCESS");
    } catch (e) {
      debugPrint(
        "STALL DELETE ERROR => $e",
      );

      rethrow;
    }
  }

  Future<void> _loadDealAmounts() async {
    if (!mounted) return;

    setState(() {
      _loadingDeals = true;
      _dealError = null;
    });

    try {
      debugPrint(
        "========== LOAD DEAL AMOUNTS ==========",
      );

      final exhibitionId =
          widget.exhibition.exhibition.id;

      final personId = widget.labour.id;

      debugPrint(
        "CURRENT EXHIBITION ID => $exhibitionId",
      );

      debugPrint(
        "PERSON ID => $personId",
      );

      // Call GET API through notifier
      await ref
          .read(
        dealAmountProvider(
          exhibitionId,
        ).notifier,
      )
          .loadDealAmounts(
        exhibitionId: exhibitionId,
        personId: personId,
        isSupervisor: false,
      );

      if (!mounted) return;

      // Read updated provider state
      final dealState = ref.read(
        dealAmountProvider(
          exhibitionId,
        ),
      );

      final data = dealState.dealAmounts;

      debugPrint(
        "FETCHED DEAL COUNT => ${data.length}",
      );

      for (final deal in data) {
        debugPrint(
          "DEAL => "
              "ID=${deal.id} | "
              "PURPOSE=${deal.purposes} | "
              "AMOUNT=${deal.totalAmount} | "
              "EXHIBITION=${deal.exhibitionId}",
        );
      }

      if (!mounted) return;

      setState(() {
        _dealAmounts =
        List<DealAmount>.from(data);

        // ✅ IMPORTANT
        _loadingDeals = false;

        _dealError = null;
      });

      debugPrint(
        "FINAL DEAL COUNT => ${_dealAmounts.length}",
      );

      debugPrint(
        "========================================",
      );
    } catch (e, st) {
      debugPrint(
        "LOAD DEAL AMOUNTS ERROR => $e",
      );

      debugPrint("$st");

      if (!mounted) return;

      setState(() {
        _dealAmounts = [];

        // ✅ IMPORTANT
        _loadingDeals = false;

        // ✅ Show error instead of infinite loader
        _dealError = e.toString();
      });
    }
  }  // Future<void> _loadDealAmounts() async {
  //   setState(() {
  //     _loadingDeals = true;
  //     _dealError = null;
  //   });
  //
  //   try {
  //     final repo = DealAmountRepository();
  //
  //     final data = await repo.getDealAmountsByPerson(
  //       personId: widget.labour.id,
  //       isSupervisor: false,
  //     );
  //
  //     final filtered = data.where((deal) {
  //       debugPrint(
  //         "DEAL EXHIBITION => ${deal.exhibitionId} | "
  //             "CURRENT => ${widget.exhibition.exhibition.id}",
  //       );
  //
  //       return deal.exhibitionId ==
  //           widget.exhibition.exhibition.id;
  //     }).toList();
  //
  //
  //     // final filtered = data.where((deal) {
  //     //   return deal.exhibitionId == widget.exhibition.id;
  //     // }).toList();
  //
  //     if (mounted) {
  //       setState(() {
  //         _dealAmounts = filtered;
  //         _loadingDeals = false;
  //       });
  //     }
  //   } catch (e) {
  //     if (mounted) {
  //       setState(() {
  //         _dealError = e.toString();
  //         _loadingDeals = false;
  //       });
  //     }
  //   }
  // }

  // void _openAddDealAmount() {
  //   AddDealAmountSheet.show(
  //     context,
  //     exhibitionId: widget.exhibition.id,
  //     exhibitionName: widget.exhibition.exhibition.name,
  //  //   labourId: widget.labour.id,
  //     onSuccess: (updatedList) {
  //       setState(() => _dealAmounts = updatedList);
  //       // Invalidate totals so comparison refreshes
  //       ref.invalidate(purposeTotalsProvider(_totalsKey));
  //     }, personId: widget.labour.id, isSupervisor: false,
  //   );
  // }


  void _openAddDealAmount() {
    AddDealAmountSheet.show(
      context,

      // ✅ ACTUAL EXHIBITION ID
      exhibitionId: widget.exhibition.exhibition.id,

      exhibitionName:
      widget.exhibition.exhibition.name,

      personId: widget.labour.id,

      isSupervisor: false,

      onSuccess: (updatedList) async {
        debugPrint(
          "========== EXPENSE ADDED ==========",
        );

        debugPrint(
          "ACTUAL EXHIBITION ID => "
              "${widget.exhibition.exhibition.id}",
        );

        // Get fresh expense/deal amounts from API
        await _loadDealAmounts();

        // Refresh transaction purpose totals
        ref.invalidate(
          purposeTotalsProvider(_totalsKey),
        );

        debugPrint(
          "EXPENSE + PURPOSE TOTAL REFRESHED ✅",
        );
      },
    );
  }

  // void _openEditDealAmount(DealAmount deal) {
  //   AddDealAmountSheet.show(
  //     context,
  //     exhibitionId: widget.exhibition.id,
  //     exhibitionName: widget.exhibition.exhibition.name,
  //     personId: widget.labour.id,
  //     isSupervisor: false,
  //     editingDeal: deal,
  //     onSuccess: (updatedList) {
  //       setState(() => _dealAmounts = updatedList);
  //
  //       _loadDealAmounts();
  //
  //       ref.invalidate(purposeTotalsProvider(_totalsKey));
  //     },
  //   );
  // }

  void _openEditDealAmount(DealAmount deal) {
    AddDealAmountSheet.show(
      context,

      exhibitionId:
      widget.exhibition.exhibition.id,

      exhibitionName:
      widget.exhibition.exhibition.name,

      personId: widget.labour.id,

      isSupervisor: false,

      editingDeal: deal,

      onSuccess: (updatedList) async {
        await _loadDealAmounts();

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
        .read(
      dealAmountProvider(
        widget.exhibition.exhibition.id,
      ).notifier,
    )
        .deleteDealAmount(deal.id);

    // final success = await ref
    //     .read(dealAmountProvider(widget.exhibition.id).notifier)
    //     .deleteDealAmount(deal.id);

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



  void _openEditWorkPayment(WorkPayment payment) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return AddWorkPaymentSheet(
          labourId: widget.labour.id,
          exhibitionId: widget.exhibition.id,
          userId: SessionManager.userId,
          editingPayment: payment,
          onSuccess: () {
            ref.invalidate(
              workPaymentProvider(
                (
                exhibitionId: widget.exhibition.id,
                userId: SessionManager.userId,
                ),
              ),
            );
          },
        );
      },
    );
  }


  Future<void> _deleteWorkPayment(
      WorkPayment payment,
      ) async {

    final confirm =
    await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Work Payment"),
        content: const Text(
          "Are you sure you want to delete this work payment?",
        ),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pop(context, false),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),

            child: const Text("Delete"),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    await WorkPaymentRepository().deleteWorkPayment(
      token: SessionManager.token,
      workId: payment.id,
    );

    ref.invalidate(workPaymentProvider((
        exhibitionId: widget.exhibition.id,
        userId: SessionManager.userId,
        ),
      ),
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Work payment deleted successfully",
          ),
        ),
      );
    }

 //   widget.onSuccess?.call();

    Navigator.pop(context);

  }


  // void _openAddWorkPayment() {
  //   showModalBottomSheet(
  //     context: context,
  //     isScrollControlled: true,
  //     builder: (_) {
  //       return AddWorkPaymentSheet(
  //         labourId: widget.labour.id,
  //         exhibitionId: widget.exhibition.exhibition.id,
  //         userId: SessionManager.userId, // ✅ CORRECT
  //         onSuccess: () {
  //           ref.invalidate(
  //             workPaymentProvider(
  //               (
  //               exhibitionId: widget.exhibition.exhibition.id,
  //               userId: SessionManager.userId,
  //               ),
  //             ),
  //           );
  //         },
  //       );
  //     },
  //   );
  // }


  void _openAddWorkPayment() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return AddWorkPaymentSheet(
          labourId: widget.labour.id,

          // actual exhibition id
          exhibitionId: widget.exhibition.exhibition.id,

          userId: SessionManager.userId,

          onSuccess: () async {
            debugPrint("========== WORK PAYMENT ADDED ==========");

            // 1. Refresh work payment API
            ref.invalidate(
              workPaymentProvider(
                (
                exhibitionId:
                widget.exhibition.exhibition.id,
                userId: SessionManager.userId,
                ),
              ),
            );

            // 2. Refresh exhibition data
            await ref
                .read(
              labourExhibitionProvider.notifier,
            )
                .load(widget.labour.id);

            // 3. Refresh main labour list
            await ref
                .read(
              labourListProvider.notifier,
            )
                .loadLabours();

            debugPrint(
              "LABOUR EXHIBITION + LABOUR LIST REFRESHED ✅",
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalsAsync =
    ref.watch(purposeTotalsProvider(_totalsKey));

    final labourExhibitionAsync =
    ref.watch(labourExhibitionProvider);

    // ✅ IMPORTANT: Model type must match provider type
    LabourExhibitionModel? labourExhibition;

    final currentExhibitionId =
        widget.exhibition.exhibition.id;

    labourExhibitionAsync.whenData((exhibitions) {
      debugPrint(
        "========== FRESH LABOUR EXHIBITIONS ==========",
      );

      debugPrint(
        "CURRENT EXHIBITION ID => $currentExhibitionId",
      );

      debugPrint(
        "FRESH EXHIBITION COUNT => ${exhibitions.length}",
      );

      for (final item in exhibitions) {
        debugPrint("--------------------------------");

        debugPrint(
          "RECORD ID => ${item.id}",
        );

        debugPrint(
          "ACTUAL EXHIBITION ID => ${item.exhibition.id}",
        );

        debugPrint(
          "STALL COUNT => ${item.stalls.length}",
        );

        if (item.exhibition.id == currentExhibitionId) {
          labourExhibition = item;

          debugPrint("MATCH FOUND ✅");
          break;
        }
      }

      debugPrint(
        "FINAL FRESH STALL COUNT => "
            "${labourExhibition?.stalls.length}",
      );

      debugPrint(
        "============================================",
      );
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      body: RefreshIndicator(
        onRefresh: () async {
          await _loadDealAmounts();
          ref.invalidate(purposeTotalsProvider(_totalsKey));
          await ref.read(labourListProvider.notifier).loadLabours();
        },
        child: CustomScrollView(
        slivers: [
          // ── APP BAR ──────────────────────────────────────────────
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
                onPressed: _loadingDeals ? null : _loadDealAmounts,
                icon: _loadingDeals
                    ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                      strokeWidth: 2, color: Colors.white),
                )
                    : const Icon(Icons.refresh_rounded,
                    color: Colors.white),
                tooltip: 'Refresh',
              ),
              IconButton(
                onPressed: _openAddDealAmount,
                icon: const Icon(Icons.add_circle_outline_rounded,
                    color: Colors.white),
                tooltip: 'Expense Amount',
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 20, bottom: 14),
              title: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.exhibition.exhibition.name,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w800)),
                  Text(widget.labour.name,
                      style: TextStyle(
                          color: Colors.white.withOpacity(0.75),
                          fontSize: 11)),
                ],
              ),
              background: Stack(fit: StackFit.expand, children: [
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
                        color: Colors.white.withOpacity(0.06)),
                  ),
                ),
                Positioned(
                  right: 16, bottom: 10,
                  child: Icon(Icons.receipt_long_rounded,
                      size: 64, color: Colors.white.withOpacity(0.10)),
                ),
              ]),
            ),
          ),

          // SliverToBoxAdapter(
          //   child: Padding(
          //     padding: const EdgeInsets.symmetric(
          //       horizontal: 16,
          //       vertical: 8,
          //     ),
          //     child: Card(
          //       child: ListTile(
          //         leading: const CircleAvatar(
          //           child: Icon(
          //             Icons.store_mall_directory_outlined,
          //           ),
          //         ),
          //
          //         title: const Text(
          //           "Stalls",
          //           style: TextStyle(
          //             fontWeight: FontWeight.bold,
          //           ),
          //         ),
          //
          //         subtitle: const Text(
          //           "View labour stalls for this exhibition",
          //         ),
          //
          //         trailing: const Icon(
          //           Icons.arrow_forward_ios,
          //           size: 16,
          //         ),
          //
          //         onTap: () {
          //           Navigator.push(
          //             context,
          //             MaterialPageRoute(
          //               builder: (_) => LabourStallListScreen(
          //                 labour: widget.labour,
          //                 labourExhibition: widget.exhibition,
          //               ),
          //             ),
          //           );
          //         },
          //       ),
          //     ),
          //   ),
          // ),


          // ── EXHIBITION INFO ───────────────────────────────────────
          SliverToBoxAdapter(
            child: _ExhibitionInfoCard(exhibition: widget.exhibition),
          ),

          // ── FINANCIAL SUMMARY ─────────────────────────────────────
          SliverToBoxAdapter(
            child: _FinancialSummaryCard(
              totalTxns: _liveTransactions.length,
              grandTotal: _grandTotal,
              dealTotal: _dealTotal,
              dealCount: _dealAmounts.length,
            ),
          ),

          // ── OVERALL STATS ─────────────────────────────────────────
          if (labourExhibition != null)
            SliverToBoxAdapter(
              child: _OverallStatsRow(
                labourExhibition: labourExhibition!,
              ),
            ),

          // ══════════════════════════════════════════════════════════
          //  PURPOSE COMPARISON TABLE  (the ledger view from the photo)
          // ══════════════════════════════════════════════════════════


          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              16,
              24,
              16,
              6,
            ),
            sliver: SliverToBoxAdapter(
              child: _SectionHeader(
                title: "WORK PAYMENT",
                trailing: TextButton.icon(
                  onPressed: _openAddWorkPayment,
                  icon: const Icon(
                    Icons.add,
                    size: 14,
                  ),
                  label: const Text("Add"),
                ),
              ),
            ),
          ),



          if (labourExhibition != null)
            SliverPadding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),
              sliver: SliverToBoxAdapter(
                child: _WorkPaymentSection(
                  labourExhibition: labourExhibition!,

                  // onEdit: (stall) async {
                  //   debugPrint(
                  //     "EDIT STALL => ${stall.id}",
                  //   );
                  // },


                  onEdit: (stall) async {
                    await _openEditStall(
                      stall,
                      labourExhibition!.exhibition.id,
                    );
                  },

                  onDelete: (stall) async {
                    await _deleteStall(
                      stall,
                      labourExhibition!.exhibition.id,
                    );
                  },

                    onRefresh: () async {
                      debugPrint("REFRESH COMPLETE");
                    },
                ),
              ),
            ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 22, 16, 6),
            sliver: SliverToBoxAdapter(
              child: _SectionHeader(
                title: "PURPOSE COMPARISON",
                trailing: IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: const Icon(Icons.refresh_rounded,
                      size: 16, color: AppColors.primary),
                  onPressed: () => ref.invalidate(purposeTotalsProvider(_totalsKey)),
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
            sliver: SliverToBoxAdapter(
              child: _PurposeComparisonTable(
                dealAmounts: _dealAmounts,
                totalsAsync: totalsAsync,
              ),
            ),
          ),

          // ── DEAL AMOUNTS SECTION ──────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 6),
            sliver: SliverToBoxAdapter(
              child: _SectionHeader(
                title: "Add Expense",
                trailing: TextButton.icon(
                  onPressed: _openAddDealAmount,
                  icon: const Icon(Icons.add_rounded, size: 14),
                  label: const Text("Add"),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    textStyle: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
            sliver: SliverToBoxAdapter(
              child: _loadingDeals
                  ? const _DealLoadingCard()
                  : _dealError != null
                  ? _DealErrorCard(
                message: _dealError!,
                onRetry: _loadDealAmounts,
              )
                  : _dealAmounts.isEmpty
                  ? _DealEmptyCard(onAdd: _openAddDealAmount)
                  : _DealAmountsList(
                dealAmounts: _dealAmounts,
                onEdit: _openEditDealAmount,
                onDelete: _deleteDealAmount,
              ),
            ),
          ),

          // ── TRANSACTION HISTORY ───────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 6),
            sliver: SliverToBoxAdapter(
              child: _SectionHeader(
                title: "TRANSACTION HISTORY",
                trailing: _liveTransactions.isNotEmpty
                    ? _PillBadge(
                    label: '${_liveTransactions.length}',
                    color: AppColors.primary)
                    : null,
              ),
            ),
          ),

          if (_liveTransactions.isEmpty)
            const SliverToBoxAdapter(child: _EmptyTransactions())
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (ctx, i) => _TransactionCard(
                    transaction: _liveTransactions[i],
                    index: i,
                    labourName: widget.labour.name,
                  ),
                  childCount: _liveTransactions.length,
                ),
              ),
            ),
        ],
        ),
      ),

      // floatingActionButton: _dealAmounts.isEmpty && !_loadingDeals
      //     ? FloatingActionButton.extended(
      //   onPressed: _openAddDealAmount,
      //   backgroundColor: AppColors.primary,
      //   foregroundColor: Colors.white,
      //   icon: const Icon(Icons.currency_rupee_rounded),
      //   label: const Text("Expense",
      //       style: TextStyle(fontWeight: FontWeight.w700)),
      // )
      //     : null,
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  PURPOSE COMPARISON TABLE
//  Mirrors the handwritten ledger: Purpose | Deal Amount | Transaction Total
// ══════════════════════════════════════════════════════════════════════════════

class _PurposeComparisonTable extends StatelessWidget {
  final List<DealAmount> dealAmounts;
  final AsyncValue<PurposeTotalsResponse> totalsAsync;

  const _PurposeComparisonTable({
    required this.dealAmounts,
    required this.totalsAsync,
  });


  String _normalizePurpose(String value) {
    return value
        .trim()
        .toLowerCase()
        .replaceAll('_', ' ')
        .replaceAll('-', ' ')
        .replaceAll(RegExp(r'\s+'), ' ');
  }

  /// Build a flat map: purpose → deal amount (from ALL deal records)
  // Map<String, int> _buildDealMap() {
  //   final map = <String, int>{};
  //   for (final deal in dealAmounts) {
  //     for (final p in deal.purposes) {
  //       final key = p.purpose.toLowerCase();
  //       map[key] = (map[key] ?? 0) + p.amount;
  //     }
  //   }
  //   return map;
  // }

  Map<String, int> _buildDealMap() {
    final map = <String, int>{};

    for (final deal in dealAmounts) {
      for (final p in deal.purposes) {
        final key = _normalizePurpose(p.purpose);

        debugPrint(
          "DEAL PURPOSE => '${p.purpose}' | "
              "KEY => '$key' | "
              "AMOUNT => ${p.amount}",
        );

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

        debugPrint(
          "========== PURPOSE TABLE DATA ==========",
        );

        debugPrint(
          "GRAND TOTAL => ${totals.grandTotal}",
        );

        debugPrint(
          "PURPOSE COUNT => ${totals.purposeTotals.length}",
        );

        for (final item in totals.purposeTotals) {
          debugPrint(
            "PURPOSE => ${item.purpose} | "
                "AMOUNT => ${item.totalAmount} | "
                "COUNT => ${item.count}",
          );
        }

        debugPrint(
          "========================================",
        );

        final dealMap = _buildDealMap();

        // Collect all unique purposes from BOTH sources
        final allPurposes = <String>{};
        for (final key in dealMap.keys) allPurposes.add(key);
        // for (final t in totals.purposeTotals) {
        //   allPurposes.add(t.purpose.toLowerCase());
        // }
        for (final t in totals.purposeTotals) {
          allPurposes.add(
            _normalizePurpose(t.purpose),
          );
        }


        // Build txn map: purpose → total_amount
        final txnMap = <String, PurposeTotalItem>{};
        // for (final t in totals.purposeTotals) {
        //   txnMap[t.purpose.toLowerCase()] = t;
        // }

        for (final t in totals.purposeTotals) {
          final key = _normalizePurpose(t.purpose);

          debugPrint(
            "TXN PURPOSE => '${t.purpose}' | "
                "KEY => '$key' | "
                "AMOUNT => ${t.totalAmount}",
          );

          txnMap[key] = t;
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
                dealAmount: "Exp Amt",
                txnTotal: "Tnx Amt",
                diff: "Diff",
              ),

              // child: _TableRow(
              //   isHeader: true,
              //   purpose: "Purpose",
              //   dealAmount: "Expense Amt",
              //   txnTotal: "Deal Amount",
              //   diff: "Diff",
              // ),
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

// ══════════════════════════════════════════════════════════════════════════════
//  OVERALL STATS ROW
// ══════════════════════════════════════════════════════════════════════════════

class _OverallStatsRow extends StatelessWidget {
  final LabourExhibitionModel labourExhibition;

  const _OverallStatsRow({
    required this.labourExhibition,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      child: Row(
        children: [
          Expanded(
            child: _StatChip(
              label: 'Total',
              value: '₹${labourExhibition.totalAgreementAmount}',
              color: AppColors.primary,
              icon: Icons.account_balance_wallet_outlined,
            ),
          ),

          const SizedBox(width: 8),

          Expanded(
            child: _StatChip(
              label: 'Paid',
              value: '₹${labourExhibition.totalPaid}',
              color: const Color(0xFF059669),
              icon: Icons.check_circle_outline_rounded,
            ),
          ),

          const SizedBox(width: 8),

          Expanded(
            child: _StatChip(
              label: 'Pending',
              value: '₹${labourExhibition.totalRemaining}',
              color: const Color(0xFFDC2626),
              icon: Icons.pending_outlined,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  const _StatChip({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.07),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(0.18),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 12,
                color: color,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 4),

          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
// ══════════════════════════════════════════════════════════════════════════════
//  FINANCIAL SUMMARY CARD
// ══════════════════════════════════════════════════════════════════════════════

class _FinancialSummaryCard extends StatelessWidget {
  final int totalTxns, grandTotal, dealTotal, dealCount;
  const _FinancialSummaryCard({
    required this.totalTxns, required this.grandTotal,
    required this.dealTotal, required this.dealCount,
  });

  int get _balance => dealTotal - grandTotal;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0D9488), Color(0xFF0F766E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: AppColors.primary.withOpacity(0.25),
              blurRadius: 14, offset: const Offset(0, 5)),
        ],
      ),
      child: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
          child: Row(children: [
            _SummaryItem(label: "Transactions", value: "$totalTxns",
                icon: Icons.receipt_long_rounded),
            _VerticalDivider(),
            _SummaryItem(label: "Total Amount", value: "₹$grandTotal",
                icon: Icons.payments_rounded),
            _VerticalDivider(),
            _SummaryItem(
                label: "Deal Budget",
                value: dealCount > 0 ? "₹$dealTotal" : "—",
                icon: Icons.account_balance_wallet_rounded),
          ]),
        ),
        if (dealCount > 0)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.12),
              borderRadius:
              const BorderRadius.vertical(bottom: Radius.circular(18)),
            ),
            child: Row(children: [
              Icon(
                _balance >= 0
                    ? Icons.trending_up_rounded
                    : Icons.trending_down_rounded,
                color: _balance >= 0
                    ? const Color(0xFF6EE7B7)
                    : const Color(0xFFFCA5A5),
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                _balance >= 0
                    ? "₹${_balance.abs()} remaining in budget"
                    : "₹${_balance.abs()} over budget",
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _balance >= 0
                        ? const Color(0xFF6EE7B7)
                        : const Color(0xFFFCA5A5)),
              ),
            ]),
          ),
      ]),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final String label, value;
  final IconData icon;
  const _SummaryItem(
      {required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(children: [
        Icon(icon, color: Colors.white70, size: 16),
        const SizedBox(height: 4),
        Text(value,
            style: const TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
        Text(label,
            style: const TextStyle(color: Colors.white70, fontSize: 10)),
      ]),
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
      width: 1, height: 44,
      color: Colors.white.withOpacity(0.2),
      margin: const EdgeInsets.symmetric(horizontal: 4));
}

// ══════════════════════════════════════════════════════════════════════════════
//  DEAL AMOUNTS LIST
// ══════════════════════════════════════════════════════════════════════════════

class _DealAmountsList extends StatelessWidget {
  final List<DealAmount> dealAmounts;
  final void Function(DealAmount) onEdit;
  final void Function(DealAmount) onDelete;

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
            onEdit: onEdit,
            onDelete: onDelete,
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
class _DealAmountRow extends StatelessWidget {
  final DealAmount item;
  final int index;
  final void Function(DealAmount) onEdit;
  final void Function(DealAmount) onDelete;

  const _DealAmountRow({
    super.key,
    required this.item,
    required this.index,
    required this.onEdit,
    required this.onDelete,
  });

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
        child: Row(
          children: [
            IconButton(
              onPressed: () => onEdit(item),
              icon: const Icon(
                Icons.edit,
                color: Colors.blue,
                size: 20,
              ),
            ),

            // IconButton(
            //   onPressed: () => onDelete(item),
            //   icon: const Icon(
            //     Icons.delete,
            //     color: Colors.red,
            //     size: 20,
            //   ),
            // ),

            const Spacer(),

            Text(
              'Total: ₹${item.totalAmount}',
              style: TextStyle(
                color: _color,
                fontWeight: FontWeight.w800,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    ]);
  }
}


// ── Deal state cards ──────────────────────────────────────────────────────────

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
        SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)),
        SizedBox(width: 12),
        Text('Loading deal amounts…', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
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

// ══════════════════════════════════════════════════════════════════════════════
//  TRANSACTION CARD
// ══════════════════════════════════════════════════════════════════════════════

class _TransactionCard extends StatefulWidget {
  final LabourTransaction transaction;
  final int index;
  final String labourName;
  const _TransactionCard({
    required this.transaction, required this.index, required this.labourName});

  @override
  State<_TransactionCard> createState() => _TransactionCardState();
}

class _TransactionCardState extends State<_TransactionCard> {
  bool _expanded = false;

  static const _modeColors = {
    'cash': Color(0xFF059669), 'online': Color(0xFF0891B2),
    'upi': Color(0xFF7C3AED), 'cheque': Color(0xFFD97706),
  };
  static const _modeIcons = {
    'cash': Icons.payments_rounded, 'online': Icons.phone_android_rounded,
    'upi': Icons.qr_code_rounded, 'cheque': Icons.article_rounded,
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
    final hasPending = txn.pendingAmount > 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03),
              blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(children: [
          GestureDetector(
            onTap: () => setState(() => _expanded = !_expanded),
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: _modeColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12)),
                  child: Icon(_modeIcon, color: _modeColor, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(txn.transactionDate,
                          style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary)),
                      const SizedBox(height: 5),
                      Wrap(spacing: 6, runSpacing: 4, children: [
                        _PillTag(
                            label: txn.paymentMode.toUpperCase(),
                            color: _modeColor),
                        _PillTag(
                            label: txn.category.toUpperCase(),
                            color: const Color(0xFF6366F1)),
                        if (hasPending)
                          _PillTag(
                              label: 'PENDING ₹${txn.pendingAmount}',
                              color: const Color(0xFFDC2626)),
                      ]),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Text("₹${txn.totalAmount}",
                      style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary)),
                  const SizedBox(height: 2),
                  AnimatedRotation(
                    turns: _expanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: const Icon(Icons.keyboard_arrow_down_rounded,
                        size: 18, color: AppColors.textSecondary),
                  ),
                ]),
              ]),
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox(width: double.infinity),
            secondChild: _TransactionDetail(
                txn: txn, labourName: widget.labourName),
            crossFadeState: _expanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 250),
          ),
        ]),
      ),
    );
  }
}

class _TransactionDetail extends StatelessWidget {
  final LabourTransaction txn;
  final String labourName;
  const _TransactionDetail({required this.txn, required this.labourName});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
          color: Colors.grey.shade50,
          child: Column(children: [
            _InfoRow(icon: Icons.person_outline_rounded,
                label: 'Labour', value: labourName),
            const SizedBox(height: 6),
            _InfoRow(icon: Icons.store_outlined,
                label: 'Exhibition', value: txn.exhibitionName),
            if (txn.remark.isNotEmpty) ...[
              const SizedBox(height: 6),
              _InfoRow(icon: Icons.notes_rounded,
                  label: 'Remark', value: txn.remark),
            ],
            const SizedBox(height: 6),
            _InfoRow(
              icon: Icons.pending_actions_outlined,
              label: 'Pending',
              value: '₹${txn.pendingAmount}',
              valueColor: txn.pendingAmount > 0
                  ? const Color(0xFFDC2626)
                  : const Color(0xFF059669),
            ),
          ]),
        ),
        if (txn.purposes.isNotEmpty) ...[
          const Divider(height: 1, color: AppColors.border),
          const Padding(
            padding: EdgeInsets.fromLTRB(14, 12, 14, 8),
            child: Text("PURPOSE BREAKDOWN",
                style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textSecondary,
                    letterSpacing: 1.1)),
          ),
          ...txn.purposes.map((p) => _PurposeRow(detail: p)),
        ],
        const Divider(height: 1, color: AppColors.border),
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
          child: Row(children: [
            const Icon(Icons.calculate_outlined,
                size: 14, color: AppColors.primary),
            const SizedBox(width: 6),
            const Text('Total Amount',
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary)),
            const Spacer(),
            Text('₹${txn.totalAmount}',
                style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primary)),
          ]),
        ),
      ]),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label, value;
  final Color? valueColor;
  const _InfoRow({required this.icon, required this.label,
    required this.value, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, size: 14, color: AppColors.textSecondary),
      const SizedBox(width: 8),
      SizedBox(
        width: 74,
        child: Text(label,
            style: const TextStyle(
                fontSize: 12, color: AppColors.textSecondary)),
      ),
      Expanded(
        child: Text(value,
            style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: valueColor ?? AppColors.textPrimary)),
      ),
    ]);
  }
}

class _PurposeRow extends StatelessWidget {
  final PurposeDetail detail;
  const _PurposeRow({required this.detail});

  String _cap(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
      child: Row(children: [
        Container(
            width: 6, height: 6,
            decoration: const BoxDecoration(
                color: AppColors.primary, shape: BoxShape.circle)),
        const SizedBox(width: 10),
        Expanded(
            child: Text(_cap(detail.purpose),
                style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary))),
        Text('₹${detail.amount}',
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.primary)),
      ]),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  EXHIBITION INFO CARD
// ══════════════════════════════════════════════════════════════════════════════

class _ExhibitionInfoCard extends StatelessWidget {
  // final LabourExhibition exhibition;
  final LabourExhibitionModel exhibition;
  const _ExhibitionInfoCard({required this.exhibition});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10)),
            child: const Icon(Icons.store_rounded,
                color: AppColors.primary, size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(exhibition.exhibition.name,
                  style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary)),
              Text(exhibition.exhibition.organiser,
                  style: const TextStyle(
                      fontSize: 12, color: AppColors.textSecondary)),
            ]),
          ),
        ]),
        const SizedBox(height: 10),
        const Divider(height: 1, color: AppColors.border),
        const SizedBox(height: 10),
        Row(children: [
          Expanded(
              child: _DetailRow(
                  icon: Icons.location_on_outlined,
                  text: "${exhibition.exhibition.venue}, ${exhibition.exhibition.city}")),
          Expanded(
              child: _DetailRow(
                  icon: Icons.calendar_today_outlined,
                  text:
                  "${DateHelper.formatDateTime(exhibition.exhibition.startDate)} → ${DateHelper.formatDateTime(exhibition.exhibition.endDate)}")),
        ]),
      ]),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _DetailRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, size: 12, color: AppColors.textSecondary),
      const SizedBox(width: 4),
      Expanded(
          child: Text(text,
              style: const TextStyle(
                  fontSize: 11, color: AppColors.textSecondary))),
    ]);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  SMALL SHARED WIDGETS
// ══════════════════════════════════════════════════════════════════════════════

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

class _PillTag extends StatelessWidget {
  final String label;
  final Color color;
  const _PillTag({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
          color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(5)),
      child: Text(label,
          style: TextStyle(
              fontSize: 9, fontWeight: FontWeight.w700, color: color)),
    );
  }
}

class _PillBadge extends StatelessWidget {
  final String label;
  final Color color;
  const _PillBadge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20)),
      child: Text(label,
          style: TextStyle(
              fontSize: 11, fontWeight: FontWeight.w700, color: color)),
    );
  }
}

class _EmptyTransactions extends StatelessWidget {
  const _EmptyTransactions();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.07),
                shape: BoxShape.circle),
            child: const Icon(Icons.receipt_long_outlined,
                size: 44, color: AppColors.primary),
          ),
          const SizedBox(height: 14),
          const Text("No transactions yet",
              style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary)),
          const SizedBox(height: 4),
           const Text("No payments recorded for this exhibition",
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
        ]),
      ),
    );
  }
}

// ── Helpers ───────────────────────────────────────────────────────────────────
String _fmt(int v) => NumberFormat('#,##,###').format(v);
String _cap(String s) => s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);



class _WorkPaymentSection extends StatelessWidget {
  final LabourExhibitionModel labourExhibition;

  final Future<void> Function(LabourStall) onEdit;
  final Future<void> Function(LabourStall) onDelete;
  final Future<void> Function() onRefresh;

  // final Function(LabourStall) onEdit;
  // final Function(LabourStall) onDelete;

  const _WorkPaymentSection({
    required this.labourExhibition,
    required this.onEdit,
    required this.onDelete,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final stalls = labourExhibition.stalls;

    debugPrint("STALL COUNT => ${stalls.length}");
    debugPrint(
      "TOTAL AGREEMENT => ${labourExhibition.totalAgreementAmount}",
    );
    debugPrint(
      "TOTAL PAID => ${labourExhibition.totalPaid}",
    );
    debugPrint(
      "TOTAL REMAINING => ${labourExhibition.totalRemaining}",
    );

    return Column(
      children: [
        _WorkSummaryCard(
          stalls: stalls,
          totalAgreement: labourExhibition.totalAgreementAmount,
          totalPaid: labourExhibition.totalPaid,
          totalRemaining: labourExhibition.totalRemaining,
          onEdit: onEdit,
          onDelete: onDelete,
          onRefresh: onRefresh,
        ),

        const SizedBox(height: 16),
      ],
    );
  }
}

class _WorkSummaryCard extends StatelessWidget {
  final List<LabourStall> stalls;

  final int totalAgreement;
  final int totalPaid;
  final int totalRemaining;

  final Future<void> Function(LabourStall) onEdit;
  final Future<void> Function(LabourStall) onDelete;
  final Future<void> Function() onRefresh;

  // final Function(LabourStall) onEdit;
  // final Function(LabourStall) onDelete;

  const _WorkSummaryCard({
    required this.stalls,
    required this.totalAgreement,
    required this.totalPaid,
    required this.totalRemaining,
    required this.onEdit,
    required this.onDelete,
    required this.onRefresh,
  });

  double get dayWageTotal {
    return stalls.where((stall) => stall.stallType == "WAGES")
        .fold(0.0,
          (sum, stall) => sum + stall.agreementAmount,
    );
  }

  double get tenderTotal {
    return stalls
        .where((stall) => stall.stallType == "TENDER")
        .fold(
      0.0,
          (sum, stall) => sum + stall.agreementAmount,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),

      child: Column(
        children: [

          // WAGES TOTAL
          _row(
            "Day Wage",
            dayWageTotal,
          ),

          const Divider(),

          // TENDER TOTAL
          _row(
            "Tender",
            tenderTotal,
          ),

          const Divider(),

          // BACKEND TOTAL
          _row(
            "Total Agreement",
            totalAgreement.toDouble(),
          ),

          const Divider(),

          _row(
            "Paid",
            totalPaid.toDouble(),
          ),

          const Divider(),

          _row(
            "Remaining",
            totalRemaining.toDouble(),
          ),

          const SizedBox(height: 20),

          Row(
            children: [

              // DAY WAGE BUTTON
              Expanded(
                child: ElevatedButton(
                  onPressed: () async {
                    final wageStalls = stalls
                        .where(
                          (stall) => stall.stallType == "WAGES",
                    )
                        .toList();

                    final changed = await Navigator.push<bool>(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LabourStallListScreen(
                          title: "Wages",
                          stalls: wageStalls,
                          onEdit: onEdit,
                          onDelete: onDelete,
                        ),
                      ),
                    );

                    debugPrint("WAGES SCREEN CHANGED => $changed");

                    if (changed == true) {
                      await onRefresh();
                    }
                  },
                  child: const Text("Wages"),
                ),
              ),

              const SizedBox(width: 12),

              // TENDER BUTTON
              Expanded(
                child: ElevatedButton(
                  onPressed: () async {
                    final tenderStalls = stalls
                        .where(
                          (stall) => stall.stallType == "TENDER",
                    )
                        .toList();

                    final changed = await Navigator.push<bool>(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LabourStallListScreen(
                          title: "Tender",
                          stalls: tenderStalls,
                          onEdit: onEdit,
                          onDelete: onDelete,
                        ),
                      ),
                    );

                    debugPrint("TENDER SCREEN CHANGED => $changed");

                    if (changed == true) {
                      await onRefresh();
                    }
                  },
                  child: const Text("TENDER"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _row(
      String title,
      double amount,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 8,
      ),
      child: Row(
        children: [
          Text(title),

          const Spacer(),

          Text(
            "₹${amount.toStringAsFixed(0)}",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

// class _WorkPaymentTable extends StatelessWidget {
//   final List<WorkPayment> items;
//
//   const _WorkPaymentTable({
//     required this.items,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//
//     if (items.isEmpty) {
//       return Container(
//         padding: const EdgeInsets.all(20),
//         child: const Center(
//           child: Text("No Work Payments Found"),
//         ),
//       );
//     }
//
//     return Column(
//       children: items.map((e) {
//
//         return Container(
//           margin: const EdgeInsets.only(bottom: 12),
//           padding: const EdgeInsets.all(16),
//
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(16),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(.05),
//                 blurRadius: 10,
//               ),
//             ],
//           ),
//
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//
//               /// Header
//               Row(
//                 children: [
//
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 12,
//                       vertical: 5,
//                     ),
//                     decoration: BoxDecoration(
//                       color: e.workType == "DAY_WAGE"
//                           ? Colors.green.shade100
//                           : Colors.orange.shade100,
//                       borderRadius: BorderRadius.circular(30),
//                     ),
//                     child: Text(
//                       e.workType,
//                       style: TextStyle(
//                         color: e.workType == "DAY_WAGE"
//                             ? Colors.green
//                             : Colors.orange,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//
//                   const Spacer(),
//
//                   Text(
//                     "₹${e.totalAmount}",
//                     style: const TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.green,
//                     ),
//                   ),
//                 ],
//               ),
//
//               const SizedBox(height: 16),
//
//               _infoRow(
//                 "Person Name",
//                 e.personName,
//               ),
//
//               _infoRow(
//                 "Rate",
//                 "₹${e.rate}",
//               ),
//
//               /// DAY WAGE FIELDS
//               if (e.workType == "DAY_WAGE") ...[
//
//                 _infoRow(
//                   "Labour Type",
//                   e.labourType ?? "-",
//                 ),
//
//                 _infoRow(
//                   "Wage Days",
//                   "${e.wageDays ?? 0}",
//                 ),
//               ],
//
//               /// TENDER FIELDS
//               if (e.workType == "TENDER") ...[
//
//                 _infoRow(
//                   "Stall Name",
//                   e.stallName ?? "-",
//                 ),
//
//                 _infoRow(
//                   "Stall No",
//                   e.stallNo ?? "-",
//                 ),
//
//                 _infoRow(
//                   "Size",
//                   "${e.size ?? 0}",
//                 ),
//               ],
//
//               _infoRow(
//                 "Remarks",
//                 e.remarks,
//               ),
//             ],
//           ),
//         );
//
//       }).toList(),
//     );
//   }
//
//   Widget _infoRow(
//       String title,
//       String value,
//       ) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(
//         vertical: 6,
//       ),
//       child: Row(
//         children: [
//
//           SizedBox(
//             width: 120,
//             child: Text(
//               title,
//               style: const TextStyle(
//                 color: Colors.grey,
//               ),
//             ),
//           ),
//
//           Expanded(
//             child: Text(
//               value,
//               style: const TextStyle(
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }









// // ─── lib/features/auth/view/labour_transaction_screen.dart ───
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/DealAmount/add_deal_amount_sheet.dart';
// import 'package:sem_group_new/features/DealAmount/deal_amount_model.dart';
// import 'package:sem_group_new/features/auth/model/labour_model.dart';
// import 'package:sem_group_new/theme/app_colors.dart';
//
// class LabourTransactionsScreen extends ConsumerStatefulWidget {
//   final Labour labour;
//   final LabourExhibition exhibition;
//   final List<LabourTransaction> transactions;
//
//   const LabourTransactionsScreen({
//     super.key,
//     required this.labour,
//     required this.exhibition,
//     required this.transactions,
//   });
//
//   @override
//   ConsumerState<LabourTransactionsScreen> createState() =>
//       _LabourTransactionsScreenState();
// }
//
// class _LabourTransactionsScreenState
//     extends ConsumerState<LabourTransactionsScreen> {
//   late List<DealAmount> _dealAmounts;
//
//   int get _grandTotal =>
//       widget.transactions.fold(0, (sum, t) => sum + t.totalAmount);
//
//   int get _dealTotal =>
//       _dealAmounts.fold(0, (sum, d) => sum + d.dealAmount);
//
//   @override
//   void initState() {
//     super.initState();
//     _dealAmounts = [];
//   }
//
//   void _openAddDealAmount() {
//     AddDealAmountSheet.show(
//       context,
//       exhibitionId: widget.exhibition.id,
//       exhibitionName: widget.exhibition.name,
//       onSuccess: (updatedList) {
//         setState(() => _dealAmounts = updatedList);
//       },
//     );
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
//             expandedHeight: 155,
//             pinned: true,
//             backgroundColor: AppColors.primary,
//             foregroundColor: Colors.white,
//             elevation: 0,
//             leading: IconButton(
//               icon: const Icon(Icons.arrow_back_ios_rounded,
//                   color: Colors.white, size: 20),
//               onPressed: () => Navigator.pop(context),
//             ),
//             actions: [
//               IconButton(
//                 onPressed: _openAddDealAmount,
//                 icon: const Icon(Icons.add_circle_outline_rounded,
//                     color: Colors.white),
//                 tooltip: 'Add Deal Amount',
//               ),
//             ],
//             flexibleSpace: FlexibleSpaceBar(
//               titlePadding: const EdgeInsets.only(left: 20, bottom: 14),
//               title: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     widget.exhibition.name,
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 17,
//                       fontWeight: FontWeight.w800,
//                     ),
//                   ),
//                   Text(
//                     widget.labour.name,
//                     style: TextStyle(
//                       color: Colors.white.withOpacity(0.75),
//                       fontSize: 11,
//                     ),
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
//                   Positioned(
//                     right: 16,
//                     bottom: 10,
//                     child: Icon(Icons.receipt_long_rounded,
//                         size: 64, color: Colors.white.withOpacity(0.10)),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           // ── EXHIBITION INFO CARD ──────────────────────────────────
//           SliverToBoxAdapter(
//             child: _ExhibitionInfoCard(exhibition: widget.exhibition),
//           ),
//
//           // ── FINANCIAL SUMMARY CARD ────────────────────────────────
//           SliverToBoxAdapter(
//             child: _FinancialSummaryCard(
//               totalTxns: widget.transactions.length,
//               labourPaid: _grandTotal,
//               dealTotal: _dealTotal,
//               dealCount: _dealAmounts.length,
//             ),
//           ),
//
//           // ── DEAL AMOUNTS SECTION ──────────────────────────────────
//           if (_dealAmounts.isNotEmpty) ...[
//             SliverPadding(
//               padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
//               sliver: SliverToBoxAdapter(
//                 child: _SectionHeader(
//                   title: "DEAL AMOUNTS",
//                   trailing: TextButton.icon(
//                     onPressed: _openAddDealAmount,
//                     icon: const Icon(Icons.add_rounded, size: 14),
//                     label: const Text("Add"),
//                     style: TextButton.styleFrom(
//                       foregroundColor: AppColors.primary,
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 10, vertical: 4),
//                       textStyle: const TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             SliverPadding(
//               padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
//               sliver: SliverToBoxAdapter(
//                 child: _DealAmountsList(dealAmounts: _dealAmounts),
//               ),
//             ),
//           ],
//
//           // ── TRANSACTIONS SECTION TITLE ─────────────────────────────
//           if (widget.transactions.isNotEmpty)
//             SliverPadding(
//               padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
//               sliver: SliverToBoxAdapter(
//                 child: _SectionHeader(title: "TRANSACTION HISTORY"),
//               ),
//             ),
//
//           // ── TRANSACTIONS LIST ─────────────────────────────────────
//           if (widget.transactions.isEmpty)
//             const SliverFillRemaining(child: _EmptyTransactions())
//           else
//             SliverPadding(
//               padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
//               sliver: SliverList(
//                 delegate: SliverChildBuilderDelegate(
//                       (ctx, i) => _TransactionCard(
//                     transaction: widget.transactions[i],
//                     index: i,
//                   ),
//                   childCount: widget.transactions.length,
//                 ),
//               ),
//             ),
//         ],
//       ),
//
//       // ── FAB (shown only when no deal amounts yet) ──────────────────
//       floatingActionButton: _dealAmounts.isEmpty
//           ? FloatingActionButton.extended(
//         onPressed: _openAddDealAmount,
//         backgroundColor: AppColors.primary,
//         foregroundColor: Colors.white,
//         icon: const Icon(Icons.currency_rupee_rounded),
//         label: const Text(
//           "Add Deal Amount",
//           style: TextStyle(fontWeight: FontWeight.w700),
//         ),
//       )
//           : null,
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  FINANCIAL SUMMARY CARD  (Labour paid + Deal total + balance)
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _FinancialSummaryCard extends StatelessWidget {
//   final int totalTxns;
//   final int labourPaid;
//   final int dealTotal;
//   final int dealCount;
//
//   const _FinancialSummaryCard({
//     required this.totalTxns,
//     required this.labourPaid,
//     required this.dealTotal,
//     required this.dealCount,
//   });
//
//   int get _balance => dealTotal - labourPaid;
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.fromLTRB(16, 16, 16, 4),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           colors: [Color(0xFF0D9488), Color(0xFF0F766E)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(18),
//         boxShadow: [
//           BoxShadow(
//             color: AppColors.primary.withOpacity(0.25),
//             blurRadius: 14,
//             offset: const Offset(0, 5),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           // Top row: txns | paid | deal budget
//           Padding(
//             padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
//             child: Row(
//               children: [
//                 _SummaryItem(
//                   label: "Transactions",
//                   value: "$totalTxns",
//                   icon: Icons.receipt_long_rounded,
//                 ),
//                 _VerticalDivider(),
//                 _SummaryItem(
//                   label: "Labour Paid",
//                   value: "₹$labourPaid",
//                   icon: Icons.payments_rounded,
//                 ),
//                 _VerticalDivider(),
//                 _SummaryItem(
//                   label: "Deal Budget",
//                   value: dealCount > 0 ? "₹$dealTotal" : "—",
//                   icon: Icons.account_balance_wallet_rounded,
//                 ),
//               ],
//             ),
//           ),
//
//           // Balance row (only if deal amounts exist)
//           if (dealCount > 0) ...[
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.12),
//                 borderRadius: const BorderRadius.vertical(
//                   bottom: Radius.circular(18),
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   Icon(
//                     _balance >= 0
//                         ? Icons.trending_up_rounded
//                         : Icons.trending_down_rounded,
//                     color: _balance >= 0
//                         ? const Color(0xFF6EE7B7)
//                         : const Color(0xFFFCA5A5),
//                     size: 18,
//                   ),
//                   const SizedBox(width: 8),
//                   Text(
//                     _balance >= 0
//                         ? "₹${_balance.abs()} remaining in budget"
//                         : "₹${_balance.abs()} over budget",
//                     style: TextStyle(
//                       fontSize: 12,
//                       fontWeight: FontWeight.w600,
//                       color: _balance >= 0
//                           ? const Color(0xFF6EE7B7)
//                           : const Color(0xFFFCA5A5),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ],
//       ),
//     );
//   }
// }
//
// class _SummaryItem extends StatelessWidget {
//   final String label;
//   final String value;
//   final IconData icon;
//
//   const _SummaryItem({
//     required this.label,
//     required this.value,
//     required this.icon,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Column(
//         children: [
//           Icon(icon, color: Colors.white70, size: 16),
//           const SizedBox(height: 4),
//           Text(
//             value,
//             style: const TextStyle(
//               color: Colors.white,
//               fontSize: 16,
//               fontWeight: FontWeight.w800,
//             ),
//           ),
//           Text(
//             label,
//             style: const TextStyle(
//               color: Colors.white70,
//               fontSize: 10,
//             ),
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
//       height: 44,
//       color: Colors.white.withOpacity(0.2),
//       margin: const EdgeInsets.symmetric(horizontal: 4),
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  DEAL AMOUNTS LIST
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _DealAmountsList extends StatelessWidget {
//   final List<DealAmount> dealAmounts;
//
//   const _DealAmountsList({required this.dealAmounts});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: AppColors.border),
//       ),
//       child: Column(
//         children: [
//           for (int i = 0; i < dealAmounts.length; i++) ...[
//             if (i > 0)
//               const Divider(height: 1, indent: 16, endIndent: 16,
//                   color: AppColors.border),
//             _DealAmountRow(item: dealAmounts[i], index: i),
//           ],
//           // Total row
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//             decoration: BoxDecoration(
//               color: AppColors.primary.withOpacity(0.04),
//               borderRadius: const BorderRadius.vertical(
//                   bottom: Radius.circular(16)),
//             ),
//             child: Row(
//               children: [
//                 const Icon(Icons.calculate_rounded,
//                     size: 14, color: AppColors.primary),
//                 const SizedBox(width: 8),
//                 const Text(
//                   "Total Deal Budget",
//                   style: TextStyle(
//                     fontSize: 13,
//                     fontWeight: FontWeight.w700,
//                     color: AppColors.primary,
//                   ),
//                 ),
//                 const Spacer(),
//                 Text(
//                   "₹${dealAmounts.fold(0, (s, d) => s + d.dealAmount)}",
//                   style: const TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w800,
//                     color: AppColors.primary,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _DealAmountRow extends StatelessWidget {
//   final DealAmount item;
//   final int index;
//
//   const _DealAmountRow({required this.item, required this.index});
//
//   static const _rowColors = [
//     Color(0xFF0D9488),
//     Color(0xFF0891B2),
//     Color(0xFF7C3AED),
//     Color(0xFFDB2777),
//     Color(0xFFD97706),
//     Color(0xFF059669),
//   ];
//
//   Color get _color => _rowColors[index % _rowColors.length];
//
//   @override
//   Widget build(BuildContext context) {
//     final emoji =
//         kPurposeIcons[item.dealAmountPurpose] ?? '💼';
//     final label =
//         kPurposeLabels[item.dealAmountPurpose] ?? item.dealAmountPurpose;
//
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       child: Row(
//         children: [
//           Container(
//             width: 36,
//             height: 36,
//             decoration: BoxDecoration(
//               color: _color.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Center(
//               child: Text(emoji, style: const TextStyle(fontSize: 16)),
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Text(
//               label,
//               style: const TextStyle(
//                 fontSize: 14,
//                 fontWeight: FontWeight.w600,
//                 color: AppColors.textPrimary,
//               ),
//             ),
//           ),
//           Text(
//             "₹${item.dealAmount}",
//             style: TextStyle(
//               fontSize: 15,
//               fontWeight: FontWeight.w800,
//               color: _color,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  SECTION HEADER
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _SectionHeader extends StatelessWidget {
//   final String title;
//   final Widget? trailing;
//
//   const _SectionHeader({required this.title, this.trailing});
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Container(
//           width: 3,
//           height: 14,
//           decoration: BoxDecoration(
//             color: AppColors.primary,
//             borderRadius: BorderRadius.circular(4),
//           ),
//         ),
//         const SizedBox(width: 8),
//         Text(
//           title,
//           style: const TextStyle(
//             fontSize: 11,
//             fontWeight: FontWeight.w700,
//             color: AppColors.textSecondary,
//             letterSpacing: 1.2,
//           ),
//         ),
//         if (trailing != null) ...[
//           const Spacer(),
//           trailing!,
//         ],
//       ],
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  EXHIBITION INFO CARD  (unchanged from original)
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _ExhibitionInfoCard extends StatelessWidget {
//   final LabourExhibition exhibition;
//   const _ExhibitionInfoCard({required this.exhibition});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: AppColors.surface,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: AppColors.border),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   color: AppColors.primary.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: const Icon(Icons.store_rounded,
//                     color: AppColors.primary, size: 18),
//               ),
//               const SizedBox(width: 10),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       exhibition.name,
//                       style: const TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w700,
//                         color: AppColors.textPrimary,
//                       ),
//                     ),
//                     Text(
//                       exhibition.organiser,
//                       style: const TextStyle(
//                         fontSize: 12,
//                         color: AppColors.textSecondary,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 10),
//           const Divider(height: 1, color: AppColors.border),
//           const SizedBox(height: 10),
//           Row(
//             children: [
//               Expanded(
//                 child: _DetailRow(
//                   icon: Icons.location_on_outlined,
//                   text: "${exhibition.venue}, ${exhibition.city}",
//                 ),
//               ),
//               Expanded(
//                 child: _DetailRow(
//                   icon: Icons.calendar_today_outlined,
//                   text: "${exhibition.startDate} → ${exhibition.endDate}",
//                 ),
//               ),
//             ],
//           ),
//         ],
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
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Icon(icon, size: 12, color: AppColors.textSecondary),
//         const SizedBox(width: 4),
//         Expanded(
//           child: Text(text,
//               style: const TextStyle(
//                   fontSize: 11, color: AppColors.textSecondary)),
//         ),
//       ],
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  TRANSACTION CARD  (unchanged from original, preserved exactly)
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _TransactionCard extends StatefulWidget {
//   final LabourTransaction transaction;
//   final int index;
//
//   const _TransactionCard({required this.transaction, required this.index});
//
//   @override
//   State<_TransactionCard> createState() => _TransactionCardState();
// }
//
// class _TransactionCardState extends State<_TransactionCard> {
//   bool _expanded = false;
//
//   static const _modeColors = {
//     'cash': Color(0xFF059669),
//     'online': Color(0xFF0891B2),
//     'upi': Color(0xFF7C3AED),
//     'cheque': Color(0xFFD97706),
//   };
//
//   static const _modeIcons = {
//     'cash': Icons.payments_rounded,
//     'online': Icons.phone_android_rounded,
//     'upi': Icons.qr_code_rounded,
//     'cheque': Icons.article_rounded,
//   };
//
//   Color get _modeColor =>
//       _modeColors[widget.transaction.paymentMode.toLowerCase()] ??
//           AppColors.primary;
//
//   IconData get _modeIcon =>
//       _modeIcons[widget.transaction.paymentMode.toLowerCase()] ??
//           Icons.payment;
//
//   @override
//   Widget build(BuildContext context) {
//     final txn = widget.transaction;
//
//     return Container(
//       margin: const EdgeInsets.only(bottom: 10),
//       decoration: BoxDecoration(
//         color: AppColors.surface,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: AppColors.border),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.03),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(14),
//         child: Column(
//           children: [
//             GestureDetector(
//               onTap: () => setState(() => _expanded = !_expanded),
//               behavior: HitTestBehavior.opaque,
//               child: Padding(
//                 padding: const EdgeInsets.all(14),
//                 child: Row(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.all(10),
//                       decoration: BoxDecoration(
//                         color: _modeColor.withOpacity(0.1),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Icon(_modeIcon, color: _modeColor, size: 20),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             txn.transactionDate,
//                             style: const TextStyle(
//                               fontSize: 13,
//                               fontWeight: FontWeight.w600,
//                               color: AppColors.textPrimary,
//                             ),
//                           ),
//                           const SizedBox(height: 3),
//                           Row(
//                             children: [
//                               _PillTag(
//                                 label: txn.paymentMode.toUpperCase(),
//                                 color: _modeColor,
//                               ),
//                               if (txn.remark.isNotEmpty) ...[
//                                 const SizedBox(width: 6),
//                                 Expanded(
//                                   child: Text(
//                                     txn.remark,
//                                     style: const TextStyle(
//                                       fontSize: 11,
//                                       color: AppColors.textSecondary,
//                                     ),
//                                     overflow: TextOverflow.ellipsis,
//                                   ),
//                                 ),
//                               ],
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.end,
//                       children: [
//                         Text(
//                           "₹${txn.totalAmount}",
//                           style: const TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w800,
//                             color: AppColors.primary,
//                           ),
//                         ),
//                         const SizedBox(height: 2),
//                         AnimatedRotation(
//                           turns: _expanded ? 0.5 : 0,
//                           duration: const Duration(milliseconds: 200),
//                           child: const Icon(
//                             Icons.keyboard_arrow_down_rounded,
//                             size: 18,
//                             color: AppColors.textSecondary,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             AnimatedCrossFade(
//               firstChild: const SizedBox(width: double.infinity),
//               secondChild: _PurposesBreakdown(purposes: txn.purposes),
//               crossFadeState: _expanded
//                   ? CrossFadeState.showSecond
//                   : CrossFadeState.showFirst,
//               duration: const Duration(milliseconds: 250),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class _PurposesBreakdown extends StatelessWidget {
//   final List<PurposeDetail> purposes;
//   const _PurposesBreakdown({required this.purposes});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
//       child: Column(
//         children: [
//           const Divider(height: 1, color: AppColors.border),
//           const SizedBox(height: 10),
//           const Align(
//             alignment: Alignment.centerLeft,
//             child: Text(
//               "PURPOSE BREAKDOWN",
//               style: TextStyle(
//                 fontSize: 10,
//                 fontWeight: FontWeight.w700,
//                 color: AppColors.textSecondary,
//                 letterSpacing: 1.1,
//               ),
//             ),
//           ),
//           const SizedBox(height: 8),
//           ...purposes.map((p) => Padding(
//             padding: const EdgeInsets.only(bottom: 6),
//             child: Row(
//               children: [
//                 Container(
//                   width: 6,
//                   height: 6,
//                   decoration: const BoxDecoration(
//                     color: AppColors.primary,
//                     shape: BoxShape.circle,
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Text(
//                     _capitalize(p.purpose),
//                     style: const TextStyle(
//                       fontSize: 13,
//                       color: AppColors.textPrimary,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ),
//                 Text(
//                   "₹${p.amount}",
//                   style: const TextStyle(
//                     fontSize: 13,
//                     fontWeight: FontWeight.w700,
//                     color: AppColors.primary,
//                   ),
//                 ),
//               ],
//             ),
//           )),
//         ],
//       ),
//     );
//   }
//
//   String _capitalize(String s) =>
//       s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
// }
//
// class _PillTag extends StatelessWidget {
//   final String label;
//   final Color color;
//   const _PillTag({required this.label, required this.color});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(5),
//       ),
//       child: Text(
//         label,
//         style: TextStyle(
//           fontSize: 9,
//           fontWeight: FontWeight.w700,
//           color: color,
//         ),
//       ),
//     );
//   }
// }
//
// class _EmptyTransactions extends StatelessWidget {
//   const _EmptyTransactions();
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
//             child: const Icon(Icons.receipt_long_outlined,
//                 size: 52, color: AppColors.primary),
//           ),
//           const SizedBox(height: 16),
//           const Text(
//             "No transactions",
//             style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w700,
//                 color: AppColors.textPrimary),
//           ),
//           const SizedBox(height: 6),
//           const Text(
//             "No payments recorded for\nthis exhibition yet",
//             style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     );
//   }
// }