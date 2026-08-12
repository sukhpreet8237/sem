// import 'package:sem_group_new/network/api_client.dart';
//
// class CategoryRepository {
//   final ApiClient _api = ApiClient();
//
//   /// GET categories
//   Future<List<dynamic>> getCategories() async {
//     final res = await _api.get('/category');
//     return res['data'];
//   }
//
//   /// ADD category
//   Future<void> addCategory(String category) async {
//     await _api.post(
//       '/category',
//       {'category': category},
//     );
//   }
//
//   /// UPDATE category
//   Future<void> updateCategory(String id, String category) async {
//     await _api.put(
//       '/category/$id',
//       {'category': category},
//     );
//   }
//
//   /// DELETE category
//   Future<void> deleteCategory(String id) async {
//     await _api.delete('/category/$id');
//   }
// }


import 'package:sem_group_new/features/auth/model/category_model.dart';
import 'package:sem_group_new/network/api_client.dart';
import 'package:sem_group_new/network/api_endpoints.dart';

class CategoryRepository {
  final ApiClient _api = ApiClient();

  /// GET categories
  // Future<List<dynamic>> getCategories() async {
  //   final res = await _api.get(ApiEndpoints.category);
  //   return res?['data'];
  // }

  Future<List<Category>> getCategories() async {
    final res = await _api.get(ApiEndpoints.category);

    return (res?['data'] as List)
        .map((e) => Category.fromJson(e))
        .toList();
  }

  /// ADD category
  Future<void> addCategory(String category) async {
    await _api.post(
      ApiEndpoints.category,
      {'category': category},
      requireAuth: true,
    );
  }

  /// UPDATE category
  Future<void> updateCategory(String id, String category) async {
    await _api.put(
      ApiEndpoints.categoryById(id),
      {'category': category},
      requireAuth: true,
    );
  }

  /// DELETE category
  Future<void> deleteCategory(String id) async {
    await _api.delete(ApiEndpoints.categoryById(id,
    ),requireAuth: true,);
  }
}
