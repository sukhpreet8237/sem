import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/auth/repository/search_repository.dart';

final searchProvider = StateNotifierProvider<
    SearchNotifier,
    AsyncValue<List<dynamic>>>(
      (ref) => SearchNotifier(),
);

class SearchNotifier extends StateNotifier<AsyncValue<List<dynamic>>> {

  SearchNotifier() : super(const AsyncData([]));

  final SearchRepository repo = SearchRepository();

  Future<void> search({
    required String endpoint,
    required String keyword,
  }) async {

    state = const AsyncLoading();

    try {

      final data = await repo.search(
        endpoint: endpoint,
        keyword: keyword,
      );

      state = AsyncData(data);

    } catch (e, s) {

      state = AsyncError(e, s);

    }
  }

  void clear() {
    state = const AsyncData([]);
  }
}