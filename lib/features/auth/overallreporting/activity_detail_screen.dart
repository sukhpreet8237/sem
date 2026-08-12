import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sem_group_new/features/auth/overallreporting/activity_model.dart';
import 'package:sem_group_new/features/auth/overallreporting/deal_amount_detail.dart';
import 'package:sem_group_new/features/auth/overallreporting/employee_detail.dart';
import 'package:sem_group_new/features/auth/overallreporting/finance_vendor_detail.dart';
import 'package:sem_group_new/features/auth/overallreporting/person_detail.dart';
import 'package:sem_group_new/features/auth/overallreporting/transaction_detail.dart';
import 'package:sem_group_new/features/auth/overallreporting/work_payment_detail.dart';

class ActivityDetailsSheet extends StatelessWidget {
  final ActivityModel activity;

  const ActivityDetailsSheet({
    super.key,
    required this.activity,
  });

  @override



  Widget build(BuildContext context) {

    return DraggableScrollableSheet(

      expand: false,

      initialChildSize: .75,

      maxChildSize: .95,

      minChildSize: .50,

      builder: (_, controller) {

        return Container(

          decoration: const BoxDecoration(

            color: Colors.white,

            borderRadius: BorderRadius.vertical(
              top: Radius.circular(24),
            ),
          ),

          child: ListView(

            controller: controller,

            padding: const EdgeInsets.all(20),

            children: [

              Center(
                child: Container(
                  width: 60,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Activity Details",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 24),

              _InfoTile(
                title: "Action",
                value: activity.action,
              ),

              _InfoTile(
                title: "Module",
                value: activity.module,
              ),

              _InfoTile(
                title: "Description",
                value: activity.description,
              ),

              _InfoTile(
                title: "User",
                value: activity.user.fullName,
              ),

              _InfoTile(
                title: "Role",
                value: activity.user.role,
              ),

              _InfoTile(
                title: "Email",
                value: activity.user.gmail,
              ),

              _InfoTile(
                title: "IP Address",
                value: activity.ipAddress,
              ),

              _InfoTile(
                title: "Device",
                value: activity.userAgent,
              ),

              _InfoTile(
                title: "Created At",
                value: DateFormat('dd MMM yyyy, hh:mm a')
                    .format(activity.createdAt),
              ),

              const SizedBox(height: 20),

              const SizedBox(height: 20),

              _buildModuleDetails(),

              const SizedBox(height: 10),

              _JsonViewer(
                data: activity.oldData,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildModuleDetails() {
    final data = activity.newData ?? activity.oldData;

    if (data == null) {
      return const Text("No Details Available");
    }

    switch (activity.module) {
      case "Transaction":
        return TransactionDetail(data: data);

      case "Employee":
        return EmployeeDetail(data: data);

      case "WorkPayment":
        return WorkPaymentDetail(data: data);

      case "DealAmount":
        return DealAmountDetail(data: data);

      case "FinanceVendor":
        return FinanceVendorDetail(data: data);

      case "Person":
        return PersonDetail(data: data);

      default:
        return const Center(
          child: Text("No details available"),
        );
    }
  }
}


class _InfoTile extends StatelessWidget {

  final String title;

  final String value;

  const _InfoTile({

    required this.title,

    required this.value,

  });

  @override
  Widget build(BuildContext context) {

    return Padding(

      padding: const EdgeInsets.only(bottom: 16),

      child: Row(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          SizedBox(

            width: 120,

            child: Text(

              title,

              style: const TextStyle(

                color: Colors.grey,

                fontWeight: FontWeight.w600,

              ),
            ),
          ),

          Expanded(

            child: Text(

              value,

              style: const TextStyle(

                fontWeight: FontWeight.w600,

              ),
            ),
          )
        ],
      ),
    );
  }
}



class _JsonViewer extends StatelessWidget {

  final Map<String,dynamic>? data;

  const _JsonViewer({

    this.data,

  });

  @override
  Widget build(BuildContext context) {

    if(data==null){

      return const Text(
        "No Data",
      );

    }

    return Container(

      width: double.infinity,

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(

        color: Colors.grey.shade100,

        borderRadius: BorderRadius.circular(12),

      ),

      child: SelectableText(

        const JsonEncoder.withIndent("  ")
            .convert(data),

        style: const TextStyle(

          fontFamily: 'monospace',

          fontSize: 13,

        ),
      ),
    );
  }
}


