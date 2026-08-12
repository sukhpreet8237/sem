import 'client_model.dart';

class Exhibition {
  final String id;
  final String name;
  final String venue;
  final String organiser;
  final String email;
  final String phone;
  final DateTime startDate;
  final DateTime endDate;
  final String country;
  final String state;
  final String city;
  final String zipCode;
  final String remarks;
  final List<Client> clients;

  Exhibition({
    required this.id,
    required this.name,
    required this.venue,
    required this.organiser,
    required this.email,
    required this.phone,
    required this.startDate,
    required this.endDate,
    required this.country,
    required this.state,
    required this.city,
    required this.zipCode,
    required this.remarks,
    required this.clients,
  });

  factory Exhibition.fromJson(Map<String, dynamic> json) {
    final rawClients = json['client'];

    return Exhibition(
      // id: json['_id'] ?? '',
      // name: json['name'] ?? '',
      // venue: json['venue'] ?? '',
      // organiser: json['organiser'] ?? '',
      // email: json['email'] ?? '',
      // phone: json['phone'] ?? '',

      id: json['_id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      venue: json['venue']?.toString() ?? '',
      organiser: json['organiser']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      country: json['country']?.toString() ?? '',
      state: json['state']?.toString() ?? '',
      city: json['city']?.toString() ?? '',
      zipCode: json['zipCode']?.toString() ?? '',
      remarks: json['remarks']?.toString() ?? '',

      startDate: (DateTime.tryParse(json['startDate']?.toString() ?? '') ??
          DateTime(2000, 1, 1)).toLocal(),

      endDate: (DateTime.tryParse(json['endDate']?.toString() ?? '') ??
          DateTime(2000, 1, 1)).toLocal(),

      // startDate: DateTime.parse(json['startDate']),
      // endDate: DateTime.parse(json['endDate']),
      // country: json['country'] ?? '',
      // state: json['state'] ?? '',
      // city: json['city'] ?? '',
      // zipCode: json['zipCode'] ?? '',
      // remarks: json['remarks'] ?? '',

      /// 🔥 BULLETPROOF CLIENT PARSING
      clients: rawClients is List
          ? rawClients
          .whereType<Map<String, dynamic>>() // ignore invalid items
          .map((e) => Client.fromJson(e))
          .toList()
          : [],
    );
  }
}


// ── Lightweight client model for the /clients endpoint ──
class ExhibitionClient {
  final String id;
  final String clientName;
  final String companyName;
  final String phone;
  final String city;

  ExhibitionClient({
    required this.id,
    required this.clientName,
    required this.companyName,
    required this.phone,
    required this.city,
  });

  factory ExhibitionClient.fromJson(Map<String, dynamic> json) {
    return ExhibitionClient(
      id: json["clientId"] ?? "",
      clientName: json['clientName'] ?? '',
      companyName: json['companyName'] ?? '',
      phone: json['phone'] ?? '',
      city: json['city'] ?? '',
    );
  }
}





// import 'package:sem_group_new/features/auth/model/client_model.dart' show Client;
//
// import 'client_model.dart';
// import 'client_model.dart';
//
// class Exhibition {
//   final String id;
//   final String name;
//   final String venue;
//   final String organiser;
//   final String email;
//   final String phone;
//   final DateTime startDate;
//   final DateTime endDate;
//   final String country;
//   final String state;
//   final String city;
//   final String zipCode;
//   final String remarks;
//
//   // 🔑 SAFE
//   final List<Client> clients;
//
//   Exhibition({
//     required this.id,
//     required this.name,
//     required this.venue,
//     required this.organiser,
//     required this.email,
//     required this.phone,
//     required this.startDate,
//     required this.endDate,
//     required this.country,
//     required this.state,
//     required this.city,
//     required this.zipCode,
//     required this.remarks,
//     required this.clients,
//   });
//
//   factory Exhibition.fromJson(Map<String, dynamic> json) {
//     final clientRaw = json['client'];
//
//     return Exhibition(
//       id: json['_id'],
//       name: json['name'],
//       venue: json['venue'],
//       organiser: json['organiser'],
//       email: json['email'],
//       phone: json['phone'],
//       startDate: DateTime.parse(json['startDate']),
//       endDate: DateTime.parse(json['endDate']),
//       country: json['country'],
//       state: json['state'],
//       city: json['city'],
//       zipCode: json['zipCode'],
//       remarks: json['remarks'],
//
//       // ✅ THIS FIXES EVERYTHING
//       clients: clientRaw is List
//           ? clientRaw
//           .whereType<Map<String, dynamic>>() // ignore IDs
//           .map((e) => Client.fromJson(e))
//           .toList()
//           : [],
//     );
//   }
// }
