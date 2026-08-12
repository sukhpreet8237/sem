import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import 'dashboard_item.dart';

class DashboardCard extends StatefulWidget {
  final DashboardItem item;
  final VoidCallback? onTap;

  const DashboardCard({
    super.key,
    required this.item,
    this.onTap,
  });

  @override
  State<DashboardCard> createState() => _DashboardCardState();
}

class _DashboardCardState extends State<DashboardCard> {
  bool pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => pressed = true),
      onTapUp: (_) => setState(() => pressed = false),
      onTapCancel: () => setState(() => pressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: pressed ? 0.95 : 1,
        duration: const Duration(milliseconds: 150),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.border),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 56,
                width: 56,
                decoration: BoxDecoration(
                  color: AppColors.secondary.withOpacity(0.25),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  widget.item.icon,
                  color: AppColors.primary,
                  size: 28,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                widget.item.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}













//
// import 'package:flutter/material.dart';
// import 'package:sem_group_new/shared/widgets/dashboard_item.dart';
// import 'package:sem_group_new/theme/app_colors.dart';
//
// class Dashboardcard extends StatelessWidget {
//   final DashboardItem item;
//   final VoidCallback onTap;
//   final bool isLocked;
//
//   const Dashboardcard({
//     super.key,
//     required this.item,
//     required this.onTap,
//     this.isLocked = false,
// });
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Opacity(
//         opacity: isLocked ? 0.45 : 1.0,
//         child: Container(
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(16),
//             boxShadow: [
//               BoxShadow(
//                 color:  Colors.black.withOpacity(0.06),
//                 blurRadius: 8,
//                 offset: const Offset(0, 4),
//               )
//             ]
//           ),
//
//           child: Stack(
//             children: [
//               Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(
//                       item.icon,
//                       size: 40,
//                       color: isLocked ? Colors.grey : AppColors.primary,
//                     ),
//                     const SizedBox(height: 10),
//                     Text(
//                       item.title,
//                       style: TextStyle(
//                         fontSize: 13,
//                         fontWeight: FontWeight.w600,
//                         color: isLocked ? Colors.grey : Colors.black87,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//               if (isLocked)
//                 Positioned(
//                   top: 8,
//                   right: 8,
//                   child: Icon(
//                     Icons.lock_outline,
//                     size: 16,
//                     color: Colors.red.shade300,
//                   ),
//                 )
//
//             ],
//           ),
//         )
//       ),
//     );
//   }
// }