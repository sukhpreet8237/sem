// ─────────────────────────────────────────────────────────────
// challan_model.dart
// ─────────────────────────────────────────────────────────────

class ChallanItem {

  final String itemId;
  final String itemName;
  final int quantity;
  final int receivedQuantity;
  final String remark;

  ChallanItem({

    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.receivedQuantity,
    required this.remark,
  });

  factory ChallanItem.fromJson(
      Map<String, dynamic> json,
      ) {

    return ChallanItem(

      itemId:
      json['item_id'] ?? '',

      itemName:
      json['item_name'] ?? '',

      quantity:
      json['quantity'] ?? 0,

      receivedQuantity:
      json['received_quantity'] ?? 0,

      remark:
      json['remark'] ?? '',
    );
  }
}

class ChallanModel {

  final String id;

  final String documentName;

  final String documentNumber;

  final String transporterName;

  final String vehicleNo;

  final String warehouseName;

  final String exhibitionName;

  final String exhibitionVenue;

  final String exhibitionDate;

  final String exhibitionEndDate;

  final String gstNumber;

  final String date;

  final String? returnAddress;

  final bool isIncoming;

  final List<ChallanItem> items;

  ChallanModel({

    required this.id,
    required this.documentName,
    required this.documentNumber,
    required this.transporterName,
    required this.vehicleNo,
    required this.warehouseName,
    required this.exhibitionName,
    required this.exhibitionVenue,
    required this.exhibitionDate,
    required this.exhibitionEndDate,
    required this.gstNumber,
    required this.date,
    required this.returnAddress,
    required this.isIncoming,
    required this.items,
  });

  factory ChallanModel.fromJson(
      Map<String, dynamic> json, {

        required bool isIncoming,
      }) {

    return ChallanModel(

      id:
      json['_id'] ?? '',

      documentName:
      json['document_name'] ?? '',

      documentNumber:
      json['document_number'] ?? '',

      transporterName:
      json['transporter_name'] ?? '',

      vehicleNo:
      json['vehicle_no'] ?? '',

      warehouseName:
      json['from_warehouse_name'] ?? '',

      exhibitionName:
      json['exhibition_name'] ?? '',

      exhibitionVenue:
      json['exhibition_venue'] ?? '',

      exhibitionDate:
      json['exhibition_date'] ?? '',

      exhibitionEndDate:
      json['exhibition_endingdate'] ??
          json['exhibition_ending'] ??
          '',

      gstNumber:
      json['gst_number'] ?? '',

      date:
      json['date'] ?? '',

      returnAddress:
      json['return_address'],

      isIncoming:
      isIncoming,

      items:
      (json['items'] as List?)

          ?.map(
            (e) =>
            ChallanItem.fromJson(e),
      )

          .toList() ??

          [],
    );
  }
}



// class ChallanItem {
//   final String itemId;
//   final String itemName;
//   final int quantity;
//   final int receivedQuantity;
//   final String remark;
//
//   ChallanItem({
//     required this.itemId,
//     required this.itemName,
//     required this.quantity,
//     required this.receivedQuantity,
//     required this.remark,
//   });
//
//   factory ChallanItem.fromJson(Map<String, dynamic> json) => ChallanItem(
//     itemId: json['item_id'] ?? '',
//     itemName: json['item_name'] ?? '',
//     quantity: json['quantity'] ?? 0,
//     receivedQuantity: json['received_quantity'] ?? 0,
//     remark: json['remark'] ?? '',
//   );
// }
//
// class ChallanModel {
//   final String id;
//   final String documentName;
//   final String documentNumber;
//   final String exhibitionName;
//   final String exhibitionVenue;
//   final String gstNumber;
//   final String exhibitionDate;
//   final String exhibitionEndDate;
//   final String fromWarehouseName;
//   final String transporterName;
//   final String vehicleNo;
//   final String date;
//   final List<ChallanItem> items;
//   // Incoming-only field
//   final String? returnAddress;
//
//   ChallanModel({
//     required this.id,
//     required this.documentName,
//     required this.documentNumber,
//     required this.exhibitionName,
//     required this.exhibitionVenue,
//     required this.gstNumber,
//     required this.exhibitionDate,
//     required this.exhibitionEndDate,
//     required this.fromWarehouseName,
//     required this.transporterName,
//     required this.vehicleNo,
//     required this.date,
//     required this.items,
//     this.returnAddress,
//   });
//
//   factory ChallanModel.fromJson(Map<String, dynamic> json,
//       {bool isIncoming = false}) {
//     final exhibitionJson = json['exhibition_id'];
//     final startDate = _formatDate(exhibitionJson?['startDate'] ?? '');
//     final endDate = _formatDate(
//       isIncoming
//           ? (exhibitionJson?['endDate'] ?? '')
//           : (exhibitionJson?['endDate'] ?? ''),
//     );
//
//     return ChallanModel(
//       id: json['_id'] ?? '',
//       documentName: json['document_name'] ?? '',
//       documentNumber: json['document_number'] ?? '',
//       exhibitionName: json['exhibition_name'] ?? '',
//       exhibitionVenue: json['exhibition_venue'] ?? '',
//       gstNumber: json['gst_number'] ?? '',
//       exhibitionDate: _formatDate(
//         json['exhibition_date'] ?? exhibitionJson?['startDate'] ?? '',
//       ),
//       exhibitionEndDate: _formatDate(
//         isIncoming
//             ? (json['exhibition_ending'] ?? '')
//             : (json['exhibition_endingdate'] ?? ''),
//       ),
//       fromWarehouseName: json['from_warehouse_name'] ?? '',
//       transporterName: json['transporter_name'] ?? '',
//       vehicleNo: (json['vehicle_no'] ?? '').toString().trim(),
//       date: _formatDate(json['date'] ?? ''),
//       items: (json['items'] as List<dynamic>? ?? [])
//           .map((e) => ChallanItem.fromJson(e))
//           .toList(),
//       returnAddress: isIncoming ? json['return_address'] : null,
//     );
//   }
//
//   static String _formatDate(String raw) {
//     if (raw.isEmpty) return '';
//     try {
//       final dt = DateTime.parse(raw);
//       return "${dt.day.toString().padLeft(2, '0')}-${dt.month.toString().padLeft(2, '0')}-${dt.year}";
//     } catch (_) {
//       return raw;
//     }
//   }
// }