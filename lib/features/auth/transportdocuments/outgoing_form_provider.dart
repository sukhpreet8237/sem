import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
import 'package:sem_group_new/features/auth/model/transporter_model.dart';
import 'package:sem_group_new/features/auth/model/warehouse_model.dart';
import 'package:sem_group_new/features/auth/model/product_model.dart';

final outgoingFormProvider =
StateNotifierProvider<OutgoingFormNotifier, OutgoingFormState>(
      (ref) => OutgoingFormNotifier(),
);

class OutgoingFormNotifier extends StateNotifier<OutgoingFormState> {
  OutgoingFormNotifier() : super(OutgoingFormState());


  void addPurpose(String purpose, double amount) {
    final updated = [
      ...state.purposes,
      OutgoingPurpose(
        purpose: purpose,
        amount: amount,
      ),
    ];

    state = state.copyWith(purposes: updated);
  }

  void removePurpose(int index) {
    final updated = [...state.purposes]..removeAt(index);

    state = state.copyWith(purposes: updated);
  }


  void setExhibition(Exhibition e) =>
      state = state.copyWith(exhibition: e);

  void setTransporter(TransporterModel t) =>
      state = state.copyWith(transporter: t);

  void setWarehouse(Warehouse w) =>
      state = state.copyWith(warehouse: w, items: []);

  void setVehicle(String v) =>
      state = state.copyWith(vehicleNo: v);

  void setRemarks(String r) =>
      state = state.copyWith(remarks: r);

  /// ✅ Prevent duplicate product
  void addItem(Product p, int qty) {
    final exists =
    state.items.any((item) => item.product.id == p.id);

    if (exists) return;

    final updated = [
      ...state.items,
      OutgoingItem(product: p, quantity: qty),
    ];

    state = state.copyWith(items: updated);
  }

  void removeItem(int index) {
    final updated = [...state.items]..removeAt(index);
    state = state.copyWith(items: updated);
  }

  void setLoading(bool value) {
    state = state.copyWith(isLoading: value);
  }
}

class OutgoingFormState {
  final Exhibition? exhibition;
  final TransporterModel? transporter;
  final Warehouse? warehouse;
  final String vehicleNo;
  final String remarks;
  final List<OutgoingItem> items;
  final List<OutgoingPurpose> purposes;
  final bool isLoading;

  OutgoingFormState({
    this.exhibition,
    this.transporter,
    this.warehouse,
    this.vehicleNo = '',
    this.remarks = '',
    this.items = const [],
    this.purposes = const [],
    this.isLoading = false,
  });

  OutgoingFormState copyWith({
    Exhibition? exhibition,
    TransporterModel? transporter,
    Warehouse? warehouse,
    String? vehicleNo,
    String? remarks,
    List<OutgoingItem>? items,
    List<OutgoingPurpose>? purposes,
    bool? isLoading,
  }) {
    return OutgoingFormState(
      exhibition: exhibition ?? this.exhibition,
      transporter: transporter ?? this.transporter,
      warehouse: warehouse ?? this.warehouse,
      vehicleNo: vehicleNo ?? this.vehicleNo,
      remarks: remarks ?? this.remarks,
      items: items ?? this.items,
      purposes: purposes ?? this.purposes,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}



class OutgoingPurpose {
  final String purpose;
  final double amount;

  OutgoingPurpose({
    required this.purpose,
    required this.amount,
  });
}



class OutgoingItem {
  final Product product;
  final int quantity;

  OutgoingItem({
    required this.product,
    required this.quantity,
  });
}


// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_riverpod/legacy.dart';
// import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
// import 'package:sem_group_new/features/auth/model/product_model.dart';
// import 'package:sem_group_new/features/auth/model/transporter_model.dart';
// import 'package:sem_group_new/features/auth/model/warehouse_model.dart';
// import 'package:sem_group_new/features/auth/transportdocuments/outgoing_form_state.dart';
//
// final outgoingFormProvider =
// StateNotifierProvider<OutgoingFormNotifier, OutgoingFormState>(
//       (ref) => OutgoingFormNotifier(),
// );
//
// class OutgoingFormNotifier extends StateNotifier<OutgoingFormState> {
//   OutgoingFormNotifier() : super(OutgoingFormState());
//
//   void setExhibition(Exhibition e) =>
//       state = state.copyWith(exhibition: e);
//
//   void setTransporter(TransporterModel t) =>
//       state = state.copyWith(transporter: t);
//
//   void setWarehouse(Warehouse w) =>
//       state = state.copyWith(warehouse: w, items: []);
//
//   void setVehicle(String v) =>
//       state = state.copyWith(vehicleNo: v);
//
//   void addItem(Product p, int qty) {
//     final updated = [...state.items, OutgoingItem(product: p, quantity: qty)];
//     state = state.copyWith(items: updated);
//   }
//
//   void removeItem(int index) {
//     final updated = [...state.items]..removeAt(index);
//     state = state.copyWith(items: updated);
//   }
//
//   // ✅ LOADING CONTROL
//   void setLoading(bool value) {
//     state = state.copyWith(isLoading: value);
//   }
// }