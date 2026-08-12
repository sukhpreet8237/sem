class SupervisorModel {
  final String id;
  final String fullName;
  final String gmail;
  final String mobileNumber;
  final String state;
  final String city;
  final String country;
  final String address;
  final String role;
  final bool isApproved;
  final String gender;

  final List<SupervisorExhibition> exhibitions;
  final List<SupervisorTransaction> transactions;

  SupervisorModel({
    required this.id,
    required this.fullName,
    required this.gmail,
    required this.mobileNumber,
    required this.state,
    required this.city,
    required this.country,
    required this.address,
    required this.role,
    required this.isApproved,
    required this.gender,
    required this.exhibitions,
    required this.transactions,
  });

  factory SupervisorModel.fromJson(Map<String, dynamic> json) {
    return SupervisorModel(
      id: json['_id'] ?? '',
      fullName: json['full_name'] ?? '',
      gmail: json['gmail'] ?? '',
      mobileNumber: (json['mobile_number'] ?? '').toString(),
      state: json['state'] ?? '',
      city: json['city'] ?? '',
      country: json['country'] ?? '',
      address: json['address'] ?? '',
      role: json['role'] ?? '',
      isApproved: json['isapproved'] ?? false,
      gender: json['gender'] ?? '',
      exhibitions: (json['exhibition'] as List? ?? [])
          .map((e) => SupervisorExhibition.fromJson(e))
          .toList(),
      transactions: (json['transactions'] as List? ?? [])
          .map((e) => SupervisorTransaction.fromJson(e))
          .toList(),
    );
  }

  int get totalTransactionAmount {
    return transactions.fold(
      0,
          (sum, item) => sum + item.totalAmount,
    );
  }
}

class SupervisorExhibition {
  final String id;
  final String name;
  final String venue;
  final String organiser;
  final String email;
  final String phone;
  final String startDate;
  final String endDate;
  final String country;
  final String state;
  final String city;
  final String zipCode;
  final String remarks;

  SupervisorExhibition({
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
  });

  factory SupervisorExhibition.fromJson(
      Map<String, dynamic> json) {
    return SupervisorExhibition(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      venue: json['venue'] ?? '',
      organiser: json['organiser'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      startDate: json['startDate'] ?? '',
      endDate: json['endDate'] ?? '',
      country: json['country'] ?? '',
      state: json['state'] ?? '',
      city: json['city'] ?? '',
      zipCode: json['zipCode'] ?? '',
      remarks: json['remarks'] ?? '',
    );
  }
}

class SupervisorTransaction {
  final String id;
  final String exhibitionName;
  final String supervisorName;
  final String category;
  final List<SupervisorPurposeDetail> purposes;
  final String paymentMode;
  final String remark;
  final String transactionDate;
  final int totalAmount;

  SupervisorTransaction({
    required this.id,
    required this.exhibitionName,
    required this.supervisorName,
    required this.category,
    required this.purposes,
    required this.paymentMode,
    required this.remark,
    required this.transactionDate,
    required this.totalAmount,
  });

  factory SupervisorTransaction.fromJson(
      Map<String, dynamic> json) {
    return SupervisorTransaction(
      id: json['_id'] ?? '',
      exhibitionName: json['exhibition_name'] ?? '',
      supervisorName: json['supervisor_name'] ?? '',
      category: json['category'] ?? '',
      purposes: (json['purposes'] as List? ?? [])
          .map((e) => SupervisorPurposeDetail.fromJson(e))
          .toList(),
      paymentMode: json['payment_mode'] ?? '',
      remark: json['remark'] ?? '',
      transactionDate: json['transaction_date'] ?? '',
      totalAmount: json['total_amount'] ?? 0,
    );
  }
}

class SupervisorPurposeDetail {
  final String purpose;
  final int amount;

  SupervisorPurposeDetail({
    required this.purpose,
    required this.amount,
  });

  factory SupervisorPurposeDetail.fromJson(
      Map<String, dynamic> json) {
    return SupervisorPurposeDetail(
      purpose: json['purpose'] ?? '',
      amount: json['amount'] ?? 0,
    );
  }
}



// ─── lib/features/auth/supervisor/supervisor_model.dart ───

// class SupervisorModel {
//   final String id;
//   final String name;
//   final String phone;
//   final String address;
//   final String email;
//   final int overallTotal;
//   final List<SupervisorExhibition> exhibitions;
//   final List<SupervisorTransaction> transactions;
//
//   SupervisorModel({
//     required this.id,
//     required this.name,
//     required this.phone,
//     required this.address,
//     required this.email,
//     this.overallTotal = 0,
//     this.exhibitions = const [],
//     this.transactions = const [],
//   });
//
//   factory SupervisorModel.fromJson(Map<String, dynamic> json) {
//     return SupervisorModel(
//       id: json['_id'] ?? '',
//       name: json['name'] ?? '',
//       phone: (json['phone_number'] ?? '').toString(),
//       address: json['address'] ?? '',
//       email: json['email'] ?? '',
//       overallTotal: (json['overall_total'] ?? 0).toInt(),
//       exhibitions: (json['exhibition'] as List? ?? [])
//           .map((e) => SupervisorExhibition.fromJson(e))
//           .toList(),
//       transactions: (json['transactions'] as List? ?? [])
//           .map((e) => SupervisorTransaction.fromJson(e))
//           .toList(),
//     );
//   }
// }
//
// // ── Exhibition embedded in Supervisor ─────────────────────────────────────
//
// class SupervisorExhibition {
//   final String id;
//   final String name;
//   final String venue;
//   final String city;
//   final String state;
//   final String startDate;
//   final String endDate;
//   final String organiser;
//
//   SupervisorExhibition({
//     required this.id,
//     required this.name,
//     required this.venue,
//     required this.city,
//     required this.state,
//     required this.startDate,
//     required this.endDate,
//     required this.organiser,
//   });
//
//   factory SupervisorExhibition.fromJson(Map<String, dynamic> json) {
//     return SupervisorExhibition(
//       id: json['_id'] ?? '',
//       name: json['name'] ?? '',
//       venue: json['venue'] ?? '',
//       city: json['city'] ?? '',
//       state: json['state'] ?? '',
//       startDate: _parseDate(json['startDate']),
//       endDate: _parseDate(json['endDate']),
//       organiser: json['organiser'] ?? '',
//     );
//   }
//
//   static String _parseDate(dynamic raw) {
//     if (raw == null || raw.toString().isEmpty) return '';
//     try {
//       final dt = DateTime.parse(raw.toString()).toLocal();
//       return '${dt.day.toString().padLeft(2, '0')} '
//           '${_month(dt.month)} ${dt.year}';
//     } catch (_) {
//       return raw.toString().split('T').first;
//     }
//   }
//
//   static String _month(int m) => const [
//     '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
//     'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
//   ][m];
// }
//
// // ── Transaction embedded in Supervisor ────────────────────────────────────
//
// class SupervisorTransaction {
//   final String id;
//   final String exhibitionName;
//   final String category;
//   final String paymentMode;
//   final String remark;
//   final String transactionDate;
//   final int totalAmount;
//   final List<SupervisorPurposeDetail> purposes;
//
//   SupervisorTransaction({
//     required this.id,
//     required this.exhibitionName,
//     required this.category,
//     required this.paymentMode,
//     required this.remark,
//     required this.transactionDate,
//     required this.totalAmount,
//     required this.purposes,
//   });
//
//   factory SupervisorTransaction.fromJson(Map<String, dynamic> json) {
//     return SupervisorTransaction(
//       id: json['_id'] ?? '',
//       exhibitionName: json['exhibition_name'] ?? '',
//       category: json['category'] ?? '',
//       paymentMode: json['payment_mode'] ?? '',
//       remark: json['remark'] ?? '',
//       transactionDate: _parseDate(json['transaction_date']),
//       totalAmount: (json['total_amount'] ?? 0).toInt(),
//       purposes: (json['porposes'] as List? ?? [])
//           .map((e) => SupervisorPurposeDetail.fromJson(e))
//           .toList(),
//     );
//   }
//
//   static String _parseDate(dynamic raw) {
//     if (raw == null || raw.toString().isEmpty) return '';
//     try {
//       final dt = DateTime.parse(raw.toString()).toLocal();
//       return '${dt.day.toString().padLeft(2, '0')} '
//           '${_month(dt.month)} ${dt.year}  •  '
//           '${dt.hour.toString().padLeft(2, '0')}:'
//           '${dt.minute.toString().padLeft(2, '0')}';
//     } catch (_) {
//       return raw.toString().split('T').first;
//     }
//   }
//
//   static String _month(int m) => const [
//     '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
//     'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
//   ][m];
// }
//
// class SupervisorPurposeDetail {
//   final String purpose;
//   final int amount;
//
//   SupervisorPurposeDetail({required this.purpose, required this.amount});
//
//   factory SupervisorPurposeDetail.fromJson(Map<String, dynamic> json) {
//     return SupervisorPurposeDetail(
//       purpose: json['purpose'] ?? '',
//       amount: (json['amount'] ?? 0).toInt(),
//     );
//   }
// }