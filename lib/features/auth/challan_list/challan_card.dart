// import 'package:flutter/material.dart';
// import 'package:sem_group_new/features/auth/challan_list/challan_model.dart';
//
// class ChallanCard extends StatelessWidget {
//   final ChallanModel challan;
//   final bool isIncoming;
//   final VoidCallback onTap;
//
//   const ChallanCard({
//     super.key,
//     required this.challan,
//     required this.isIncoming,
//     required this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final accentColor =
//     isIncoming ? const Color(0xFF1A7F64) : const Color(0xFF1A4FA0);
//     final bgColor =
//     isIncoming ? const Color(0xFFEAF7F3) : const Color(0xFFEAEFF9);
//     final badgeLabel = isIncoming ? 'INCOMING' : 'OUTGOING';
//
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: accentColor.withOpacity(0.08),
//               blurRadius: 16,
//               offset: const Offset(0, 4),
//             ),
//           ],
//           border: Border.all(
//             color: accentColor.withOpacity(0.15),
//             width: 1,
//           ),
//         ),
//         child: Column(
//           children: [
//             // ─── Header strip ───────────────────────────────────────────
//             Container(
//               decoration: BoxDecoration(
//                 color: accentColor,
//                 borderRadius: const BorderRadius.vertical(
//                   top: Radius.circular(15),
//                 ),
//               ),
//               padding:
//               const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   // Document number
//                   Text(
//                     challan.documentNumber,
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.w700,
//                       fontSize: 14,
//                       letterSpacing: 0.5,
//                     ),
//                   ),
//                   // Badge
//                   Container(
//                     padding:
//                     const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.2),
//                       borderRadius: BorderRadius.circular(20),
//                       border:
//                       Border.all(color: Colors.white.withOpacity(0.4)),
//                     ),
//                     child: Text(
//                       badgeLabel,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 10,
//                         fontWeight: FontWeight.w600,
//                         letterSpacing: 1.2,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//             // ─── Body ───────────────────────────────────────────────────
//             Padding(
//               padding: const EdgeInsets.all(14),
//               child: Column(
//                 children: [
//                   _InfoRow(
//                     icon: Icons.celebration_outlined,
//                     label: 'Exhibition',
//                     value: challan.exhibitionName,
//                     accentColor: accentColor,
//                   ),
//                   const SizedBox(height: 8),
//                   _InfoRow(
//                     icon: Icons.location_on_outlined,
//                     label: 'Venue',
//                     value: challan.exhibitionVenue,
//                     accentColor: accentColor,
//                   ),
//                   const SizedBox(height: 8),
//                   _InfoRow(
//                     icon: Icons.local_shipping_outlined,
//                     label: 'Transporter',
//                     value: challan.transporterName,
//                     accentColor: accentColor,
//                   ),
//                   const SizedBox(height: 8),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: _InfoRow(
//                           icon: Icons.directions_car_outlined,
//                           label: 'Vehicle',
//                           value: challan.vehicleNo,
//                           accentColor: accentColor,
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Expanded(
//                         child: _InfoRow(
//                           icon: Icons.inventory_2_outlined,
//                           label: 'Items',
//                           value: '${challan.items.length} type(s)',
//                           accentColor: accentColor,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 8),
//                   _InfoRow(
//                     icon: Icons.calendar_today_outlined,
//                     label: 'Date',
//                     value:
//                     '${challan.exhibitionDate} → ${challan.exhibitionEndDate}',
//                     accentColor: accentColor,
//                   ),
//                 ],
//               ),
//             ),
//
//             // ─── Footer ─────────────────────────────────────────────────
//             Container(
//               decoration: BoxDecoration(
//                 color: bgColor,
//                 borderRadius: const BorderRadius.vertical(
//                   bottom: Radius.circular(15),
//                 ),
//               ),
//               padding:
//               const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Row(
//                     children: [
//                       Icon(Icons.warehouse_outlined,
//                           size: 14, color: accentColor),
//                       const SizedBox(width: 4),
//                       Text(
//                         challan.fromWarehouseName,
//                         style: TextStyle(
//                           color: accentColor,
//                           fontSize: 12,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ],
//                   ),
//                   Row(
//                     children: [
//                       Text(
//                         'View PDF',
//                         style: TextStyle(
//                           color: accentColor,
//                           fontSize: 12,
//                           fontWeight: FontWeight.w700,
//                         ),
//                       ),
//                       const SizedBox(width: 4),
//                       Icon(Icons.arrow_forward_ios_rounded,
//                           size: 12, color: accentColor),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class _InfoRow extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final String value;
//   final Color accentColor;
//
//   const _InfoRow({
//     required this.icon,
//     required this.label,
//     required this.value,
//     required this.accentColor,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Icon(icon, size: 15, color: accentColor.withOpacity(0.7)),
//         const SizedBox(width: 6),
//         Expanded(
//           child: RichText(
//             text: TextSpan(
//               style: const TextStyle(fontSize: 12, color: Color(0xFF4A4A4A)),
//               children: [
//                 TextSpan(
//                   text: '$label: ',
//                   style: const TextStyle(
//                     fontWeight: FontWeight.w600,
//                     color: Color(0xFF222222),
//                   ),
//                 ),
//                 TextSpan(text: value),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:sem_group_new/features/auth/challan_list/challan_model.dart';
import 'package:sem_group_new/theme/app_colors.dart';

class ChallanCard extends StatelessWidget {
  final ChallanModel challan;
  final bool isIncoming;
  final VoidCallback onTap;

  const ChallanCard({
    super.key,
    required this.challan,
    required this.isIncoming,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // ✅ Unified color system
    final accentColor = AppColors.primary;
    final bgColor = AppColors.background;
    final badgeLabel = isIncoming ? 'INCOMING' : 'OUTGOING';

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: accentColor.withOpacity(0.08),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(
            color: accentColor.withOpacity(0.15),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            // ─── Header ───────────────────────────
            Container(
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(15),
                ),
              ),
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    challan.documentNumber,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      letterSpacing: 0.5,
                    ),
                  ),
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.4),
                      ),
                    ),
                    child: Text(
                      badgeLabel,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ─── Body ───────────────────────────
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  _InfoRow(
                    icon: Icons.celebration_outlined,
                    label: 'Exhibition',
                    value: challan.exhibitionName,
                    accentColor: accentColor,
                  ),
                  const SizedBox(height: 8),
                  _InfoRow(
                    icon: Icons.location_on_outlined,
                    label: 'Venue',
                    value: challan.exhibitionVenue,
                    accentColor: accentColor,
                  ),
                  const SizedBox(height: 8),
                  _InfoRow(
                    icon: Icons.local_shipping_outlined,
                    label: 'Transporter',
                    value: challan.transporterName,
                    accentColor: accentColor,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: _InfoRow(
                          icon: Icons.directions_car_outlined,
                          label: 'Vehicle',
                          value: challan.vehicleNo,
                          accentColor: accentColor,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _InfoRow(
                          icon: Icons.inventory_2_outlined,
                          label: 'Items',
                          value: '${challan.items.length} type(s)',
                          accentColor: accentColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  _InfoRow(
                    icon: Icons.calendar_today_outlined,
                    label: 'Date',
                    value:
                    '${challan.exhibitionDate} → ${challan.exhibitionEndDate}',
                    accentColor: accentColor,
                  ),
                ],
              ),
            ),

            // ─── Footer ───────────────────────────
            Container(
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(15),
                ),
              ),
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.warehouse_outlined,
                          size: 14, color: accentColor),
                      const SizedBox(width: 4),
                      Text(
                        challan.warehouseName,
                        style: TextStyle(
                          color: accentColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        'View PDF',
                        style: TextStyle(
                          color: accentColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(Icons.arrow_forward_ios_rounded,
                          size: 12, color: accentColor),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Info Row ───────────────────────────

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color accentColor;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 15, color: accentColor.withOpacity(0.7)),
        const SizedBox(width: 6),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
              children: [
                TextSpan(
                  text: '$label: ',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                TextSpan(
                  text: value,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}