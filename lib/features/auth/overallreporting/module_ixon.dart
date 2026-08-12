import 'package:flutter/material.dart';

class ModuleIcon extends StatelessWidget {
  final String module;

  const ModuleIcon({
    super.key,
    required this.module,
  });

  @override
  Widget build(BuildContext context) {
    IconData icon;
    Color color;

    switch (module.toLowerCase()) {
      case "employee":
        icon = Icons.badge_outlined;
        color = Colors.blue;
        break;

      case "transaction":
        icon = Icons.account_balance_wallet_outlined;
        color = Colors.green;
        break;

      case "workpayment":
        icon = Icons.payments_outlined;
        color = Colors.deepOrange;
        break;

      case "dealamount":
        icon = Icons.trending_up;
        color = Colors.purple;
        break;

      case "supervisor":
        icon = Icons.supervisor_account_outlined;
        color = Colors.indigo;
        break;

      case "vendor":
        icon = Icons.store_outlined;
        color = Colors.brown;
        break;

      case "person":
        icon = Icons.person_outline;
        color = Colors.teal;
        break;

      case "warehouse":
        icon = Icons.warehouse_outlined;
        color = Colors.orange;
        break;

      default:
        icon = Icons.folder_outlined;
        color = Colors.grey;
    }

    return Container(
      height: 42,
      width: 42,
      decoration: BoxDecoration(
        color: color.withOpacity(.12),
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        color: color,
      ),
    );
  }
}