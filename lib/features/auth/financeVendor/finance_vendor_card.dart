import 'package:flutter/material.dart';
import 'package:sem_group_new/features/auth/financeVendor/finance_vendor_model.dart';


class FinanceVendorCard
    extends StatelessWidget {

  final FinanceVendor vendor;

  final VoidCallback onTap;

  const FinanceVendorCard({
    super.key,
    required this.vendor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return InkWell(
      onTap: onTap,

      borderRadius:
      BorderRadius.circular(20),

      child: Container(
        padding: const EdgeInsets.all(18),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius:
          BorderRadius.circular(20),

          boxShadow: [
            BoxShadow(
              color:
              Colors.black.withOpacity(
                .04,
              ),
              blurRadius: 12,
              offset: const Offset(
                0,
                4,
              ),
            ),
          ],
        ),

        child: Column(
          children: [

            Row(
              children: [

                CircleAvatar(
                  radius: 26,
                  backgroundColor:
                  Colors.teal.shade50,

                  child: Text(
                    vendor.vendorName
                        .isNotEmpty
                        ? vendor
                        .vendorName[0]
                        .toUpperCase()
                        : "V",

                    style:
                    const TextStyle(
                      fontSize: 20,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(
                  width: 14,
                ),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                    children: [

                      Text(
                        vendor.vendorName,

                        style:
                        const TextStyle(
                          fontSize: 17,
                          fontWeight:
                          FontWeight
                              .bold,
                        ),
                      ),

                      const SizedBox(
                        height: 4,
                      ),

                      Text(
                        vendor.phoneNo,
                        style: TextStyle(
                          color:
                          Colors.grey
                              .shade600,
                        ),
                      ),
                    ],
                  ),
                ),

                const Icon(
                  Icons
                      .arrow_forward_ios_rounded,
                  size: 18,
                ),
              ],
            ),

            const SizedBox(
              height: 18,
            ),

            Row(
              children: [

                Expanded(
                  child:
                  _InfoTile(
                    title:
                    "Taxable",

                    value:
                    "₹${vendor.taxableAmount.toStringAsFixed(0)}",
                  ),
                ),

                Expanded(
                  child:
                  _InfoTile(
                    title:
                    "GST",

                    value:
                    "₹${vendor.gstBalance.toStringAsFixed(0)}",
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 10,
            ),

            Row(
              children: [

                Expanded(
                  child:
                  _InfoTile(
                    title:
                    "Paid",

                    value:
                    "₹${vendor.paidAmount.toStringAsFixed(0)}",
                  ),
                ),

                Expanded(
                  child:
                  _InfoTile(
                    title:
                    "Balance",

                    value:
                    "₹${vendor.remainingBalance.toStringAsFixed(0)}",
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoTile
    extends StatelessWidget {

  final String title;
  final String value;

  const _InfoTile({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      margin:
      const EdgeInsets.symmetric(
        horizontal: 4,
      ),

      padding:
      const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: Colors.grey.shade50,

        borderRadius:
        BorderRadius.circular(12),
      ),

      child: Column(
        children: [

          Text(
            title,

            style: TextStyle(
              color:
              Colors.grey.shade600,
              fontSize: 12,
            ),
          ),

          const SizedBox(
            height: 4,
          ),

          Text(
            value,

            style:
            const TextStyle(
              fontWeight:
              FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}