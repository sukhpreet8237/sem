// import 'package:flutter/material.dart';
// import 'package:sem_group_new/features/auth/returntransportdocuments/incoming_document_screen.dart';
// import 'package:sem_group_new/features/auth/transportdocuments/outgoing_form_screen.dart';
// import 'package:sem_group_new/features/auth/view/client_dashboard_screen.dart';
// import 'package:sem_group_new/features/auth/view/client_list_screen_from_dashboard.dart';
// import 'package:sem_group_new/features/auth/view/exhibition_list_screen.dart';
// import 'package:sem_group_new/features/auth/view/labour_liat_screen.dart';
// import 'package:sem_group_new/features/auth/view/transport_letter_screen.dart';
// import 'package:sem_group_new/features/auth/view/transporter_list_screen.dart';
// import 'package:sem_group_new/features/auth/view/vendor_Screen.dart';
// import 'package:sem_group_new/features/auth/view/warehousescreen.dart';
// import 'package:sem_group_new/shared/widgets/dashboardcard.dart';
// import 'package:sem_group_new/shared/widgets/header_gradient_logo.dart';
// import 'package:sem_group_new/theme/app_colors.dart';
// import '../../../shared/widgets/dashboard_item.dart';
//
//
// String appTitle = "My App"; // 🌍 global scope
//
// class DashboardScreen extends StatelessWidget {
//   const DashboardScreen({super.key});
//
//   static final List<DashboardItem> items = [
//     DashboardItem("Stock", Icons.inventory_2_outlined),
//     DashboardItem("Labour", Icons.groups_2_outlined),
//     DashboardItem("Exhibitions", Icons.event_available_outlined),
//     DashboardItem("Vendor", Icons.storefront_outlined),
//     DashboardItem("Transport", Icons.local_shipping_outlined),
//     DashboardItem("Client", Icons.person_outline),
//     DashboardItem("Transaction", Icons.swap_horiz_outlined),
//     DashboardItem("Documents", Icons.description_outlined),
//     DashboardItem("Reports", Icons.bar_chart_outlined),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//
//     final crossAxisCount = width < 360
//         ? 2
//         : width < 600
//         ? 3
//         : 4;
//
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       body: Column(
//         children: [
//           const DashboardHeader(),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: GridView.builder(
//                 physics: const BouncingScrollPhysics(),
//                 itemCount: items.length,
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: crossAxisCount,
//                   crossAxisSpacing: 16,
//                   mainAxisSpacing: 16,
//                   childAspectRatio: 0.9,
//                 ),
//                 itemBuilder: (context, index) {
//                   return DashboardCard(
//                     item: items[index],
//
//                     onTap: () {
//                       if (items[index].title == "Stock") {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (_) => WarehouseScreen()),
//                         );
//                       }
//                       if (items[index].title == "Vendor") {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (_) => const VendorScreen()),
//                         );
//                       }
//
//
//                       if (items[index].title == "Exhibitions") {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => const ExhibitionListScreen(),
//                           ),
//                         );
//                       }
//
//
//                       if (items[index].title == "Client") {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => const ClientListScreen(),
//                           ),
//                         );
//                       }
//
//                       if (items[index].title == "Transport") {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => const TransporterListScreen(),
//                           ),
//                         );
//                       }
//                       if (items[index].title == "Documents") {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => const OutgoingFormScreen(),
//                           ),
//                         );
//                       }
//
//                       if (items[index].title == "Reports") {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => const IncomingDocumentScreen(),
//                           ),
//                         );
//                       }
//
//                       if (items[index].title == "Labour") {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => const LabourListScreen(),
//                           ),
//                         );
//                       }
//                     },
//
//                     // onTap: () {
//                     //   debugPrint("${items[index].title} tapped");
//                     // },
//                   );
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }





// ============================================================
// 📁 lib/features/auth/view/dashboard_screen.dart
//
// ✅ ORIGINAL DESIGN FULLY PRESERVED
// ✅ Only _handleTap() logic added — nothing else changed
// ✅ DashboardCard widget is NOT modified — use your original one
// ============================================================










import 'package:flutter/material.dart';
import 'package:sem_group_new/features/auth/Employee/create_employee_screen.dart';
import 'package:sem_group_new/features/auth/Employee/employee_list_screen.dart';
import 'package:sem_group_new/features/Quotation/view/quotation_list_screen.dart';
import 'package:sem_group_new/features/auth/RoleBasedPermission/SessionManager.dart';
import 'package:sem_group_new/features/auth/RoleBasedPermission/role_permissions.dart';
import 'package:sem_group_new/features/auth/challan_list/challan_list_screen.dart';
import 'package:sem_group_new/features/auth/overallreporting/activity_screenn.dart';
import 'package:sem_group_new/features/auth/repository/auth_repository.dart';
import 'package:sem_group_new/features/auth/returntransportdocuments/incoming_document_screen.dart';
import 'package:sem_group_new/features/auth/sublabour/person_list_screen.dart';
import 'package:sem_group_new/features/auth/supervisor/supervisor_list_screen.dart';
import 'package:sem_group_new/features/auth/transactions/transaction_form_screen.dart';
import 'package:sem_group_new/features/auth/transportdocuments/outgoing_form_screen.dart';
import 'package:sem_group_new/features/auth/view/client_list_screen_from_dashboard.dart';
import 'package:sem_group_new/features/auth/view/exhibition_list_screen.dart';
import 'package:sem_group_new/features/auth/view/labour_liat_screen.dart';
import 'package:sem_group_new/features/auth/view/login_screen.dart';
import 'package:sem_group_new/features/auth/view/transporter_list_screen.dart';
import 'package:sem_group_new/features/auth/view/vendor_Screen.dart';
import 'package:sem_group_new/features/auth/view/warehousescreen.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/view/summary_dashboard_screen.dart';
import 'package:sem_group_new/shared/widgets/dashboardcard.dart';
import 'package:sem_group_new/shared/widgets/header_gradient_logo.dart';
import 'package:sem_group_new/theme/app_colors.dart';
import '../../../shared/widgets/dashboard_item.dart';

String appTitle = "My App";

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() =>
      _DashboardScreenState();
}

class _DashboardScreenState
    extends State<DashboardScreen> {
 // const DashboardScreen({super.key});

  static final List<DashboardItem> items = [
    DashboardItem("Stock", Icons.inventory_2_outlined),
    DashboardItem("Contractor", Icons.groups_2_outlined),
    DashboardItem("Supervisor", Icons.supervisor_account_outlined),
    DashboardItem("Exhibitions", Icons.event_available_outlined),
    DashboardItem("Vendor", Icons.storefront_outlined),
    DashboardItem("Transport", Icons.local_shipping_outlined),
    DashboardItem("Client", Icons.person_outline),
    DashboardItem("Transaction", Icons.swap_horiz_outlined),
    DashboardItem("Outgoing", Icons.description_outlined),
    DashboardItem("Incoming", Icons.description_outlined),
    DashboardItem("Reports", Icons.bar_chart_outlined),
    DashboardItem("Employe's", Icons.person_sharp),
    DashboardItem("Manpower", Icons.badge_outlined,),
    DashboardItem("Activity", Icons.history),
    DashboardItem("Quotation", Icons.request_quote_outlined),
  ];

  // ──────────────────────────────────────────────────────────
  // 🔐 ONLY THIS METHOD IS NEW — everything else is original
  // ──────────────────────────────────────────────────────────
  void _handleTap(BuildContext context, DashboardItem item) {
    final role = SessionManager.role; // "admin", "supervisor", "employee"
    final allowed = RolePermissions.canAccess(role, item.title);

    if (!allowed) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.lock_outline, color: Colors.white, size: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  "You are not authorised to access ${item.title}.",
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
          backgroundColor: Colors.red.shade700,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10)),
          margin: const EdgeInsets.all(16),
          duration: const Duration(seconds: 3),
        ),
      );
      return;
    }

    // ✅ Allowed — original navigation logic (unchanged)
    switch (item.title) {
      case "Stock":
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => WarehouseScreen()));
        break;
      case "Vendor":
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => const VendorScreen()));
        break;
      case "Exhibitions":
        Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ExhibitionListScreen()));
        break;
      case "Client":
        Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ClientListScreen()));
        break;
      case "Transport":
        Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const TransporterListScreen()));
        break;
      case "Outgoing":
        Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const OutgoingFormScreen()));
        break;
      case "Incoming":
        Navigator.push(
            context,
            MaterialPageRoute(builder: (_) =>  IncomingDocumentScreen()));
        break;
      case "Transaction":
        Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const TransactionFormScreen()));
        break;

      case "Reports":
        Navigator.push(
            context,MaterialPageRoute(builder: (_) =>  SummaryDashboardScreen()));
   // context,MaterialPageRoute(builder: (_) =>  ChallanScreen()));
           // MaterialPageRoute(builder: (_) =>  ChallanScreen()));
        break;
      case "Contractor":
        Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const LabourListScreen()));
        break;
      case "Supervisor":
        Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SupervisorListScreen()));
        break;
      case "Employe's":
        Navigator.push(
            context,
          //  MaterialPageRoute(builder: (_) => const CreateEmployeeScreen()));
            MaterialPageRoute(builder: (_) => const EmployeeListScreen()));
        break;
      case "Manpower":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
            const PersonListScreen(),
          ),
        );
        break;
      case "Activity":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const ActivityScreen(),
          ),
        );
        break;
      case "Quotation":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const QuotationListScreen(),
          ),
        );
        break;
    }
  }

  @override

  Future<void> _showLogoutDialog(BuildContext context) async {

    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Logout"),
        content: const Text(
          "Are you sure you want to logout?",
        ),
        actions: [

          TextButton(
            onPressed: () {
              Navigator.pop(context, false);
            },
            child: const Text("Cancel"),
          ),

          ElevatedButton(
            onPressed: () {
              Navigator.pop(context, true);
            },
            child: const Text("Logout"),
          ),

        ],
      ),
    );

    if (confirm != true) return;

    final success = await AuthRepository().logout();

    if (success) {

      SessionManager.clear();

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        ),
            (route) => false,
      );

    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Logout failed"),
        ),
      );

    }
  }
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    // ── ORIGINAL crossAxisCount logic — untouched ────────────
    final crossAxisCount = width < 360
        ? 2
        : width < 600
        ? 3
        : 4;

    return Scaffold(
      backgroundColor: AppColors.background,

      // appBar: AppBar(
      //   title: const Text("Dashboard"),
      //   actions: [
      //     PopupMenuButton<String>(
      //       icon: const Icon(Icons.more_vert),
      //       onSelected: (value) {
      //         if (value == "logout") {
      //           _showLogoutDialog(context);
      //         } else if (value == "delete") {
      //           _showDeleteAccountDialog(context);
      //         }
      //       },
      //       itemBuilder: (context) => const [
      //         PopupMenuItem(
      //           value: "logout",
      //           child: Row(
      //             children: [
      //               Icon(Icons.logout, color: Colors.orange),
      //               SizedBox(width: 10),
      //               Text("Logout"),
      //             ],
      //           ),
      //         ),
      //         PopupMenuItem(
      //           value: "delete",
      //           child: Row(
      //             children: [
      //               Icon(Icons.delete_forever, color: Colors.red),
      //               SizedBox(width: 10),
      //               Text("Delete Account"),
      //             ],
      //           ),
      //         ),
      //       ],
      //     ),
      //   ],
      // ),

      body: Column(
        children: [
          DashboardHeader(

            onLogout: () {
              _showLogoutDialog(context);
            },

            onDelete: () {
              _showDeleteAccountDialog(context);
            },

          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: items.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.9,
                ),
                itemBuilder: (context, index) {
                  return DashboardCard(
                    item: items[index],
                    // ✅ ONLY CHANGE: onTap now calls _handleTap
                    onTap: () => _handleTap(context, items[index]),
                  );
                },
              ),
            ),
          ),


        ],
      ),
    );
  }

  void _showDeleteAccountDialog(
      BuildContext context,
      ) {
    final passwordController = TextEditingController();

    bool obscure = true;

    showDialog(
      context: context,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(24),
              ),

              title: const Column(
                children: [
                  Icon(
                    Icons.warning_amber_rounded,
                    color: Colors.red,
                    size: 50,
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Delete Account",
                    textAlign: TextAlign.center,
                  ),
                ],
              ),

              content: Column(
                mainAxisSize:
                MainAxisSize.min,
                children: [

                  const Text(
                    "This action is permanent.\nAll your account data will be deleted.",
                    textAlign:
                    TextAlign.center,
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  TextField(
                    controller:
                    passwordController,

                    obscureText:
                    obscure,

                    decoration:
                    InputDecoration(
                      labelText:
                      "Enter Password",

                      border:
                      OutlineInputBorder(
                        borderRadius:
                        BorderRadius
                            .circular(
                          14,
                        ),
                      ),

                      suffixIcon:
                      IconButton(
                        icon: Icon(
                          obscure
                              ? Icons.visibility
                              : Icons
                              .visibility_off,
                        ),
                        onPressed: () {
                          setState(() {
                            obscure =
                            !obscure;
                          });
                        },
                      ),
                    ),
                  ),
                ],
              ),

              actions: [

                TextButton(
                  onPressed: () {
                    Navigator.pop(
                      context,
                    );
                  },
                  child:
                  const Text("Cancel"),
                ),

                ElevatedButton.icon(
                  style:
                  ElevatedButton
                      .styleFrom(
                    backgroundColor:
                    Colors.red,
                  ),

                  onPressed: () async {

                    final success =
                    await AuthRepository().deleteAccount(passwordController.text.trim(),
                    );

                    if (success) {

                      Navigator.pop(
                          context);

                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                          const LoginScreen(),
                        ),
                            (_) => false,
                      );
                    }
                  },

                  icon: const Icon(
                    Icons.delete,
                  ),

                  label: const Text(
                    "Delete",
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

}


