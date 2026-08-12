import 'package:flutter/material.dart';
import 'work_payment_model.dart';

class WorkPaymentListScreen extends StatelessWidget {
  final String title;
  final String workType;
  final List<WorkPayment> payments;
  final Function(WorkPayment)? onEdit;
  final Function(WorkPayment)? onDelete;

  const WorkPaymentListScreen({
    super.key,
    required this.title,
    required this.workType,
    required this.payments,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {

    final filtered = payments
        .where(
          (e) => e.workType == workType,
    )
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),

      body: filtered.isEmpty
          ? const Center(
        child: Text(
          "No Records Found",
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),

        itemCount: filtered.length,

          itemBuilder: (context, index) {
            final e = filtered[index];

            final isDayWage =
                e.workType == "DAY_WAGE";

            return Container(
              margin: const EdgeInsets.only(
                bottom: 14,
              ),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                BorderRadius.circular(18),

                boxShadow: [
                  BoxShadow(
                    color:
                    Colors.black.withOpacity(.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),

              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [

                    /// HEADER
                    Row(
                      children: [

                        Container(
                          padding:
                          const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),

                          decoration: BoxDecoration(
                            color: isDayWage
                                ? Colors.green
                                .withOpacity(.12)
                                : Colors.orange
                                .withOpacity(.12),

                            borderRadius:
                            BorderRadius.circular(
                              20,
                            ),
                          ),

                          child: Text(
                            isDayWage
                                ? "DAY WAGE"
                                : "TENDER",

                            style: TextStyle(
                              fontSize: 12,
                              fontWeight:
                              FontWeight.bold,

                              color: isDayWage
                                  ? Colors.green
                                  : Colors.orange,
                            ),
                          ),
                        ),

                        const Spacer(),

                        Text(
                          "₹${e.totalAmount}",

                          style: TextStyle(
                            fontSize: 22,
                            fontWeight:
                            FontWeight.bold,

                            color: isDayWage
                                ? Colors.green
                                : Colors.orange,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    /// PERSON NAME
                    Row(
                      children: [

                        const Icon(
                          Icons.person,
                          size: 18,
                        ),

                        const SizedBox(width: 8),

                        Text(
                          e.personName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight:
                            FontWeight.w700,
                          ),
                        ),
                      ],
                    ),

                    const Divider(height: 25),

                    if (isDayWage) ...[

                      _detailRow(
                        Icons.work,
                        "Labour Type",
                        e.labourType ?? "-",
                      ),

                      _detailRow(
                        Icons.calendar_today,
                        "Days",
                        "${e.wageDays}",
                      ),

                      _detailRow(
                        Icons.currency_rupee,
                        "Rate",
                        "₹${e.rate}",
                      ),
                    ],

                    if (!isDayWage) ...[

                      _detailRow(
                        Icons.store,
                        "Stall Name",
                        e.stallName ?? "-",
                      ),

                      _detailRow(
                        Icons.confirmation_number,
                        "Stall No",
                        e.stallNo ?? "-",
                      ),

                      _detailRow(
                        Icons.straighten,
                        "Size",
                        "${e.size}",
                      ),

                      _detailRow(
                        Icons.currency_rupee,
                        "Rate",
                        "₹${e.rate}",
                      ),
                    ],

                    const SizedBox(height: 12),

                    Container(
                      width: double.infinity,
                      padding:
                      const EdgeInsets.all(12),

                      decoration: BoxDecoration(
                        color:
                        Colors.grey.shade100,

                        borderRadius:
                        BorderRadius.circular(
                          12,
                        ),
                      ),

                      child: Row(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [

                          const Icon(
                            Icons.notes,
                            size: 18,
                            color: Colors.grey,
                          ),

                          const SizedBox(width: 8),

                          Expanded(
                            child: Text(
                              e.remarks.isEmpty
                                  ? "No Remarks"
                                  : e.remarks,
                            ),
                          ),

                          const Spacer(),

                          IconButton(
                            icon: const Icon(
                              Icons.edit,
                              color: Colors.blue,
                            ),
                            onPressed: onEdit == null
                                ? null
                                : () => onEdit!(e),
                          ),

                          IconButton(
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),
                            onPressed: onDelete == null
                                ? null
                                : () => onDelete!(e),
                          ),

                          Text(
                            "₹${e.totalAmount}",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: isDayWage ? Colors.green : Colors.orange,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
      ),
    );
  }
}

Widget _detailRow(
    IconData icon,
    String title,
    String value,
    ) {
  return Padding(
    padding: const EdgeInsets.only(
      bottom: 10,
    ),
    child: Row(
      children: [

        Icon(
          icon,
          size: 18,
          color: Colors.teal,
        ),

        const SizedBox(width: 10),

        Text(
          "$title : ",
          style: const TextStyle(
            fontWeight:
            FontWeight.w600,
          ),
        ),

        Expanded(
          child: Text(value),
        ),
      ],
    ),
  );
}