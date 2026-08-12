import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/supervisor/supervisor_viewmodal.dart';
import 'package:sem_group_new/features/auth/viewmodel/client_viemodel.dart';

import 'package:sem_group_new/features/auth/viewmodel/exhibition_viewmodel.dart';
import 'package:sem_group_new/features/auth/viewmodel/labour_viewmodel.dart';
import 'package:sem_group_new/features/auth/viewmodel/transporter_viewmodel.dart';
import 'package:sem_group_new/features/auth/viewmodel/vendor_viewmodel.dart';
import 'package:sem_group_new/features/auth/viewmodel/warehouseviewmodel.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/summary_viewmodel/transporter_summary_viewmodel.dart';

import 'package:sem_group_new/features/summary_dashboard_screen/view/ExhibitionSummaryScreen.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/view/client_summary_screen.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/view/labour_summary_screen.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/view/supervisor_summary_screen.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/view/transporter_summary_screen.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/view/vendor_summary_screen.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/view/warehouse_summary_screen.dart';

class SelectionScreen extends ConsumerWidget {
  final String title;

  const SelectionScreen({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (title == "Exhibition") {
      final exhibitions = ref.watch(exhibitionProvider);

      return Scaffold(
        appBar: AppBar(
          title: const Text("Select Exhibition"),
        ),
        body: exhibitions.isEmpty
            ? const Center(
          child: CircularProgressIndicator(),
        )
            : RefreshIndicator(
          onRefresh: () => ref.read(exhibitionProvider.notifier).load(),
          child: ListView.builder(
          itemCount: exhibitions.length,
          itemBuilder: (context, index) {
            final exhibition = exhibitions[index];

            return ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.festival),
              ),
              title: Text(exhibition.name),
              subtitle: Text(exhibition.city),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ExhibitionSummaryScreen(
                      exhibitionId: exhibition.id,
                    ),
                  ),
                );
              },
            );
          },
          ),
        ),
      );
    }

    if (title == "Warehouse") {
      final warehouses = ref.watch(warehouseProvider);

      return Scaffold(
        appBar: AppBar(
          title: const Text("Select Warehouse"),
        ),
        body: warehouses.isEmpty
            ? const Center(
          child: CircularProgressIndicator(),
        )
            : RefreshIndicator(
          onRefresh: () => ref.read(warehouseProvider.notifier).fetchWarehouses(),
          child: ListView.builder(
          itemCount: warehouses.length,
          itemBuilder: (context, index) {
            final warehouse = warehouses[index];

            return ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.warehouse),
              ),
              title: Text(warehouse.name),
              subtitle: Text(warehouse.city),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => WarehouseSummaryScreen(
                      warehouseId: warehouse.id,
                    ),
                  ),
                );
              },
            );
          },
          ),
        ),
      );
    }

    if (title == "Transporter") {
      final transporterState = ref.watch(
        transporterListProvider,
      );

      return Scaffold(
        appBar: AppBar(
          title: const Text("Select Transporter"),
        ),

        body: transporterState.when(

          // ==========================================
          // LOADING
          // ==========================================

          loading: () {
            return const Center(
              child: CircularProgressIndicator(),
            );
          },

          // ==========================================
          // ERROR
          // ==========================================

          error: (error, stackTrace) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 50,
                      color: Colors.red,
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      "Failed to load transporters",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      error.toString(),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 20),

                    ElevatedButton.icon(
                      onPressed: () {
                        ref
                            .read(
                          transporterListProvider.notifier,
                        )
                            .load();
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text("Retry"),
                    ),
                  ],
                ),
              ),
            );
          },

          // ==========================================
          // DATA
          // ==========================================

          data: (transporters) {

            // Empty transporter list
            if (transporters.isEmpty) {
              return const Center(
                child: Text(
                  "No transporters available",
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                await ref
                    .read(
                  transporterListProvider.notifier,
                )
                    .load();
              },

              child: ListView.separated(
                physics:
                const AlwaysScrollableScrollPhysics(),

                padding: const EdgeInsets.all(16),

                itemCount: transporters.length,

                separatorBuilder: (_, __) {
                  return const SizedBox(height: 8);
                },

                itemBuilder: (context, index) {
                  final transporter =
                  transporters[index];

                  return Card(
                    child: ListTile(
                      leading: const CircleAvatar(
                        child: Icon(
                          Icons.local_shipping,
                        ),
                      ),

                      // Transporter name
                      title: Text(
                        transporter.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      // Phone number
                      subtitle: Text(
                        transporter.phone,
                      ),

                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                      ),

                      // ==================================
                      // OPEN TRANSPORTER SUMMARY
                      // ==================================

                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                TransporterSummaryScreen(
                                  transporterId:
                                  transporter.id,
                                ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            );
          },
        ),
      );
    }
    // ============================================================
// SUPERVISOR
// ============================================================

    if (title == "Supervisor") {
      final supervisorsAsync = ref.watch(
        supervisorListProvider,
      );

      return Scaffold(
        appBar: AppBar(
          title: const Text(
            "Select Supervisor",
          ),
        ),

        body: supervisorsAsync.when(

          // =========================
          // LOADING
          // =========================

          loading: () {
            return const Center(
              child: CircularProgressIndicator(),
            );
          },

          // =========================
          // ERROR
          // =========================

          error: (error, stackTrace) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 50,
                      color: Colors.red,
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      "Failed to load supervisors",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      error.toString(),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          },

          // =========================
          // SUCCESS
          // =========================

          data: (supervisors) {

            if (supervisors.isEmpty) {
              return const Center(
                child: Text(
                  "No supervisors available",
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () => ref.read(supervisorListProvider.notifier).load(),
              child: ListView.separated(
              padding: const EdgeInsets.all(16),

              itemCount: supervisors.length,

              separatorBuilder: (_, __) {
                return const SizedBox(
                  height: 8,
                );
              },

              itemBuilder: (context, index) {

                final supervisor =
                supervisors[index];

                return Card(
                  child: ListTile(

                    leading: const CircleAvatar(
                      child: Icon(
                        Icons.supervisor_account,
                      ),
                    ),

                    title: Text(
                      supervisor.fullName,
                    ),

                    // Use the property that exists
                    // in your SupervisorModel.
                    subtitle: Text(
                      supervisor.mobileNumber
                          .toString(),
                    ),

                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                    ),

                    onTap: () {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              SupervisorSummaryScreen(
                                supervisorId:
                                supervisor.id,
                              ),
                        ),
                      );

                    },
                  ),
                );
              },
              ),
            );
          },
        ),
      );
    }

// ============================================================
// VENDOR
// ============================================================

    if (title == "Vendor") {
      final vendors = ref.watch(vendorProvider);

      return Scaffold(
        appBar: AppBar(
          title: const Text(
            "Select Vendor",
          ),
        ),

        body: vendors.isEmpty
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "No vendors loaded",
              ),

              const SizedBox(height: 16),

              ElevatedButton.icon(
                onPressed: () {
                  ref
                      .read(vendorProvider.notifier)
                      .loadVendors();
                },
                icon: const Icon(
                  Icons.refresh,
                ),
                label: const Text(
                  "Load Vendors",
                ),
              ),
            ],
          ),
        )
            : RefreshIndicator(
          onRefresh: () => ref.read(vendorProvider.notifier).loadVendors(),
          child: ListView.separated(
          padding: const EdgeInsets.all(16),

          itemCount: vendors.length,

          separatorBuilder: (_, __) {
            return const SizedBox(height: 8);
          },

          itemBuilder: (context, index) {
            final vendor = vendors[index];

            return Card(
              child: ListTile(
                leading: const CircleAvatar(
                  child: Icon(
                    Icons.store,
                  ),
                ),

                title: Text(
                  vendor.vendorName,
                ),

                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                ),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          VendorSummaryScreen(
                            vendorId: vendor.id,
                          ),
                    ),
                  );
                },
              ),
            );
          },
          ),
        ),
      );
    }

    // ============================================================
// CLIENT SELECTION
// ============================================================

    if (title == "Client") {
      final clientsAsync = ref.watch(clientProvider);

      return Scaffold(
        appBar: AppBar(
          title: const Text(
            "Select Client",
          ),
        ),

        body: clientsAsync.when(

          // =========================================================
          // LOADING
          // =========================================================

          loading: () {
            return const Center(
              child: CircularProgressIndicator(),
            );
          },

          // =========================================================
          // ERROR
          // =========================================================

          error: (error, stackTrace) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 50,
                      color: Colors.red,
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      "Failed to load clients",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      error.toString(),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          },

          // =========================================================
          // SUCCESS
          // =========================================================

          data: (clients) {
            if (clients.isEmpty) {
              return const Center(
                child: Text(
                  "No clients available",
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () => ref.read(clientProvider.notifier).load(),
              child: ListView.separated(
              padding: const EdgeInsets.all(16),

              itemCount: clients.length,

              separatorBuilder: (_, __) {
                return const SizedBox(
                  height: 8,
                );
              },

              itemBuilder: (context, index) {
                final client = clients[index];

                return Card(
                  child: ListTile(
                    // ===============================================
                    // ICON
                    // ===============================================

                    leading: const CircleAvatar(
                      child: Icon(
                        Icons.person,
                      ),
                    ),

                    // ===============================================
                    // CLIENT NAME
                    // ===============================================

                    title: Text(
                      client.clientName.isEmpty
                          ? "Unknown Client"
                          : client.clientName,
                    ),

                    // ===============================================
                    // CLIENT DETAILS
                    // ===============================================

                    subtitle: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [

                        if (client.companyName.isNotEmpty)
                          Text(
                            client.companyName,
                          ),

                        if (client.phone.isNotEmpty)
                          Text(
                            client.phone,
                          ),
                      ],
                    ),

                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                    ),

                    // ===============================================
                    // OPEN CLIENT SUMMARY
                    // ===============================================

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ClientSummaryScreen(
                                clientId: client.id,
                              ),
                        ),
                      );
                    },
                  ),
                );
              },
              ),
            );
          },
        ),
      );
    }

    // ============================================================
// LABOUR SELECTION
// ============================================================

    if (title == "Labour") {
      final laboursAsync = ref.watch(labourListProvider,);

      return Scaffold(
        appBar: AppBar(
          title: const Text(
            "Select Labour",
          ),
        ),

        body: laboursAsync.when(

          // =========================================================
          // LOADING
          // =========================================================

          loading: () {
            return const Center(
              child: CircularProgressIndicator(),
            );
          },

          // =========================================================
          // ERROR
          // =========================================================

          error: (error, stackTrace) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 50,
                      color: Colors.red,
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      "Failed to load labour",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      error.toString(),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 20),

                    ElevatedButton.icon(
                      onPressed: () {
                        ref
                            .read(
                          labourListProvider.notifier,
                        )
                            .loadLabours();
                      },
                      icon: const Icon(
                        Icons.refresh,
                      ),
                      label: const Text(
                        "Retry",
                      ),
                    ),
                  ],
                ),
              ),
            );
          },

          // =========================================================
          // SUCCESS
          // =========================================================

          data: (labours) {
            // Here labours is List<Labour>

            if (labours.isEmpty) {
              return RefreshIndicator(
                onRefresh: () async {
                  await ref
                      .read(
                    labourListProvider.notifier,
                  )
                      .loadLabours();
                },
                child: ListView(
                  physics:
                  const AlwaysScrollableScrollPhysics(),
                  children: const [
                    SizedBox(height: 200),

                    Center(
                      child: Text(
                        "No labour available",
                      ),
                    ),
                  ],
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                await ref
                    .read(
                  labourListProvider.notifier,
                )
                    .loadLabours();
              },

              child: ListView.separated(
                physics:
                const AlwaysScrollableScrollPhysics(),

                padding: const EdgeInsets.all(16),

                itemCount: labours.length,

                separatorBuilder: (_, __) {
                  return const SizedBox(
                    height: 8,
                  );
                },

                itemBuilder: (context, index) {
                  final labour = labours[index];

                  return Card(
                    child: ListTile(

                      // =============================================
                      // ICON
                      // =============================================

                      leading: const CircleAvatar(
                        child: Icon(
                          Icons.engineering,
                        ),
                      ),

                      // =============================================
                      // LABOUR NAME
                      // =============================================

                      title: Text(
                        labour.name.isEmpty
                            ? "Unknown Labour"
                            : labour.name,
                      ),

                      // =============================================
                      // DETAILS
                      // =============================================

                      subtitle: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          if (labour.phoneNumber
                              .toString()
                              .isNotEmpty)
                            Text(
                              labour.phoneNumber.toString(),
                            ),

                          if (labour.labourType.isNotEmpty)
                            Text(
                              labour.labourType,
                            ),
                        ],
                      ),

                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                      ),

                      // =============================================
                      // NAVIGATE TO LABOUR SUMMARY
                      // =============================================

                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                LabourSummaryScreen(
                                  labourId: labour.id,
                                ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            );
          },
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: const Center(
        child: Text("Coming Soon"),
      ),
    );
  }
}




//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/viewmodel/exhibition_viewmodel.dart';
// import 'package:sem_group_new/features/summary_dashboard_screen/view/ExhibitionSummaryScreen.dart';
//
// class SelectionScreen extends ConsumerWidget {
//   final String title;
//
//   const SelectionScreen({
//     super.key,
//     required this.title,
//   });
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     // If it's not Exhibition, keep placeholder
//     if (title != "Exhibition") {
//       return Scaffold(
//         appBar: AppBar(title: Text(title)),
//         body: const Center(
//           child: Text("Coming Soon"),
//         ),
//       );
//     }
//
//     final exhibitions = ref.watch(exhibitionProvider);
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Select Exhibition"),
//       ),
//       body: exhibitions.isEmpty
//           ? const Center(
//         child: CircularProgressIndicator(),
//       )
//           : ListView.builder(
//         itemCount: exhibitions.length,
//         itemBuilder: (context, index) {
//           final exhibition = exhibitions[index];
//
//           return ListTile(
//             leading: const CircleAvatar(
//               child: Icon(Icons.festival),
//             ),
//             title: Text(exhibition.name),
//             subtitle: Text(exhibition.city),
//             trailing: const Icon(Icons.arrow_forward_ios),
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => ExhibitionSummaryScreen(
//                     exhibitionId: exhibition.id,
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }