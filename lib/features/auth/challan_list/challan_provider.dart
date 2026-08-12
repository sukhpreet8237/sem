// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import 'package:flutter_riverpod/legacy.dart';
// // import 'package:sem_group_new/features/auth/challan_list/challan_model.dart';
// // import 'package:sem_group_new/features/auth/challan_list/challan_repository.dart';
// //
// // // ─── Repository provider ──────────────────────────────────────────────────────
// // final challanRepositoryProvider = Provider<ChallanRepository>(
// //       (_) => ChallanRepository(),
// // );
// //
// // // ─── IDs (set these before fetching — e.g. from your warehouse/exhibition selectors) ─
// // final selectedWarehouseIdProvider = StateProvider<String>(
// //       (_) => '69d740697bda0b02c4dc2218',
// // );
// //
// // final selectedExhibitionIdProvider = StateProvider<String>(
// //       (_) => '69d8a24ee73acf8d6a08c8a1',
// // );
// //
// // // ─── Outgoing Challans ────────────────────────────────────────────────────────
// // final outgoingChallanProvider =
// // FutureProvider.autoDispose<List<ChallanModel>>((ref) async {
// //   final repo = ref.watch(challanRepositoryProvider);
// //   final wId = ref.watch(selectedWarehouseIdProvider);
// //   final eId = ref.watch(selectedExhibitionIdProvider);
// //   return repo.fetchOutgoingChallans(warehouseId: wId, exhibitionId: eId);
// // });
// //
// // // ─── Incoming Challans ────────────────────────────────────────────────────────
// // final incomingChallanProvider =
// // FutureProvider.autoDispose<List<ChallanModel>>((ref) async {
// //   final repo = ref.watch(challanRepositoryProvider);
// //   final wId = ref.watch(selectedWarehouseIdProvider);
// //   final eId = ref.watch(selectedExhibitionIdProvider);
// //   return repo.fetchIncomingChallans(warehouseId: wId, exhibitionId: eId);
// // });
// //
// // // ─── Selected challan for PDF preview ────────────────────────────────────────
// // final selectedChallanProvider = StateProvider<ChallanModel?>((ref) => null);
// // final selectedChallanIsIncomingProvider = StateProvider<bool>((ref) => false);
//
//
//
//
//
//
//
//
//
//
//
// // ─────────────────────────────────────────────────────────────
// // challan_provider.dart
// // ─────────────────────────────────────────────────────────────
//
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_riverpod/legacy.dart';
// import 'package:sem_group_new/features/auth/challan_list/challan_model.dart';
// import 'package:sem_group_new/features/auth/challan_list/challan_repository.dart';
//
// /// REPOSITORY
// final challanRepositoryProvider =
// Provider<ChallanRepository>(
//       (ref) => ChallanRepository(),
// );
//
// /// SELECTED WAREHOUSE
// final selectedWarehouseIdProvider =
// StateProvider<String?>(
//       (_) => null,
// );
//
// /// SELECTED EXHIBITION
// final selectedExhibitionIdProvider =
// StateProvider<String?>(
//       (_) => null,
// );
//
// /// OUTGOING CHALLANS
// final outgoingChallanProvider =
// FutureProvider.autoDispose<
//     List<ChallanModel>>(
//       (ref) async {
//
//     final repo = ref.watch(
//       challanRepositoryProvider,
//     );
//
//     final warehouseId =
//     ref.watch(
//       selectedWarehouseIdProvider,
//     );
//
//     final exhibitionId =
//     ref.watch(
//       selectedExhibitionIdProvider,
//     );
//
//     /// VALIDATION
//     if (warehouseId == null ||
//         exhibitionId == null) {
//
//       return [];
//     }
//
//     return repo.fetchOutgoingChallans(
//       warehouseId: warehouseId,
//       exhibitionId: exhibitionId,
//     );
//   },
// );
//
// /// INCOMING CHALLANS
// final incomingChallanProvider =
// FutureProvider.autoDispose<
//     List<ChallanModel>>(
//       (ref) async {
//
//     final repo = ref.watch(
//       challanRepositoryProvider,
//     );
//
//     final warehouseId =
//     ref.watch(
//       selectedWarehouseIdProvider,
//     );
//
//     final exhibitionId =
//     ref.watch(
//       selectedExhibitionIdProvider,
//     );
//
//     /// VALIDATION
//     if (warehouseId == null ||
//         exhibitionId == null) {
//
//       return [];
//     }
//
//     return repo.fetchIncomingChallans(
//       warehouseId: warehouseId,
//       exhibitionId: exhibitionId,
//     );
//   },
// );



// ─────────────────────────────────────────────────────────────
// challan_provider.dart
// ─────────────────────────────────────────────────────────────

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import 'challan_model.dart';
import 'challan_repository.dart';

final challanRepositoryProvider =
Provider<ChallanRepository>(
      (ref) => ChallanRepository(),
);

/// SELECTED WAREHOUSE
final selectedWarehouseIdProvider =
StateProvider<String?>(
      (ref) => null,
);

/// SELECTED EXHIBITION
final selectedExhibitionIdProvider =
StateProvider<String?>(
      (ref) => null,
);

/// OUTGOING
final outgoingChallanProvider =
FutureProvider.autoDispose<
    List<ChallanModel>>(
      (ref) async {

    final repo = ref.watch(
      challanRepositoryProvider,
    );

    final warehouseId =
    ref.watch(
      selectedWarehouseIdProvider,
    );

    final exhibitionId =
    ref.watch(
      selectedExhibitionIdProvider,
    );

    if (warehouseId == null ||
        exhibitionId == null) {

      return [];
    }

    return repo.fetchOutgoingChallans(

      warehouseId: warehouseId,

      exhibitionId: exhibitionId,
    );
  },
);

/// INCOMING
final incomingChallanProvider =
FutureProvider.autoDispose<
    List<ChallanModel>>(
      (ref) async {

    final repo = ref.watch(
      challanRepositoryProvider,
    );

    final warehouseId =
    ref.watch(
      selectedWarehouseIdProvider,
    );

    final exhibitionId =
    ref.watch(
      selectedExhibitionIdProvider,
    );

    if (warehouseId == null ||
        exhibitionId == null) {

      return [];
    }

    return repo.fetchIncomingChallans(

      warehouseId: warehouseId,

      exhibitionId: exhibitionId,
    );
  },
);