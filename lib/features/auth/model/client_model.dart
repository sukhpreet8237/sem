// class Client {
//   final String id;
//   final String clientName;
//   final String companyName;
//   final String email;
//   final String phone;
//   final String country;
//   final String countryCode;
//   final String state;
//   final String stateCode;
//   final String city;
//   final String zipCode;
//   final String address;
//   final String remarks;
//   final bool isActive;
//
//   Client({
//     required this.id,
//     required this.clientName,
//     required this.companyName,
//     required this.email,
//     required this.phone,
//     required this.country,
//     required this.countryCode,
//     required this.state,
//     required this.stateCode,
//     required this.city,
//     required this.zipCode,
//     required this.address,
//     required this.remarks,
//     required this.isActive,
//   });
//
//   factory Client.fromJson(Map<String, dynamic> json) {
//     return Client(
//       id: json['_id'],
//       clientName: json['clientName'],
//       companyName: json['companyName'],
//       email: json['email'],
//       phone: json['phone'],
//       country: json['country'],
//       countryCode: json['countryCode'],
//       state: json['state'],
//       stateCode: json['stateCode'],
//       city: json['city'],
//       zipCode: json['zipCode'],
//       address: json['address'],
//       remarks: json['remarks'],
//       isActive: json['isActive'] ?? true,
//     );
//   }
// }


class Client {
  final String id;
  final String clientName;
  final String companyName;
  final String email;
  final String phone;
  final String country;
  final String countryCode;
  final String state;
  final String stateCode;
  final String city;
  final String zipCode;
  final String address;
  final String remarks;
  final bool isActive;

  Client({
    required this.id,
    required this.clientName,
    required this.companyName,
    required this.email,
    required this.phone,
    required this.country,
    required this.countryCode,
    required this.state,
    required this.stateCode,
    required this.city,
    required this.zipCode,
    required this.address,
    required this.remarks,
    required this.isActive,
  });

  factory Client.fromJson(Map<String, dynamic> json) {
    return Client(
      id: json['_id'] ?? '',
      clientName: json['clientName'] ?? '',
      companyName: json['companyName'] ?? '',
      email: json['email'] ?? '',
      phone: json['phoneNumber'] ?? '',
      country: json['country'] ?? '',
      countryCode: json['countryCode'] ?? '', // 🔒 SAFE
      state: json['state'] ?? '',
      stateCode: json['stateCode'] ?? '',     // 🔒 SAFE
      city: json['city'] ?? '',
      zipCode: json['zipCode'] ?? '',
      address: json['address'] ?? '',
      remarks: json['remarks'] ?? '',
      isActive: json['isActive'] ?? true,
    );
  }
}
