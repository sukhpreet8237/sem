import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../model/transporter_model.dart';
import '../repository/transporter_repository.dart';

final transporterRepositoryProvider =
Provider<TransporterRepository>((ref) {
  return TransporterRepository();
});

final transporterListProvider =
StateNotifierProvider<TransporterNotifier,
    AsyncValue<List<TransporterModel>>>(
      (ref) => TransporterNotifier(ref),
);

final transporterDetailProvider =
FutureProvider.family<TransporterModel, String>((ref, id) {
  return ref.read(transporterRepositoryProvider).getDetail(id);
});

class TransporterNotifier
    extends StateNotifier<AsyncValue<List<TransporterModel>>> {

  TransporterNotifier(this.ref)
      : super(const AsyncLoading()) {
    load();
  }

  final Ref ref;

  Future<void> load() async {
    try {
      final data =
      await ref.read(transporterRepositoryProvider).getTransporters();
      state = AsyncData(data);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> add(Map<String, dynamic> body) async {
    await ref.read(transporterRepositoryProvider).create(body);
    await load();
  }

  Future<void> update(String id, Map<String, dynamic> body) async {
    await ref.read(transporterRepositoryProvider).update(id, body);
    await load();
  }

  Future<void> delete(String id) async {
    await ref.read(transporterRepositoryProvider).delete(id);
    state.whenData((list) {
      state = AsyncData(list.where((e) => e.id != id).toList());
    });
  }
}
