// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/viewmodel/warehouseviewmodel.dart';
// import 'package:sem_group_new/shared/widgets/warehouse_card.dart';
// import 'package:sem_group_new/shared/widgets/warehouse_formsheet.dart';
//
// class WarehouseScreen extends ConsumerStatefulWidget {
//   const WarehouseScreen({super.key});
//
//   @override
//   ConsumerState<WarehouseScreen> createState() => _WarehouseScreenState();
// }
//
// class _WarehouseScreenState extends ConsumerState<WarehouseScreen> {
//   final searchController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     final warehouses = ref.watch(warehouseProvider);
//
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//
//       /// ✅ CLEAN APP BAR
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: Colors.white,
//         surfaceTintColor: Colors.white,
//         title: const Text(
//           "Warehouses",
//           style: TextStyle(
//             color: Colors.black,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//         iconTheme: const IconThemeData(color: Colors.black),
//       ),
//
//       /// ✅ BODY WITH SEARCH BELOW APPBAR
//       body: Column(
//         children: [
//           /// 🔍 SEARCH BAR (PROPER UX)
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: TextField(
//               controller: searchController,
//               onChanged: (value) {
//                 ref.read(warehouseProvider.notifier).search(value);
//               },
//               decoration: InputDecoration(
//                 hintText: "Search warehouse",
//                 prefixIcon: const Icon(Icons.search),
//                 filled: true,
//                 fillColor: Colors.white,
//                 contentPadding: const EdgeInsets.symmetric(vertical: 14),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14),
//                   borderSide: BorderSide.none,
//                 ),
//               ),
//             ),
//           ),
//
//           /// 📦 LIST
//           Expanded(
//             child: warehouses.isEmpty
//                 ? const Center(
//               child: Text(
//                 "No warehouses found",
//                 style: TextStyle(color: Colors.grey),
//               ),
//             )
//                 : ListView.builder(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               itemCount: warehouses.length,
//               itemBuilder: (context, index) {
//                 return WarehouseCard(
//                   warehouse: warehouses[index],
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//
//       /// ➕ ADD BUTTON
//       floatingActionButton: FloatingActionButton(
//         child: const Icon(Icons.add),
//         onPressed: () {
//           showModalBottomSheet(
//             context: context,
//             isScrollControlled: true,
//             shape: const RoundedRectangleBorder(
//               borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//             ),
//             builder: (_) =>  WarehouseFormSheet(),
//           );
//         },
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/warehouse_model.dart';
import 'package:sem_group_new/features/auth/refreshdata/refreshablescreen.dart';
import 'package:sem_group_new/features/auth/view/category_screen.dart';
import 'package:sem_group_new/features/auth/viewmodel/category_viemodel.dart';
import 'package:sem_group_new/features/auth/viewmodel/search_viewmodel.dart';
import 'package:sem_group_new/features/auth/viewmodel/warehouseviewmodel.dart';
import 'package:sem_group_new/network/api_endpoints.dart';
import 'package:sem_group_new/shared/widgets/confirmation_dialoge.dart';
import 'package:sem_group_new/shared/widgets/delete_confirm_dialogbox.dart';
import 'package:sem_group_new/shared/widgets/warehouse_card.dart';
import 'package:sem_group_new/shared/widgets/warehouse_formsheet.dart';

class WarehouseScreen extends ConsumerStatefulWidget {
  const WarehouseScreen({super.key});

  @override
  ConsumerState<WarehouseScreen> createState() => _WarehouseScreenState();
}

// class _WarehouseScreenState extends ConsumerState<WarehouseScreen> {

class _WarehouseScreenState extends ConsumerState<WarehouseScreen>
    with WidgetsBindingObserver {

  final searchController = TextEditingController();

  //
  // @override
  // Future<void> refreshData() async {
  //   await ref.read(warehouseProvider.notifier).fetchWarehouses();
  // }


  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    Future.microtask(() {
      ref.read(warehouseProvider.notifier).fetchWarehouses();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.read(warehouseProvider.notifier).fetchWarehouses();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
 //   final warehouses = ref.watch(warehouseProvider);

    final warehouses = ref.watch(warehouseProvider);

    final searchState = ref.watch(searchProvider);

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      /// ✅ CLEAN APP BAR

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: const Text(
          "Warehouses",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        iconTheme: const IconThemeData(color: Colors.black),

        actions: [
          IconButton(
            icon: const Icon(Icons.category),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CategoryScreen(),
                ),
              );
            } ,
          ),
        ],
      ),


      // appBar: AppBar(
      //   elevation: 0,
      //   backgroundColor: Colors.white,
      //   surfaceTintColor: Colors.white,
      //   title: const Text(
      //     "Warehouses",
      //     style: TextStyle(
      //       color: Colors.black,
      //       fontWeight: FontWeight.w600,
      //     ),
      //   ),
      //   iconTheme: const IconThemeData(color: Colors.black),
      // ),

      /// ✅ BODY WITH SEARCH BELOW APPBAR
      body: Column(
        children: [
          /// 🔍 SEARCH BAR (PROPER UX)
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: searchController,

              onChanged: (value) {

                if (value.trim().isEmpty) {

                  ref.read(searchProvider.notifier).clear();

                  setState(() {});

                  return;
                }

                setState(() {});

                ref.read(searchProvider.notifier).search(
                  endpoint: ApiEndpoints.searchWarehouse,
                  keyword: value,
                );
              },

              // onChanged: (value) {
              //   ref.read(warehouseProvider.notifier).search(value);
              // },
              decoration: InputDecoration(
                hintText: "Search warehouse",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          /// 📦 LIST

          Expanded(
            child: searchController.text.isEmpty
                ? RefreshIndicator(
              onRefresh: () async {
                await ref.read(warehouseProvider.notifier).fetchWarehouses();
              },
                  child: ListView.builder(
                    padding: EdgeInsets.only(
                  left: 16,
                  right: 16,
                  bottom: MediaQuery.of(context).padding.bottom + 30,
                                ),
                                itemCount: warehouses.length,
                                itemBuilder: (_, index) {
                  return WarehouseCard(
                    warehouse: warehouses[index],
                  
                    onEdit: () {
                      // Edit API implementation later
                    },
                  
                    onDelete: () async {
                      final confirm = await showDeleteDialog(context);
                  
                      if (confirm != true) return;
                  
                      final success = await ref
                          .read(warehouseProvider.notifier)
                          .deleteWarehouse(warehouses[index].id);
                  
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            success
                                ? "Warehouse deleted successfully"
                                : "Failed to delete warehouse",
                          ),
                        ),
                      );
                    },
                  );
                  //   WarehouseCard(
                  //   warehouse: warehouses[index],
                  // );
                                },
                              ),
                )
                : searchState.when(
              loading: () => const Center(
                child: CircularProgressIndicator(),
              ),

              error: (e, _) => Center(
                child: Text(e.toString()),
              ),

              data: (data) {
                if (data.isEmpty) {
                  return const Center(
                    child: Text("No warehouse found"),
                  );
                }

                final result = data
                    .map((e) => Warehouse.fromJson(e))
                    .toList();

                return RefreshIndicator(
                  onRefresh: () async {
                    ref.read(searchProvider.notifier).search(
                      endpoint: ApiEndpoints.searchWarehouse,
                      keyword: searchController.text,
                    );
                  },
                  child: ListView.builder(
                  padding: EdgeInsets.only(
                    left: 16,
                    right: 16,
                    bottom:
                    MediaQuery.of(context).padding.bottom + 30,
                  ),
                  itemCount: result.length,
                  itemBuilder: (_, index) {
                    return WarehouseCard(
                      warehouse: result[index],
                    );
                  },
                  ),
                );
              },
            ),
          )

          // Expanded(
          //   child: warehouses.isEmpty
          //       ? const Center(
          //     child: Text(
          //       "No warehouses found",
          //       style: TextStyle(color: Colors.grey),
          //     ),
          //   )
          //       : ListView.builder(
          //     padding: const EdgeInsets.symmetric(horizontal: 16),
          //     itemCount: warehouses.length,
          //     itemBuilder: (context, index) {
          //       return WarehouseCard(
          //         warehouse: warehouses[index],
          //       );
          //     },
          //   ),
          // ),
        //  SizedBox(height:20,)
        ],
      ),

      /// ➕ ADD BUTTON
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (_) =>  WarehouseFormSheet(),
          );
        },
      ),
    );
  }
}



