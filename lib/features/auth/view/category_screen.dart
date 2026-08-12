// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/viewmodel/category_viemodel.dart';
// import 'package:sem_group_new/shared/widgets/category_formsheet.dart';
// import 'package:sem_group_new/shared/widgets/category_tile.dart';
//
// class CategoryScreen extends ConsumerStatefulWidget {
//   const CategoryScreen({super.key});
//
//   @override
//   ConsumerState<CategoryScreen> createState() => _CategoryScreenState();
// }
//
// class _CategoryScreenState extends ConsumerState<CategoryScreen> {
//   @override
//   void initState() {
//     super.initState();
//     Future.microtask(
//           () => ref.read(categoryProvider.notifier).loadCategories(),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final categories = ref.watch(categoryProvider);
//
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//       appBar: AppBar(title: const Text("Categories")),
//
//       body: categories.isEmpty
//           ? const Center(child: Text("No categories found"))
//           : ListView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: categories.length,
//         itemBuilder: (context, index) {
//           return CategoryTile(
//             category: categories[index],
//           );
//         },
//       ),
//
//       floatingActionButton: FloatingActionButton(
//         child: const Icon(Icons.add),
//         onPressed: () {
//           showModalBottomSheet(
//             context: context,
//             isScrollControlled: true,
//             shape: const RoundedRectangleBorder(
//               borderRadius:
//               BorderRadius.vertical(top: Radius.circular(20)),
//             ),
//             builder: (_) => CategoryFormSheet(),
//           );
//         },
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/viewmodel/category_viemodel.dart';
import 'package:sem_group_new/shared/widgets/category_formsheet.dart';
import 'package:sem_group_new/shared/widgets/category_tile.dart';

class CategoryScreen extends ConsumerStatefulWidget {
  const CategoryScreen({super.key});

  @override
  ConsumerState<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends ConsumerState<CategoryScreen> with WidgetsBindingObserver {

// class _CategoryScreenState extends ConsumerState<CategoryScreen> {
//   @override
//   void initState() {
//     super.initState();
//
//     Future.microtask(
//           () => ref.read(categoryProvider.notifier).loadCategories(),
//     );
//   }


  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    Future.microtask(() {
      ref.read(categoryProvider.notifier).loadCategories();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.read(categoryProvider.notifier).loadCategories();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(categoryProvider);

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(title: const Text("Categories")),

      body: state.loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
        onRefresh: () async {
          await ref.read(categoryProvider.notifier).loadCategories();
        },
        child: state.categories.isEmpty
            ? ListView(
          children: const [
            SizedBox(height: 300),
            Center(
              child: Text("No categories found"),
            ),
          ],
        )
            : ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: state.categories.length,
          itemBuilder: (context, index) {
            return CategoryTile(
              category: state.categories[index],
            );
          },
        ),
      ),

      // body: state.loading
      //     ? const Center(child: CircularProgressIndicator())
      //     : state.categories.isEmpty
      //     ? const Center(child: Text("No categories found"))
      //     : ListView.builder(
      //   padding: const EdgeInsets.all(16),
      //   itemCount: state.categories.length,
      //   itemBuilder: (context, index) {
      //     return CategoryTile(
      //       category: state.categories[index],
      //     );
      //   },
      // ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius:
              BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (_) => CategoryFormSheet(),
          );
        },
      ),
    );
  }
}