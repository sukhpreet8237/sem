import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
import 'package:sem_group_new/features/auth/repository/exhibition__repository.dart';
import 'package:sem_group_new/utils/app_toast.dart';

final exhibitionDetailProvider =
FutureProvider.family<Exhibition, String>((ref, id) async {
  final repo = ExhibitionRepository();
  return repo.getSingle(id);
});


final exhibitionProvider = StateNotifierProvider<ExhibitionViewModel, List<Exhibition>> (
            (ref) => ExhibitionViewModel(ExhibitionRepository()),
        );

class ExhibitionViewModel extends StateNotifier<List<Exhibition>> {

  final ExhibitionRepository repo;
  List<Exhibition> _all = [];

 // ExhibitionViewModel(this.repo) : super([]);

  ExhibitionViewModel(this.repo) : super([]) {
    load(); // ✅ AUTO LOAD HERE
  }

  Future<void> load() async {
    try {
      _all = await repo.getExhibitions();
      state = _all;
    } catch (_) {
      AppToast.error("Failed to load exhibitions");
    }
  }

  void search(String query) {
    if (query.isEmpty) {
      state = _all;
    } else {
      state = _all.where((e) =>
      e.name.toLowerCase().contains(query.toLowerCase())).toList();
    }
  }

  Future<void> add(Map<String, dynamic> body) async {
    await repo.addExhibtion(body);
    AppToast.success("Exhibition created");
    load();
  }

  Future<void> update(String id, Map<String, dynamic> body) async {
    await repo.updateExhibition(id, body);
    AppToast.success("Exhibition updated");
    load();
  }

  Future<void> delete(String id) async {
    await repo.deleteExhibition(id);
    AppToast.success("Exhibition deleted");
    load();
  }
}


