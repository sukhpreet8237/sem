import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sem_group_new/features/vendormodule/vendor_detail_model.dart';
import 'package:sem_group_new/shared/widgets/list_screen_kit.dart';
import 'package:sem_group_new/theme/app_colors.dart';


class VendorTransactionScreen extends StatelessWidget {

  final VendorDetail vendor;

  final String exhibitionId;

  const VendorTransactionScreen({
    super.key,
    required this.vendor,
    required this.exhibitionId,
  });

  @override
  Widget build(BuildContext context) {

    /// Find selected exhibition
    final exhibition = vendor.exhibitions.firstWhere(
          (e) => e.id == exhibitionId,
    );

    /// Transactions of selected exhibition only
    final transactions = vendor.transactions
        .where(
          (t) => t.exhibitionName == exhibition.name,
    )
        .toList();

    final grandTotal =
        transactions.fold<double>(0, (sum, t) => sum + t.totalAmount);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 140,
            pinned: true,
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 20, bottom: 14),
              title: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    exhibition.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.2,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    "${transactions.length} transactions · ₹${grandTotal.toStringAsFixed(0)}",
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.75),
                        fontSize: 11),
                  ),
                ],
              ),
              background: const ListHeaderBackground(
                icon: Icons.receipt_long_rounded,
              ),
            ),
          ),

          if (transactions.isEmpty)
            const SliverFillRemaining(
              child: ListEmptyView(
                icon: Icons.receipt_long_outlined,
                title: "No transactions found",
                subtitle: "No payments recorded for this exhibition yet",
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final accent =
                        listCardAccents[index % listCardAccents.length];
                    return _TransactionCard(
                      transaction: transactions[index],
                      accent: accent,
                    );
                  },
                  childCount: transactions.length,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _TransactionCard extends StatelessWidget {
  final VendorTransaction transaction;
  final Color accent;

  const _TransactionCard({
    required this.transaction,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: accent.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// AMOUNT HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            decoration: BoxDecoration(
              color: accent.withOpacity(0.08),
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(18)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: accent.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(Icons.account_balance_wallet_outlined,
                      color: accent, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    "₹ ${transaction.totalAmount.toStringAsFixed(0)}",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: accent,
                    ),
                  ),
                ),
                ListBadge(
                  label: DateFormat('dd MMM yyyy')
                      .format(transaction.transactionDate),
                  color: accent,
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: ListInfoChip(
                        icon: Icons.category_outlined,
                        text: transaction.category,
                      ),
                    ),
                    Expanded(
                      child: ListInfoChip(
                        icon: Icons.payments_outlined,
                        text: transaction.paymentMode,
                      ),
                    ),
                  ],
                ),
                if (transaction.remark.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  ListInfoChip(
                    icon: Icons.notes_outlined,
                    text: transaction.remark,
                  ),
                ],

                if (transaction.purposes.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Purposes",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ...transaction.purposes.map(
                          (purpose) => Padding(
                            padding:
                                const EdgeInsets.symmetric(vertical: 4),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    purpose.purpose,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                                Text(
                                  "₹ ${purpose.amount.toStringAsFixed(0)}",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
