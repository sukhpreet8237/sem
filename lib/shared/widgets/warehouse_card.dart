import 'package:flutter/material.dart';
import 'package:sem_group_new/features/auth/model/warehouse_model.dart';
import 'package:sem_group_new/features/auth/view/productlistscreen.dart';
import 'package:sem_group_new/features/auth/view/warehouse_history_screen.dart';
import 'package:sem_group_new/shared/widgets/warehouse_formsheet.dart';

class WarehouseCard extends StatelessWidget {
  final Warehouse warehouse;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const WarehouseCard({
    super.key,
    required this.warehouse,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return
      // onTap: () {
      //   Navigator.push(
      //     context,
      //     MaterialPageRoute(
      //       builder: (_) => ProductScreen(
      //         warehouseId: warehouse.id,
      //         warehouseName: warehouse.name,
      //       ),
      //     ),
      //   );
      // },
       Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            /// Top colored banner
            Container(
              height: 6,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                gradient: LinearGradient(
                  colors: [
                    _cardColor(warehouse.warehouseNo),
                    _cardColor(warehouse.warehouseNo).withOpacity(0.5),
                  ],
                ),
              ),
            ),

            // Padding(
            //   padding: const EdgeInsets.all(16),
            //   child:
            //
            //   // Row(
            //   //   crossAxisAlignment: CrossAxisAlignment.start,
            //   //   children: [
            //   //     /// Icon badge
            //   //     Container(
            //   //       width: 52,
            //   //       height: 52,
            //   //       decoration: BoxDecoration(
            //   //         color: _cardColor(warehouse.warehouseNo).withOpacity(0.12),
            //   //         borderRadius: BorderRadius.circular(14),
            //   //       ),
            //   //       child: Center(
            //   //         child: Icon(
            //   //           Icons.warehouse_rounded,
            //   //           color: _cardColor(warehouse.warehouseNo),
            //   //           size: 28,
            //   //         ),
            //   //       ),
            //   //     ),
            //   //
            //   //     const SizedBox(width: 14),
            //   //
            //   //     /// Info
            //   //     Expanded(
            //   //       child: Column(
            //   //         crossAxisAlignment: CrossAxisAlignment.start,
            //   //         children: [
            //   //           Row(
            //   //             children: [
            //   //               Expanded(
            //   //                 child: Text(
            //   //                   warehouse.name,
            //   //                   style: const TextStyle(
            //   //                     fontWeight: FontWeight.w700,
            //   //                     fontSize: 16,
            //   //                     color: Color(0xFF1A1A2E),
            //   //                     letterSpacing: -0.3,
            //   //                   ),
            //   //                 ),
            //   //               ),
            //   //               Container(
            //   //                 padding: const EdgeInsets.symmetric(
            //   //                     horizontal: 10, vertical: 4),
            //   //                 decoration: BoxDecoration(
            //   //                   color: _cardColor(warehouse.warehouseNo)
            //   //                       .withOpacity(0.1),
            //   //                   borderRadius: BorderRadius.circular(20),
            //   //                 ),
            //   //                 child: Text(
            //   //                   "#${warehouse.warehouseNo}",
            //   //                   style: TextStyle(
            //   //                     fontSize: 12,
            //   //                     fontWeight: FontWeight.w700,
            //   //                     color: _cardColor(warehouse.warehouseNo),
            //   //                   ),
            //   //                 ),
            //   //               ),
            //   //             ],
            //   //           ),
            //   //
            //   //           const SizedBox(height: 8),
            //   //
            //   //           _infoRow(
            //   //             Icons.location_on_rounded,
            //   //             "${warehouse.city}, ${warehouse.state}, ${warehouse.country}",
            //   //           ),
            //   //           const SizedBox(height: 4),
            //   //           _infoRow(
            //   //             Icons.home_work_rounded,
            //   //             warehouse.address,
            //   //           ),
            //   //         ],
            //   //       ),
            //   //     ),
            //   //   ],
            //   // ),
            //
            //   Row(
            //     children: [
            //       Expanded(
            //         child: Text(
            //           warehouse.name,
            //           style: const TextStyle(
            //             fontWeight: FontWeight.w700,
            //             fontSize: 16,
            //             color: Color(0xFF1A1A2E),
            //           ),
            //         ),
            //       ),
            //
            //       Container(
            //         padding: const EdgeInsets.symmetric(
            //           horizontal: 10,
            //           vertical: 4,
            //         ),
            //         decoration: BoxDecoration(
            //           color: _cardColor(warehouse.warehouseNo).withOpacity(0.1),
            //           borderRadius: BorderRadius.circular(20),
            //         ),
            //         child: Text(
            //           "#${warehouse.warehouseNo}",
            //           style: TextStyle(
            //             fontSize: 12,
            //             fontWeight: FontWeight.w700,
            //             color: _cardColor(warehouse.warehouseNo),
            //           ),
            //         ),
            //       ),
            //
            //       PopupMenuButton<String>(
            //         icon: const Icon(Icons.more_vert),
            //
            //         onSelected: (value) {
            //           if (value == "edit") {
            //             onEdit?.call();
            //           } else if (value == "delete") {
            //             onDelete?.call();
            //           }
            //         },
            //
            //         itemBuilder: (_) => [
            //           const PopupMenuItem(
            //             value: "edit",
            //             child: Row(
            //               children: [
            //                 Icon(Icons.edit, size: 20),
            //                 SizedBox(width: 10),
            //                 Text("Edit Warehouse"),
            //               ],
            //             ),
            //           ),
            //
            //           const PopupMenuItem(
            //             value: "delete",
            //             child: Row(
            //               children: [
            //                 Icon(
            //                   Icons.delete,
            //                   color: Colors.red,
            //                   size: 20,
            //                 ),
            //                 SizedBox(width: 10),
            //                 Text(
            //                   "Delete Warehouse",
            //                   style: TextStyle(color: Colors.red),
            //                 ),
            //               ],
            //             ),
            //           ),
            //         ],
            //       ),
            //     ],
            //   ),
            //
            //    SizedBox(height: 8),
            //
            //             _infoRow(
            //               Icons.location_on_rounded,
            //               "${warehouse.city}, ${warehouse.state}, ${warehouse.country}",
            //             ),
            //             const SizedBox(height: 4),
            //             _infoRow(
            //               Icons.home_work_rounded,
            //               warehouse.address,
            //             ),
            //
            // ),


            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          warehouse.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                            color: Color(0xFF1A1A2E),
                          ),
                        ),
                      ),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: _cardColor(warehouse.warehouseNo).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "#${warehouse.warehouseNo}",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: _cardColor(warehouse.warehouseNo),
                          ),
                        ),
                      ),

                      PopupMenuButton<String>(
                        icon: const Icon(Icons.more_vert),
                        onSelected: (value) {
                          if (value == "edit") {
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              builder: (_) => WarehouseFormSheet(
                                warehouse: warehouse,
                              ),
                            );
                          } else if (value == "delete") {
                            onDelete?.call();
                          }
                        },
                        itemBuilder: (_) => const [
                          PopupMenuItem(
                            value: "edit",
                            child: Row(
                              children: [
                                Icon(Icons.edit, size: 20),
                                SizedBox(width: 10),
                                Text("Edit Warehouse"),
                              ],
                            ),
                          ),
                          PopupMenuItem(
                            value: "delete",
                            child: Row(
                              children: [
                                Icon(Icons.delete, color: Colors.red, size: 20),
                                SizedBox(width: 10),
                                Text(
                                  "Delete Warehouse",
                                  style: TextStyle(color: Colors.red),
                                ),
                              ],
                            ),
                          ),
                        ],
                      )
                    ],
                  ),

                  const SizedBox(height: 8),

                  _infoRow(
                    Icons.location_on_rounded,
                    "${warehouse.city}, ${warehouse.state}, ${warehouse.country}",
                  ),

                  const SizedBox(height: 4),

                  _infoRow(
                    Icons.home_work_rounded,
                    warehouse.address,
                  ),
                ],
              ),
            ),

            /// Footer
            // Container(
            //   decoration: BoxDecoration(
            //     color: Colors.grey.shade50,
            //     borderRadius:
            //     const BorderRadius.vertical(bottom: Radius.circular(20)),
            //   ),
            //   padding:
            //   const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            //   child: Row(
            //     children: [
            //       Icon(Icons.inventory_2_rounded,
            //           size: 14, color: Colors.grey.shade500),
            //       const SizedBox(width: 6),
            //       Text(
            //         "Tap to view products",
            //         style: TextStyle(
            //           fontSize: 12,
            //           color: Colors.grey.shade500,
            //           fontWeight: FontWeight.w500,
            //         ),
            //       ),
            //       const Spacer(),
            //       Icon(Icons.arrow_forward_ios_rounded,
            //           size: 12, color: Colors.grey.shade400),
            //     ],
            //   ),
            // ),


            Container(
              padding: const EdgeInsets.all(16),

              child: Row(

                children: [

                  Expanded(
                    child: ElevatedButton.icon(

                      icon: const Icon(Icons.inventory_2),

                      label: const Text("Products"),

                      onPressed: () {

                        Navigator.push(

                          context,

                          MaterialPageRoute(

                            builder: (_) => ProductScreen(

                              warehouseId: warehouse.id,

                              warehouseName: warehouse.name,

                            ),

                          ),

                        );

                      },

                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: OutlinedButton.icon(

                      icon: const Icon(Icons.history),

                      label: const Text("History"),

                      onPressed: () {

                        Navigator.push(

                          context,

                          MaterialPageRoute(

                            builder: (_) => WarehouseHistoryScreen(

                              warehouseId: warehouse.id,

                              warehouseName: warehouse.name,

                            ),

                          ),

                        );

                      },

                    ),
                  ),

                ],

              ),

            )

      //      SizedBox(height: 20,)
          ],
        ),


       );}

  Widget _infoRow(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 13, color: Colors.grey.shade400),
        const SizedBox(width: 5),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade600,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }

  Color _cardColor(int no) {
    final colors = [
      // const Color(0xFF6C63FF),
      // const Color(0xFF00B4D8),
      // const Color(0xFF2EC4B6),
      // const Color(0xFFFF6B6B),
      // const Color(0xFFFFB347),
      const Color(0xFF0D9488),
    ];
    return colors[no % colors.length];
  }
}



// import 'package:flutter/material.dart';
// import 'package:sem_group_new/features/auth/model/warehouse_model.dart';
// import 'package:sem_group_new/features/auth/view/productlistscreen.dart';
//
// class WarehouseCard extends StatelessWidget {
//   final Warehouse warehouse;
//
//   const WarehouseCard({super.key, required this.warehouse});
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: () {
//         Navigator.push(
//            context,
//           MaterialPageRoute(
//             builder: (_) => ProductScreen(
//               warehouseId: warehouse.id,
//               warehouseName: warehouse.name,
//             ),
//           ),
//         );
//       },
//
//       child:
//
//       Card(
//       margin: const EdgeInsets.only(bottom: 12),
//       child: Padding(
//         padding: const EdgeInsets.all(14),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               warehouse.name,
//               style: const TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: 16,
//               ),
//             ),
//             Text("No: ${warehouse.warehouseNo}"),
//             Text("${warehouse.city}, ${warehouse.state}"),
//             Text(warehouse.address),
//           ],
//         ),
//       ),
//       )
//     );
//   }
// }
