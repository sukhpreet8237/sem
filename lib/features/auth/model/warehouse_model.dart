// class Warehouse {
//   final String id;
//   final String warehouseNo;
//   final String name;
//   final String location;
//
//   Warehouse({
//     required this.id,
//     required this.warehouseNo,
//     required this.name,
//     required this.location,
//   });
//
//   factory Warehouse.fromJson(Map<String, dynamic> json) {
//     return Warehouse(
//       id: json['_id'].toString(),
//       warehouseNo: json['warehouseNo'].toString(), // ✅ FIX
//       name: json['name'] ?? '',
//       location: json['location'] ?? '',
//     );
//   }
// }



class Warehouse {
  final String id;
  final int warehouseNo;
  final String name;
  final String country;
  final String state;
  final String city;
  final String address;

  Warehouse({
    required this.id,
    required this.warehouseNo,
    required this.name,
    required this.country,
    required this.state,
    required this.city,
    required this.address,
  });

  factory Warehouse.fromJson(Map<String, dynamic> json) {
    return Warehouse(
      id: json['_id'] ?? "",
      warehouseNo: json['warehouseNo'],
      name: json['name'] ?? '',
      country: json['country'] ?? '',
      state: json['state'] ?? '',
      city: json['city'] ?? '',
      address: json['address'] ?? '',
    );
  }
}
