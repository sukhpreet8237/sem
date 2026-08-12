import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
import 'package:sem_group_new/features/auth/model/transporter_model.dart';
import 'package:sem_group_new/features/auth/model/warehouse_model.dart';
import 'package:sem_group_new/features/auth/returntransportdocuments/incoming_item_model.dart';

class IncomingFormState {

  final Exhibition? exhibition;
  final Warehouse? warehouse;
  final TransporterModel? transporter;

  final String vehicleNo;

  final List<IncomingItemModel> items;

  final List<Map<String, dynamic>>purposes;

  final bool loading;
  final bool isSubmitting;

  IncomingFormState({
    this.exhibition,
    this.warehouse,
    this.transporter,
    this.vehicleNo = "",
    this.items = const [],
    this.purposes = const [],
    this.loading = false,
    this.isSubmitting = false,
  });

  IncomingFormState copyWith({

    Exhibition? exhibition,
    Warehouse? warehouse,
    TransporterModel? transporter,

    String? vehicleNo,

    List<IncomingItemModel>? items,

    List<Map<String, dynamic>>?purposes,

    bool? loading,
    bool? isSubmitting,

  }) {

    return IncomingFormState(

      exhibition:
      exhibition ??
          this.exhibition,

      warehouse:
      warehouse ??
          this.warehouse,

      transporter:
      transporter ??
          this.transporter,

      vehicleNo:
      vehicleNo ??
          this.vehicleNo,

      items:
      items ?? this.items,

      purposes:
      purposes ??
          this.purposes,

      loading:
      loading ??
          this.loading,

      isSubmitting:
      isSubmitting ??
          this.isSubmitting,
    );
  }
}



// import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
// import 'package:sem_group_new/features/auth/model/transporter_model.dart';
// import 'package:sem_group_new/features/auth/model/warehouse_model.dart';
// import 'package:sem_group_new/features/auth/returntransportdocuments/incoming_item_model.dart';
//
// class IncomingFormState {
//   final Exhibition? exhibition;
//   final Warehouse? warehouse;
//   final TransporterModel? transporter;
//   final String vehicleNo;
//   final List<IncomingItemModel> items;
//   final bool loading;
//   final bool isSubmitting; // ✅ NEW
//
//   IncomingFormState({
//     this.exhibition,
//     this.warehouse,
//     this.transporter,
//     this.vehicleNo = "",
//     this.items = const [],
//     this.loading = false,
//     this.isSubmitting = false, // ✅ NEW
//   });
//
//   IncomingFormState copyWith({
//     Exhibition? exhibition,
//     Warehouse? warehouse,
//     TransporterModel? transporter,
//     String? vehicleNo,
//     List<IncomingItemModel>? items,
//     bool? loading,
//     bool? isSubmitting, // ✅ NEW
//   }) {
//     return IncomingFormState(
//       exhibition: exhibition ?? this.exhibition,
//       warehouse: warehouse ?? this.warehouse,
//       transporter: transporter ?? this.transporter,
//       vehicleNo: vehicleNo ?? this.vehicleNo,
//       items: items ?? this.items,
//       loading: loading ?? this.loading,
//       isSubmitting: isSubmitting ?? this.isSubmitting, // ✅ NEW
//     );
//   }
// }