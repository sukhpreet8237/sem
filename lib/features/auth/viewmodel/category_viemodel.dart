// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_riverpod/legacy.dart';
// import 'package:sem_group_new/features/auth/repository/category_repository.dart';
// import 'package:sem_group_new/utils/app_toast.dart';
//
// final categoryProvider =
// StateNotifierProvider<CategoryViewModel, List<dynamic>>(
//       (ref) => CategoryViewModel(CategoryRepository()),
// );
//
// class CategoryViewModel extends StateNotifier<List<dynamic>> {
//   final CategoryRepository repo;
//
//   CategoryViewModel(this.repo) : super([]);
//
//   Future<void> loadCategories() async {
//     try {
//       state = await repo.getCategories();
//     } catch (_) {
//       AppToast.error("Failed to load categories");
//     }
//   }
//
//   Future<void> addCategory(String name) async {
//     if (name.trim().isEmpty) {
//       AppToast.info("Category name required");
//       return;
//     }
//
//     try {
//       await repo.addCategory(name);
//       AppToast.success("Category added");
//       loadCategories();
//     } catch (_) {
//       AppToast.error("Failed to add category");
//     }
//   }
//
//   Future<void> updateCategory(String id, String name) async {
//     if (name.trim().isEmpty) {
//       AppToast.info("Category name required");
//       return;
//     }
//
//     try {
//       await repo.updateCategory(id, name);
//       AppToast.success("Category updated");
//       loadCategories();
//     } catch (_) {
//       AppToast.error("Failed to update category");
//     }
//   }
//
//   Future<void> deleteCategory(String id) async {
//     try {
//       await repo.deleteCategory(id);
//       AppToast.success("Category deleted");
//       loadCategories();
//     } catch (_) {
//       AppToast.error("Failed to delete category");
//     }
//   }
// }



import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/auth/model/category_model.dart';
import 'package:sem_group_new/features/auth/refreshdata/refresh_manager.dart';
import 'package:sem_group_new/features/auth/refreshdata/refresh_module.dart';
import 'package:sem_group_new/features/auth/repository/category_repository.dart';
import 'package:sem_group_new/utils/app_toast.dart';

final categoryProvider =
StateNotifierProvider<CategoryViewModel, CategoryState>(
      (ref) => CategoryViewModel(CategoryRepository()),
);

class CategoryViewModel extends StateNotifier<CategoryState> {
  final CategoryRepository repo;

  CategoryViewModel(this.repo) : super(CategoryState());

  /// LOAD
  Future<void> loadCategories() async {
    try {
      state = state.copyWith(loading: true);

      final data = await repo.getCategories();

      state = state.copyWith(
        categories: data,
        loading: false,
      );
    } catch (_) {
      state = state.copyWith(loading: false);
      AppToast.error("Failed to load categories");
    }
  }

  /// ADD
  Future<void> addCategory(String name) async {
    if (name.trim().isEmpty) {
      AppToast.info("Category name required");
      return;
    }

    if (state.isSubmitting) return; // ✅ prevent double click

    try {
      state = state.copyWith(isSubmitting: true);

      await repo.addCategory(name);
      RefreshManager.notify(RefreshModule.category);
      AppToast.success("Category added");

      await loadCategories();
    } catch (_) {
      AppToast.error("Failed to add category");
    } finally {
      state = state.copyWith(isSubmitting: false);
    }
  }

  /// UPDATE
  Future<void> updateCategory(String id, String name) async {
    if (name.trim().isEmpty) {
      AppToast.info("Category name required");
      return;
    }

    if (state.isSubmitting) return;

    try {
      state = state.copyWith(isSubmitting: true);

      await repo.updateCategory(id, name);

      RefreshManager.notify(RefreshModule.category);

      AppToast.success("Category updated");

      await loadCategories();
    } catch (_) {
      AppToast.error("Failed to update category");
    } finally {
      state = state.copyWith(isSubmitting: false);
    }
  }

  /// DELETE
  Future<void> deleteCategory(String id) async {
    try {
      await repo.deleteCategory(id);

      RefreshManager.notify(RefreshModule.category);

      AppToast.success("Category deleted");
      await loadCategories();
    } catch (_) {
      AppToast.error("Failed to delete category");
    }
  }
}

class CategoryState {
 // final List<dynamic> categories;
  final List<Category> categories;
  final bool loading;
  final bool isSubmitting;

  CategoryState({
    this.categories = const [],
    this.loading = false,
    this.isSubmitting = false,
  });

  CategoryState copyWith({
  // List<dynamic>? categories,
    List<Category>? categories,
    bool? loading,
    bool? isSubmitting,
  }) {
    return CategoryState(
      categories: categories ?? this.categories,
      loading: loading ?? this.loading,
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }
}