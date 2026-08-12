// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/viewmodel/product_viewmodel.dart';
// import 'package:sem_group_new/shared/widgets/AppProductSheetWidget.dart';
//
// class ProductScreen extends ConsumerStatefulWidget {
//   final String warehouseId;
//   final String warehouseName;
//
//   const ProductScreen({
//     super.key,
//     required this.warehouseId,
//     required this.warehouseName,
//   });
//
//   @override
//   ConsumerState<ProductScreen> createState() => _ProductScreenState();
// }
//
// class _ProductScreenState extends ConsumerState<ProductScreen> {
//   @override
//   void initState() {
//     super.initState();
//     ref.read(productProvider.notifier)
//         .loadProducts(transportdocuments.warehouseId);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final products = ref.watch(productProvider);
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(transportdocuments.warehouseName),
//       ),
//       body: products.isEmpty
//           ? const Center(child: Text("No products found"))
//           : ListView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: products.length,
//         itemBuilder: (_, i) {
//           final p = products[i];
//           return Card(
//             child: ListTile(
//               title: Text(p.name),
//               subtitle: Text(
//                 "Category: ${p.category} | Qty: ${p.noOfItem}",
//               ),
//             ),
//           );
//         },
//       ),
//       floatingActionButton: FloatingActionButton(
//         child: const Icon(Icons.add),
//         onPressed: () {
//           showModalBottomSheet(
//             context: context,
//             isScrollControlled: true,
//             builder: (_) => AddProductSheet(
//               warehouseId: transportdocuments.warehouseId,
//             ),
//           );
//         },
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/view/product_detail_screen.dart' show ProductDetailScreen;
import 'package:sem_group_new/features/auth/viewmodel/category_viemodel.dart';
import 'package:sem_group_new/shared/widgets/AppProductSheetWidget.dart';
import 'package:sem_group_new/shared/widgets/app_dropdown.dart';
import 'package:sem_group_new/theme/app_colors.dart';
import '../viewmodel/product_viewmodel.dart';

class ProductScreen extends ConsumerStatefulWidget {
  final String warehouseId;
  final String warehouseName;

  const ProductScreen({
    super.key,
    required this.warehouseId,
    required this.warehouseName,
  });



  @override
  ConsumerState<ProductScreen> createState() => _ProductScreenState();
}

// class _ProductScreenState extends ConsumerState<ProductScreen> {

class _ProductScreenState extends ConsumerState<ProductScreen>
    with WidgetsBindingObserver {

  final searchController = TextEditingController();

  String selectedCategory = "All";



  @override

  Future<void> _loadProducts() async {
    await ref.read(productProvider.notifier).loadProducts(widget.warehouseId);
  }

  // void initState() {
  //   super.initState();
  //   ref.read(productProvider.notifier)
  //       .loadProducts(widget.warehouseId);
  // }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    Future.microtask(() async {
      await _loadProducts();

      await ref.read(categoryProvider.notifier).loadCategories();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _loadProducts();
    }
  }


  @override
  void dispose() {
    searchController.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final products = ref.watch(productProvider);

    final categoryState = ref.watch(categoryProvider);

    final categoryMap = {
      for (final c in categoryState.categories) c.id: c.category,
    };

    print(categoryMap);

    print("Selected Category: $selectedCategory");

    for (final p in products) {
      print("Product: ${p.name} | Category: ${p.category}");
    }

    // final categories = [
    //   "All",
    //   ...products.map((e) => e.category).toSet(),
    // ];

    final filteredProducts = products.where((product) {

      final search = searchController.text.toLowerCase();

      final categoryName =
      (categoryMap[product.category] ?? "").toLowerCase();

      final matchesSearch =
          product.name.toLowerCase().contains(search) ||
              categoryName.contains(search);
      // final matchesSearch = product.name
      //     .toLowerCase()
      //     .contains(searchController.text.toLowerCase());

      final matchesCategory =
          selectedCategory == "All" ||
              product.category == selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: Text(widget.warehouseName)),
      body: Column(
          children: [

      Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: searchController,
        onChanged: (_) {
          setState(() {});
        },
        decoration: InputDecoration(
          hintText: "Search Product",
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    ),

       Padding(
         padding: const EdgeInsets.symmetric(horizontal: 16),
        child: AppDropdown<String>(
             value: selectedCategory,
             label: "Category",
             prefixIcon: Icons.category_outlined,
             searchHint: "Search category...",

             items: [
               "All",
               ...categoryState.categories.map((category) => category.id),
             ],

             itemLabel: (id) => id == "All"
                 ? "All"
                 : categoryState.categories
                     .firstWhere((c) => c.id == id)
                     .category,

             onChanged: (value) {

               setState(() {

                 selectedCategory = value!;

               });

             },
           )
    ),

    const SizedBox(height: 10),
    Expanded(
      child: RefreshIndicator(
          onRefresh: _loadProducts,


        child: filteredProducts.isEmpty
              ? ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.6,
                child: const Center(
                  child: Text("No products found"),
                ),
              ),
            ],
          )
          // child: products.isEmpty
          //     ? const Center(child: Text("No products found"))
              : ListView.builder(
            padding: const EdgeInsets.fromLTRB(
              16,
              16,
              16,
              100, // Extra space for FloatingActionButton
            ),
          //  itemCount: products.length,
          itemCount: filteredProducts.length,
            itemBuilder: (_, i) {
           //   final p = products[i];
              final p = filteredProducts[i];
              // return Card(
              //   child: ListTile(
              //     title: Text(
              //       p.name,
              //       style: const TextStyle(fontWeight: FontWeight.w600),
              //     ),
              //     subtitle: Text(
              //       "${p.noOfItem} ${p.unit} • ${p.category}",
              //     ),
              //   ),
              // );

              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                     // builder: (_) => ProductDetailScreen(product: p),
                      builder: (_) => ProductDetailScreen(
                        product: p,
                        categoryName: categoryMap[p.category] ?? "Unknown",
                      ),

                    ),
                  );
                },
                child: Card(
                  elevation: 3,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        /// LEFT ICON
                        Container(
                          height: 48,
                          width: 48,
                          decoration: BoxDecoration(
                            color: AppColors.secondary.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.inventory_2,
                            color: AppColors.primary,
                          ),
                        ),

                        const SizedBox(width: 12),

                        /// TEXT INFO
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                p.name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "${p.noOfItem} ${p.unit} • ${categoryMap[p.category] ?? "Unknown"}",
                              )
                              // Text(
                              //   "${p.noOfItem} ${p.unit} • ${p.category}",
                              //   style: const TextStyle(
                              //     fontSize: 13,
                              //     color: AppColors.textSecondary,
                              //   ),
                              // ),
                            ],
                          ),
                        ),

                        PopupMenuButton<String>(

                          onSelected: (value) {

                            if (value == "detail") {

                              Navigator.push(

                                context,

                                MaterialPageRoute(

                                  builder: (_) => ProductDetailScreen(
                                    product: p,
                                    categoryName: categoryMap[p.category] ?? "Unknown",
                                  ),

                                ),

                              );

                            }

                            if (value == "edit") {

                              showModalBottomSheet(

                                context: context,

                                isScrollControlled: true,

                                  builder: (_) => AddProductSheet(
                                    warehouseId: widget.warehouseId,
                                    product: p,
                                  )

                              );

                            }

                          },

                          itemBuilder: (_) => const [

                            PopupMenuItem(

                              value: "detail",

                              child: Row(

                                children: [

                                  Icon(Icons.visibility),

                                  SizedBox(width: 10),

                                  Text("View Details"),

                                ],

                              ),

                            ),

                            PopupMenuItem(

                              value: "edit",

                              child: Row(

                                children: [

                                  Icon(Icons.edit),

                                  SizedBox(width: 10),

                                  Text("Edit Product"),

                                ],

                              ),

                            ),

                          ],

                        )
                      ],
                    ),
                  ),

                ),

              );


            },

          ),
        ),
    ),]),


      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => AddProductSheet(
              warehouseId: widget.warehouseId,
             // product: p,
            ),
          );
        },
      ),
    );
  }
}
