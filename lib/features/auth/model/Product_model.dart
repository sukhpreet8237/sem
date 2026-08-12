// ============================================================
// 📁 lib/features/auth/model/product_model.dart
//
// FIX: warehouseName lives at the ROOT of the API response,
//      NOT inside each product object.
//
// So Product.fromJson() accepts it as a separate parameter.
// ============================================================

class Product {
  final String id;
  final String name;
  final int noOfItem;
  final String category;
  final int repairItem;
  final int outForExhibition;
  final int lost;
  final int dead;
  final String unit;
  final int totalNo;
  final String warehouseId;
  final String warehouseName; // ✅ passed in from root-level response

  Product({
    required this.id,
    required this.name,
    required this.noOfItem,
    required this.category,
    required this.repairItem,
    required this.outForExhibition,
    required this.lost,
    required this.dead,
    required this.unit,
    required this.totalNo,
    required this.warehouseId,
    required this.warehouseName,
  });

  // ✅ CHANGE: accepts warehouseName as a named param (from root JSON)
  factory Product.fromJson(Map<String, dynamic> json,
      {String warehouseName = ""}) {
    return Product(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      noOfItem: json['no_of_item'] ?? 0,
      category: json['category'] ?? '',
      repairItem: json['repair_item'] ?? 0,
      outForExhibition: json['out_for_exhibition'] ?? 0,
      lost: json['lost'] ?? 0,
      dead: json['dead'] ?? 0,
      unit: json['unit'] ?? '',
      totalNo: json['total_no'] ?? 0,
      warehouseId: json['warehouse'] ?? '',
      warehouseName: warehouseName, // ✅ injected here
    );
  }
}


// class Product {
//   final String id;
//   final String name;
//   final int noOfItem;
//   final String category;
//   final int repairItem;
//   final int outForExhibition;
//   final DateTime createdAt;
//   final DateTime updatedAt;
//
//   Product({
//     required this.id,
//     required this.name,
//     required this.noOfItem,
//     required this.category,
//     required this.repairItem,
//     required this.outForExhibition,
//     required this.createdAt,
//     required this.updatedAt,
//   });
//
//   factory Product.fromJson(Map<String, dynamic> json) {
//     return Product(
//       id: json['_id'],
//       name: json['name'],
//       noOfItem: json['no_of_item'] ?? 0,
//       category: json['category'] ?? '',
//
//       /// ✅ FIX IS HERE
//       repairItem: json['repair_item'] ?? 0,
//       outForExhibition: json['out_for_exhibition'] ?? 0,
//
//       createdAt: DateTime.parse(json['createdAt']),
//       updatedAt: DateTime.parse(json['updatedAt']),
//     );
//   }
// }
