import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
import 'package:sem_group_new/features/auth/model/transport_letter_model.dart';
import 'package:sem_group_new/features/auth/model/transporter_model.dart';
import 'package:sem_group_new/features/auth/model/warehouse_model.dart';
import 'package:sem_group_new/features/auth/returntransportdocuments/incoming_form_state.dart';
import 'package:sem_group_new/features/auth/returntransportdocuments/incoming_item_model.dart';
import 'package:sem_group_new/features/auth/returntransportdocuments/incoming_repository.dart';
import 'package:sem_group_new/features/auth/viewmodel/transport_letter_viewmodel.dart';
import 'package:sem_group_new/utils/app_toast.dart';

final  incomingRepoProvider = Provider(
    (ref) => IncomingRepository(),
);

// final incomingFormProvider =
//     StateNotifierProvider<IncomingFormNotifier, IncomingFormState>(
//         (ref) => IncomingFormNotifier(ref),
//     );

final incomingFormProvider =
StateNotifierProvider.autoDispose<
    IncomingFormNotifier,
    IncomingFormState>(
      (ref) => IncomingFormNotifier(ref),
);


class IncomingFormNotifier extends StateNotifier<IncomingFormState> {
  final Ref ref;

  IncomingFormNotifier(this.ref) : super(IncomingFormState());

  /// ================= EXHIBITION =================
  void setExhibition(Exhibition e) {
    print("📌 Selected Exhibition: ${e.name} (${e.id})");

    state = state.copyWith(
      exhibition: e,
      items: [],
    );

    _loadPendingIfReady();
  }

  /// ================= WAREHOUSE =================
  void setWarehouse(Warehouse w) {
    print("🏭 Selected Warehouse: ${w.name} (${w.id})");

    state = state.copyWith(
      warehouse: w,
      items: [],
    );

    _loadPendingIfReady();
  }

  /// ================= TRANSPORTER =================
  void setTransporter(TransporterModel t) {
    print("🚚 Selected Transporter: ${t.name} (${t.id})");

    state = state.copyWith(transporter: t);
  }

  /// ================= VEHICLE =================
  void setVehicle(String v) {
    print("🚘 Vehicle No: $v");

    state = state.copyWith(vehicleNo: v);
  }

  /// ================= LOAD PENDING ITEMS =================
  Future<void> _loadPendingIfReady() async {
    if (state.exhibition == null || state.warehouse == null) {
      print("⏳ Waiting for exhibition & warehouse selection...");
      return;
    }

    print(
      "📡 Fetching pending items for "
          "Warehouse=${state.warehouse!.id}, "
          "Exhibition=${state.exhibition!.id}",
    );

    try {
      state = state.copyWith(loading: true);

      final repo = ref.read(incomingRepoProvider);

      final raw = await repo.getPendingItems(
        state.warehouse!.id,
        state.exhibition!.id,
      );

      print("✅ Pending API Response:");
      print(raw);

      final items = raw.map<IncomingItemModel>((e) {
        return IncomingItemModel(
          productId: e['product_id'],
          productName: e['product_name'],
          totalQty: e['total_sent'],
          pendingQty: e['pending_quantity'],
        );
      }).toList();

      print("📦 Parsed Pending Items:");
      for (final i in items) {
        print(
          "• ${i.productName} | "
              "Total=${i.totalQty}, Pending=${i.pendingQty}",
        );
      }

      state = state.copyWith(items: items, loading: false);
    } catch (e, st) {
      print("❌ ERROR loading pending items");
      print(e);
      print(st);

      state = state.copyWith(loading: false);
    }
  }

  /// ================= UPDATE RETURN QTY =================
  void updateReturnQty(int index, int qty) {
    final list = [...state.items];

    print(
      "✏️ Update Return Qty: "
          "${list[index].productName} → $qty",
    );

    list[index] = list[index].copyWith(returnQty: qty);
    state = state.copyWith(items: list);
  }

  void updateLostQty(int index, int qty) {

    final list = [...state.items];

    list[index] = list[index].copyWith(
      lostQty: qty,
    );

    state = state.copyWith(
      items: list,
    );
  }

  void updateDeadQty(int index, int qty) {

    final list = [...state.items];

    list[index] = list[index].copyWith(
      deadQty: qty,
    );

    state = state.copyWith(
      items: list,
    );
  }
  void updateRemark(
      int index,
      String remark,
      ) {

    final list = [...state.items];

    list[index] = list[index].copyWith(
      remark: remark,
    );

    state = state.copyWith(
      items: list,
    );
  }

  /// ================= PURPOSE =================

  void addPurpose(
      String purpose,
      double amount,
      ) {

    final list = [...state.purposes];

    list.add({
      "purpose": purpose,
      "amount": amount,
    });

    state = state.copyWith(
      purposes: list,
    );
  }

  void removePurpose(int index) {

    final list = [...state.purposes];

    list.removeAt(index);

    state = state.copyWith(
      purposes: list,
    );
  }

  /// ================= SUBMIT INCOMING =================
  Future<bool> submit() async {

    if (state.isSubmitting) {
      return false;
    }

    state = state.copyWith(
      isSubmitting: true,
    );

    try {

      final repo =
      ref.read(
        incomingRepoProvider,
      );

      final body = {

        "exhibition_id": state.exhibition!.id,

        "from_warehouse": state.warehouse!.id,

        "transporter_id": state.transporter!.id,

        "vehicle_no": state.vehicleNo,
        "purposes": state.purposes,

        "items": state.items
            .where((e) => e.returnQty > 0)
            .map(
              (e) => {

            "item_id": e.productId,

            "quantity": e.returnQty,

            "lost": e.lostQty,

            "dead": e.deadQty,

            "remark": e.remark,

          },
        )
            .toList(),
      };

      print("📤 Incoming Payload:");
      print(body);

      final res =
      await repo.createIncoming(
        body,
      );

      /// NULL RESPONSE
      if (res == null) {

        AppToast.error(
          "Server not responding",
        );

        return false;
      }

      print("✅ Incoming Response:");
      print(res);

      /// API FAILED
      if (res['success'] != true) {

        AppToast.error(
          res['message'] ??
              "Something went wrong",
        );

        return false;
      }

      /// SUCCESS TOAST
      AppToast.success(
        res['message'] ??
            "Incoming created successfully",
      );

      /// LETTER DATA
      if (res['data'] != null) {

        ref
            .read(
          transportLetterProvider
              .notifier,
        )
            .state =
            TransportLetterModel
                .fromApi(
              res['data'],
            );
      }

      return true;

    } catch (e) {

      print("❌ Submit Error:");
      print(e);

      /// NETWORK ERROR
      final error =
      e.toString().toLowerCase();

      if (error.contains(
          "socketexception") ||
          error.contains(
              "connection")) {

        AppToast.error(
          "No internet connection",
        );

        return false;
      }

      /// TIMEOUT
      if (error.contains(
        "timeout",
      )) {

        AppToast.error(
          "Request timeout",
        );

        return false;
      }

      /// DEFAULT
      AppToast.error(
        "Unable to create incoming document",
      );

      return false;

    } finally {

      state = state.copyWith(
        isSubmitting: false,
      );
    }
  }

  void reset() {
    print("RESET CALLED");
    state = IncomingFormState();
  }
  //
  // Future<void> submit() async {
  //   final repo = ref.read(incomingRepoProvider);
  //
  //   final body = {
  //     "exhibition_id": state.exhibition!.id,
  //     "from_warehouse": state.warehouse!.id,
  //     "transporter_id": state.transporter!.id,
  //     "vehicle_no": state.vehicleNo,
  //     "items": state.items
  //         .where((e) => e.returnQty > 0)
  //         .map((e) => {
  //       "item_id": e.productId,
  //       "quantity": e.returnQty,
  //     })
  //         .toList(),
  //   };
  //
  //   print("📤 SUBMIT INCOMING BODY:");
  //   print(body);
  //
  //   final res = await repo.createIncoming(body);
  //
  //   print("✅ Incoming API Response:");
  //   print(res);
  //
  //   // 🔥🔥🔥 THIS IS THE MISSING LINE 🔥🔥🔥
  //   ref.read(transportLetterProvider.notifier).state =
  //       TransportLetterModel.fromApi(res?['data']);
  // }
}


// class IncomingFormNotifier extends StateNotifier<IncomingFormState> {
//   final Ref ref;
//
//   IncomingFormNotifier(this.ref) : super(IncomingFormState());
//
//
//   /// SET EXHIBITION
//     void setExhibition(Exhibition e) {
//       state = state.copyWith(exhibition: e, items: []);
//       _loadPendingIfReady();
//     }
//
//   /// SET WAREHOUSE
//     void setWarehouse(Warehouse w) {
//       state = state.copyWith(warehouse: w, items: []);
//       _loadPendingIfReady();
//     }
//
//     void setTransporter(TransporterModel t) {
//       state = state.copyWith(transporter: t);
//     }
//
//   /// SET VEHICLE
//     void setVehicle(String v) {
//       state = state.copyWith(vehicleNo: v);
//     }
//
//   ///  LOAD PENDING ITEMS
//     Future<void> _loadPendingIfReady() async {
//       if(state.exhibition == null || state.warehouse == null) return;
//
//       state = state.copyWith(loading: true);
//
//       final repo = ref.read(incomingRepoProvider);
//
//       final raw = await repo.getPendingItems(
//         state.warehouse!.id,
//         state.exhibition!.id,
//       );
//
//       final items = raw.map((e) {
//         return IncomingItemModel(
//           productId: e['product_id'],
//           productName: e['product_name'],
//           totalQty: e['total_sent'],
//           pendingQty: e['pending_quantity']
//         );
//       }).toList();
//
//       state = state.copyWith(items: items, loading: false);
//
//     }
//
//   /// UPDATE RETURN QUANTITY
//     void updateReturnQty(int index, int qty) {
//       final list = [...state.items];
//       list[index] = list[index].copyWith(returnQty: qty);
//       state = state.copyWith(items: list);
//     }
//
//   /// SUBMIT INCOMING
//     Future<Map<String, dynamic>> submit() async {
//       final repo = ref.read(incomingRepoProvider);
//
//       final body = {
//         "exhibition_id": state.exhibition!.id,
//         "from_warehouse": state.warehouse!.id,
//         "transporter_id": state.transporter!.id,
//         "vehicle_no": state.vehicleNo,
//         "items": state.items.where((e) => e.returnQty > 0).map((e) => {
//           "item_id": e.productId,
//           "quantity": e.returnQty
//         }).toList(),
//       };
//       return await repo.createIncoming(body);
//     }
// }
//





