// import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
// import 'package:sem_group_new/features/auth/model/product_model.dart';
// import 'package:sem_group_new/features/auth/model/transporter_model.dart';
// import 'package:sem_group_new/features/auth/model/warehouse_model.dart';
//
// class OutgoingFormState {
//   final Exhibition? exhibition;
//   final TransporterModel? transporter;
//   final Warehouse? warehouse;
//   final String vehicleNo;
//   final List<OutgoingItem> items;
//
//   OutgoingFormState({
//     this.exhibition,
//     this.transporter,
//     this.warehouse,
//     this.vehicleNo = '',
//     this.items = const [],
//   });
//
//   /// ✅ THIS IS WHAT WAS MISSING
//   OutgoingFormState copyWith({
//     Exhibition? exhibition,
//     TransporterModel? transporter,
//     Warehouse? warehouse,
//     String? vehicleNo,
//     List<OutgoingItem>? items,
//   }) {
//     return OutgoingFormState(
//       exhibition: exhibition ?? this.exhibition,
//       transporter: transporter ?? this.transporter,
//       warehouse: warehouse ?? this.warehouse,
//       vehicleNo: vehicleNo ?? this.vehicleNo,
//       items: items ?? this.items,
//     );
//   }
// }
//
// class OutgoingItem {
//   final Product product;
//   final int quantity;
//
//   OutgoingItem({
//     required this.product,
//     required this.quantity,
//   });
// }




import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
import 'package:sem_group_new/features/auth/model/transporter_model.dart';
import 'package:sem_group_new/features/auth/model/warehouse_model.dart';
import 'package:sem_group_new/features/auth/model/product_model.dart';
class OutgoingFormState {
  final Exhibition? exhibition;
  final TransporterModel? transporter;
  final Warehouse? warehouse;
  final String vehicleNo;
  final List<OutgoingItem> items;
  final bool isLoading; // ✅ NEW

  OutgoingFormState({
    this.exhibition,
    this.transporter,
    this.warehouse,
    this.vehicleNo = '',
    this.items = const [],
    this.isLoading = false,
  });

  OutgoingFormState copyWith({
    Exhibition? exhibition,
    TransporterModel? transporter,
    Warehouse? warehouse,
    String? vehicleNo,
    List<OutgoingItem>? items,
    bool? isLoading,
  }) {
    return OutgoingFormState(
      exhibition: exhibition ?? this.exhibition,
      transporter: transporter ?? this.transporter,
      warehouse: warehouse ?? this.warehouse,
      vehicleNo: vehicleNo ?? this.vehicleNo,
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class OutgoingItem {
  final Product product;
  final int quantity;

  OutgoingItem({
    required this.product,
    required this.quantity,
  });
}