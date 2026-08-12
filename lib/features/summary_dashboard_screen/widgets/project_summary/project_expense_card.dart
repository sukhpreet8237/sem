import 'package:flutter/material.dart';

import '../../model/project_summary_model.dart';

class ProjectExpenseCard extends StatelessWidget {
  final ProjectExpenses expenses;

  const ProjectExpenseCard({
    super.key,
    required this.expenses,
  });

  // ============================================================
  // AMOUNT FORMATTER
  // ============================================================

  String formatAmount(num value) {
    return "₹${value.toStringAsFixed(0)}";
  }

  // ============================================================
  // SUMMARY TILE
  // ============================================================

  Widget summaryTile({
    required String title,
    required num value,
    required IconData icon,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 14,
        ),
        decoration: BoxDecoration(
          color: color.withOpacity(.08),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: color.withOpacity(.15),
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: color,
              size: 24,
            ),

            const SizedBox(height: 8),

            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                formatAmount(value),
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 4),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // PURPOSE TILE
  // ============================================================

  Widget purposeTile(
      ProjectExpensePurpose purpose,
      ) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 6,
      ),
      child: Row(
        children: [
          const Icon(
            Icons.circle,
            size: 6,
            color: Colors.blueGrey,
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Text(
              purpose.purpose.isEmpty
                  ? "Other"
                  : purpose.purpose,
              style: const TextStyle(
                fontSize: 13,
              ),
            ),
          ),

          Text(
            formatAmount(purpose.amount),
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // PERSON CARD
  // ============================================================

  Widget personCard(
      ProjectExpensePerson person,
      Color color,
      ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: 10,
      ),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(.04),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(.12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ====================================================
          // PERSON NAME
          // ====================================================

          Row(
            children: [
              CircleAvatar(
                radius: 17,
                backgroundColor:
                color.withOpacity(.10),
                child: Icon(
                  Icons.person_outline,
                  size: 19,
                  color: color,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Text(
                  person.name.isEmpty
                      ? "Unknown"
                      : person.name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          // ====================================================
          // EXHIBITIONS
          // ====================================================

          if (person.exhibitions.isNotEmpty) ...[
            const SizedBox(height: 10),

            Row(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.event_outlined,
                  size: 16,
                  color: Colors.blueGrey,
                ),

                const SizedBox(width: 6),

                Expanded(
                  child: Text(
                    person.exhibitions.join(", "),
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black54,
                    ),
                  ),
                ),
              ],
            ),
          ],

          const SizedBox(height: 12),

          // ====================================================
          // RECORDED + PAID
          // ====================================================

          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Recorded",
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 2),

                    Text(
                      formatAmount(
                        person.recorded,
                      ),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Paid",
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 2),

                    Text(
                      formatAmount(
                        person.paid,
                      ),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight:
                        FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // ====================================================
          // PURPOSE BREAKDOWN
          // ====================================================

          if (person.purposes.isNotEmpty) ...[
            const SizedBox(height: 12),

            const Divider(),

            const SizedBox(height: 4),

            const Text(
              "Purpose Breakdown",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 2),

            ...person.purposes.map(
              purposeTile,
            ),
          ],
        ],
      ),
    );
  }

  // ============================================================
  // CATEGORY
  // ============================================================

  Widget categorySection({
    required String title,
    required IconData icon,
    required Color color,
    required ProjectExpenseCategory category,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        top: 14,
      ),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.grey.withOpacity(.20),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          // ====================================================
          // CATEGORY HEADER
          // ====================================================

          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: color.withOpacity(.10),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 21,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              Container(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: color.withOpacity(.10),
                  borderRadius:
                  BorderRadius.circular(20),
                ),
                child: Text(
                  "${category.people.length}",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // ====================================================
          // CATEGORY TOTALS
          // ====================================================

          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Recorded",
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 3),

                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment:
                      Alignment.centerLeft,
                      child: Text(
                        formatAmount(
                          category
                              .totals.recorded,
                        ),
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Paid",
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 3),

                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment:
                      Alignment.centerLeft,
                      child: Text(
                        formatAmount(
                          category.totals.paid,
                        ),
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight:
                          FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // ====================================================
          // PEOPLE
          // ====================================================

          if (category.people.isEmpty)
            const Padding(
              padding:
              EdgeInsets.symmetric(
                vertical: 15,
              ),
              child: Center(
                child: Text(
                  "No records available",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ),
            )
          else
            ...category.people.map(
                  (person) =>
                  personCard(person, color),
            ),
        ],
      ),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(
        bottom: 16,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            // ==================================================
            // HEADER
            // ==================================================

            const Row(
              children: [
                Icon(
                  Icons.account_balance_wallet_outlined,
                  color: Colors.deepOrange,
                ),

                SizedBox(width: 8),

                Text(
                  "Expenses",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ==================================================
            // OVERALL TOTALS
            // ==================================================

            Row(
              children: [
                summaryTile(
                  title: "Recorded",
                  value: expenses.recorded,
                  icon: Icons.receipt_long,
                  color: Colors.orange,
                ),

                const SizedBox(width: 10),

                summaryTile(
                  title: "Paid",
                  value: expenses.paid,
                  icon: Icons.payments_outlined,
                  color: Colors.green,
                ),
              ],
            ),

            // ==================================================
            // LABOUR
            // ==================================================

            categorySection(
              title: "Labour",
              icon: Icons.engineering_outlined,
              color: Colors.blue,
              category:
              expenses.byCategory.labour,
            ),

            // ==================================================
            // TRANSPORTER
            // ==================================================

            categorySection(
              title: "Transporter",
              icon: Icons.local_shipping_outlined,
              color: Colors.indigo,
              category:
              expenses.byCategory.transporter,
            ),

            // ==================================================
            // SUPERVISOR
            // ==================================================

            categorySection(
              title: "Supervisor",
              icon:
              Icons.supervisor_account_outlined,
              color: Colors.purple,
              category:
              expenses.byCategory.supervisor,
            ),

            // ==================================================
            // VENDOR
            // ==================================================

            categorySection(
              title: "Vendor",
              icon: Icons.store_outlined,
              color: Colors.teal,
              category:
              expenses.byCategory.vendor,
            ),
          ],
        ),
      ),
    );
  }
}