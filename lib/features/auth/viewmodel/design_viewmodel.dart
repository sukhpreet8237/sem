
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../model/design_model.dart';
import '../repository/design_repository.dart';

/// LIST PROVIDER
final clientDesignProvider =
StateNotifierProvider.family<DesignNotifier,
    AsyncValue<List<Design>>, String>(
      (ref, clientId) => DesignNotifier(clientId),
);

/// DETAIL PROVIDER
final designDetailProvider =
FutureProvider.family<Design, String>((ref, designId) {
  final repo = DesignRepository();
  return repo.getDesignDetail(designId);
});


/// NOTIFIER
class DesignNotifier extends StateNotifier<AsyncValue<List<Design>>> {
  DesignNotifier(this.clientId) : super(const AsyncLoading()) {
    load();
  }

  final String clientId;
  final repo = DesignRepository();

  Future<void> load() async {
    try {
      final data = await repo.getClientDesigns(clientId);
      state = AsyncData(data);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> add(int optionNo, String remarks) async {
    await repo.addDesign(
      clientId: clientId,
      optionNo: optionNo,
      remarks: remarks,
    );
    load();
  }

  Future<void> delete(String designId) async {
    await repo.deleteDesign(designId);
    state.whenData((list) {
      state = AsyncData(
        list.where((d) => d.id != designId).toList(),
      );
    });
  }


  Future<void> update(
      String designId,
      int optionNo,
      String remarks,
      ) async {
    await repo.updateDesign(
      designId: designId,
      optionNo: optionNo,
      remarks: remarks,
    );
    load();
  }


  Future<void> markFinal(String designId) async {
    await repo.markFinal(designId);
    load();
  }
}


