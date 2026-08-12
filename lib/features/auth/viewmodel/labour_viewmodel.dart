import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/auth/model/labour_exhibition_model.dart';
import 'package:sem_group_new/features/auth/model/labour_stall_model.dart';
import '../model/labour_model.dart';
import '../repository/labour_repository.dart';

final labourRepositoryProvider =
Provider((ref) => LabourRepository());

final labourListProvider = StateNotifierProvider<LabourNotifier, AsyncValue<List<Labour>>>(
      (ref) => LabourNotifier(ref),
);

final labourExhibitionProvider = StateNotifierProvider<
    LabourExhibitionNotifier, AsyncValue<List<LabourExhibitionModel>>>((ref) => LabourExhibitionNotifier(ref),
);


final labourStallProvider = StateNotifierProvider<LabourStallNotifier,
    AsyncValue<List<LabourStall>>>((ref) => LabourStallNotifier(ref),
);

class LabourNotifier extends StateNotifier<AsyncValue<List<Labour>>> {
  final Ref ref;

  LabourNotifier(this.ref) : super(const AsyncLoading()) {
    loadLabours();
  }

  Future<void> loadLabours() async {
    try {
      final repo = ref.read(labourRepositoryProvider);
      final data = await repo.getLabours();
      state = AsyncData(data);
    } catch (e, st) {
      state = AsyncError(e, st);
    }

  }


  Future<void> addLabour(
      String name,
      String phone,
      String address,
      String labourType,
      ) async {
    await ref.read(labourRepositoryProvider).addLabour(
      name: name,
      phone: phone,
      address: address,
      labourType: labourType,
    );

     loadLabours();
  }


  // Future<void> addLabour(String name, String phone, String address) async {
  //   await ref.read(labourRepositoryProvider)
  //       .addLabour(name: name, phone: phone, address: address);
  //   await loadLabours();
  // }

  Future<void> updateLabour(
      String id,
      String name,
      String phone,
      String address,
      String labourType,
      ) async {
    await ref.read(labourRepositoryProvider).updateLabour(
      id,
      name: name,
      phone: phone,
      address: address,
      labourType: labourType,
    );

     loadLabours();
  }


  // Future<void> updateLabour(
  //     String id, String name, String phone, String address) async {
  //   await ref.read(labourRepositoryProvider)
  //       .updateLabour(id, name: name, phone: phone, address: address);
  //   await loadLabours();
  // }

  Future<void> deleteLabour(String id) async {
    await ref.read(labourRepositoryProvider).deleteLabour(id);
    await loadLabours();
  }


}


class LabourExhibitionNotifier extends StateNotifier<
    AsyncValue<List<LabourExhibitionModel>>> {

  final Ref ref;

  LabourExhibitionNotifier(this.ref)
      : super(const AsyncData([]));

  // GET labour exhibitions
  Future<void> load(String labourId) async {
    state = const AsyncLoading();

    try {
      final repo = ref.read(labourRepositoryProvider);

      final data = await repo.fetchLabourExhibitions(
        labourId,
      );

      state = AsyncData(data);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  // LINK exhibition to labour
  Future<void> linkExhibition({
    required String labourId,
    required String exhibitionId,
  }) async {
    final repo = ref.read(labourRepositoryProvider);

    // POST
    await repo.linkExhibition(
      labourId: labourId,
      exhibitionId: exhibitionId,
    );

    // GET exhibitions again so UI gets latest list
    await load(labourId);

    // Refresh main labour list too
    await ref
        .read(labourListProvider.notifier)
        .loadLabours();
  }


}



class LabourStallNotifier extends StateNotifier<AsyncValue<List<LabourStall>>> {

  final Ref ref;

  LabourStallNotifier(this.ref)
      : super(const AsyncData([]));

  Future<void> load(
      String labourId,
      String exhibitionId,
      ) async {
    state = const AsyncLoading();

    try {
      debugPrint(
        "========== STALL PROVIDER LOAD ==========",
      );
      debugPrint(
        "LABOUR ID     => $labourId",
      );
      debugPrint(
        "EXHIBITION ID => $exhibitionId",
      );

      final repo = ref.read(
        labourRepositoryProvider,
      );

      final data = await repo.fetchStalls(
        labourId: labourId,
        exhibitionId: exhibitionId,
      );

      debugPrint(
        "STALL PROVIDER COUNT => ${data.length}",
      );
      debugPrint(
        "=========================================",
      );

      state = AsyncData(data);
    } catch (e, st) {
      debugPrint(
        "STALL LOAD ERROR => $e",
      );

      state = AsyncError(
        e,
        st,
      );
    }
  }





  Future<void> addStall({
    required String labourId,
    required String exhibitionId,
    required String stallNo,
    required String stallName,
    required String stallSize,
    required int agreementAmount,
  }) async {
    final repo = ref.read(labourRepositoryProvider);

    await repo.addStall(
      labourId: labourId,
      exhibitionId: exhibitionId,
      stallNo: stallNo,
      stallName: stallName,
      stallSize: stallSize,
      agreementAmount: agreementAmount,
    );

    // Refresh stalls
    await load(
      labourId,
      exhibitionId,
    );

    // Also refresh exhibition totals/stalls
    await ref.read(labourExhibitionProvider.notifier).load(labourId);
  }

  Future<void> updateStall({
    required String labourId,
    required String exhibitionId,
    required String stallId,

    required String stallType,

    String? stallNo,
    String? stallName,
    String? stallSize,
    String? remarks,

    String? personId,
    double? wageDays,
    double? pms,
    double? rate,
  }) async {
    final repo = ref.read(labourRepositoryProvider);

    await repo.updateStall(
      labourId: labourId,
      exhibitionId: exhibitionId,
      stallId: stallId,
      stallType: stallType,
      stallNo: stallNo,
      stallName: stallName,
      stallSize: stallSize,
      remarks: remarks,
      personId: personId,
      wageDays: wageDays,
      pms: pms,
      rate: rate,
    );

    // Refresh stall data
    await load(
      labourId,
      exhibitionId,
    );

    // Refresh labour exhibitions
    await ref
        .read(labourExhibitionProvider.notifier)
        .load(labourId);

    // IMPORTANT:
    // Your LabourTransactionScreen currently reads
    // widget.labour.exhibitions, so refresh main labour list too.
    await ref
        .read(labourListProvider.notifier)
        .loadLabours();
  }

  Future<void> deleteStall({
    required String labourId,
    required String exhibitionId,
    required String stallId,
  }) async {
    final repo = ref.read(labourRepositoryProvider);

    await repo.deleteStall(
      labourId: labourId,
      exhibitionId: exhibitionId,
      stallId: stallId,
    );

    await load(
      labourId,
      exhibitionId,
    );

    await ref.read(labourExhibitionProvider.notifier).load(labourId);

    await ref.read(labourListProvider.notifier).loadLabours();
  }

}