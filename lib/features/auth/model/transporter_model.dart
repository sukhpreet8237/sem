// class TransporterModel {
//   final String id;
//   final String name;
//   final String country;
//   final String state;
//   final String city;
//   final String address;
//   final String phone;
//   final String payment;
//
//   TransporterModel({
//     required this.id,
//     required this.name,
//     required this.country,
//     required this.state,
//     required this.city,
//     required this.address,
//     required this.phone,
//     required this.payment,
// });
//
//   factory TransporterModel.fromJson(Map<String, dynamic> json) {
//     return TransporterModel(
//       id: json['_id'],
//       name: json['transporter_name'],
//       country: json['country'],
//       state: json['state'],
//       city: json['city'],
//       address: json['address'],
//       phone: json['phone_number'],
//       payment: json['payment'] ?? "",
//     );
//   }
//
// }





// ─── lib/features/auth/model/transporter_model.dart ───

class TransporterModel {
  final String id;
  final String name;
  final String country;
  final String state;
  final String city;
  final String address;
  final String phone;
  final String payment;
  final int overallTotal;
  final List<TransporterExhibition> exhibitions;
  final List<TransporterTransaction> transactions;

  TransporterModel({
    required this.id,
    required this.name,
    required this.country,
    required this.state,
    required this.city,
    required this.address,
    required this.phone,
    required this.payment,
    this.overallTotal = 0,
    this.exhibitions = const [],
    this.transactions = const [],
  });

  factory TransporterModel.fromJson(Map<String, dynamic> json) {
    return TransporterModel(
      id: json['_id'] ?? '',
      name: json['transporter_name'] ?? '',
      country: json['country'] ?? '',
      state: json['state'] ?? '',
      city: json['city'] ?? '',
      address: json['address'] ?? '',
      phone: (json['phone_number'] ?? '').toString(),
      payment: json['payment'] ?? '',
      overallTotal: (json['overall_total'] ?? 0).toInt(),
      exhibitions: (json['exhibition'] as List? ?? [])
          .map((e) => TransporterExhibition.fromJson(e))
          .toList(),
      transactions: (json['transactions'] as List? ?? [])
          .map((e) => TransporterTransaction.fromJson(e))
          .toList(),
    );
  }
}

// ── Exhibition embedded in Transporter ────────────────────────────────────

class TransporterExhibition {
  final String id;
  final String name;
  final String venue;
  final String city;
  final String state;
  final String startDate;
  final String endDate;
  final String organiser;

  TransporterExhibition({
    required this.id,
    required this.name,
    required this.venue,
    required this.city,
    required this.state,
    required this.startDate,
    required this.endDate,
    required this.organiser,
  });

  factory TransporterExhibition.fromJson(Map<String, dynamic> json) {
    return TransporterExhibition(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      venue: json['venue'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      startDate: _parseDate(json['startDate']),
      endDate: _parseDate(json['endDate']),
      organiser: json['organiser'] ?? '',
    );
  }

  static String _parseDate(dynamic raw) {
    if (raw == null || raw.toString().isEmpty) return '';
    try {
      final dt = DateTime.parse(raw.toString()).toLocal();
      return '${dt.day.toString().padLeft(2, '0')} '
          '${_month(dt.month)} ${dt.year}';
    } catch (_) {
      return raw.toString().split('T').first;
    }
  }

  static String _month(int m) => const [
    '',
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ][m];
}

// ── Transaction embedded in Transporter ───────────────────────────────────

class TransporterTransaction {
  final String id;
  final String exhibitionName;
  final String category;
  final String paymentMode;
  final String remark;
  final String transactionDate;
  final int totalAmount;
  final String? vehicleNumber;
  final List<TransporterPurposeDetail> purposes;

  TransporterTransaction({
    required this.id,
    required this.exhibitionName,
    required this.category,
    required this.paymentMode,
    required this.remark,
    required this.transactionDate,
    required this.totalAmount,
    this.vehicleNumber,
    required this.purposes,
  });

  // factory TransporterTransaction.fromJson(Map<String, dynamic> json) {
  //   return TransporterTransaction(
  //     id: json['_id'] ?? '',
  //     exhibitionName: json['exhibition_name'] ?? '',
  //     category: json['category'] ?? '',
  //     paymentMode: json['payment_mode'] ?? '',
  //     remark: json['remark'] ?? '',
  //     transactionDate: _parseDate(json['transaction_date']),
  //     totalAmount: (json['total_amount'] ?? 0).toInt(),
  //     vehicleNumber: json['vechle_number'],
  //     purposes: (json['porposes'] as List? ?? [])
  //         .map((e) => TransporterPurposeDetail.fromJson(e))
  //         .toList(),
  //   );
  // }

  factory TransporterTransaction.fromJson(
      Map<String, dynamic> json) {

    return TransporterTransaction(

      id: json['_id'] ?? '',

      exhibitionName: json['exhibition_name'] ?? '',

      category: json['category'] ?? '',

      paymentMode: json['payment_mode'] ?? '',

      remark: json['remark'] ?? '',

      transactionDate: _parseDate(json['transaction_date'],
      ),

      totalAmount: (json['total_amount'] ?? 0).toInt(),

      /// ✅ FIXED
      vehicleNumber: json['vehicle_number'],

      /// ✅ FIXED
      purposes: (json['purposes'] as List? ?? []).map((e) => TransporterPurposeDetail.fromJson(e),
      ).toList(),
    );
  }



  static String _parseDate(dynamic raw) {
    if (raw == null || raw.toString().isEmpty) return '';
    try {
      final dt = DateTime.parse(raw.toString()).toLocal();
      return '${dt.day.toString().padLeft(2, '0')} '
          '${_month(dt.month)} ${dt.year}  •  '
          '${dt.hour.toString().padLeft(2, '0')}:'
          '${dt.minute.toString().padLeft(2, '0')}';
    } catch (_) {
      return raw.toString().split('T').first;
    }
  }

  static String _month(int m) => const [
    '',
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ][m];
}

class TransporterPurposeDetail {
  final String purpose;
  final int amount;

  TransporterPurposeDetail({required this.purpose, required this.amount});

  factory TransporterPurposeDetail.fromJson(Map<String, dynamic> json) {
    return TransporterPurposeDetail(
      purpose: json['purpose'] ?? '',
      amount: (json['amount'] ?? 0).toInt(),
    );
  }
}





class TransporterDealModel {

  final String id;

  final String exhibitionName;

  final String vehicleNo;

  final int totalAmount;

  final String createdAt;

  final String remarks;

  final List<TransporterDealPurpose>
  purposes;

  TransporterDealModel({

    required this.id,
    required this.exhibitionName,
    required this.vehicleNo,
    required this.totalAmount,
    required this.createdAt,
    required this.remarks,
    required this.purposes,
  });

  factory TransporterDealModel
      .fromJson(
      Map<String, dynamic> json,
      ) {

    return TransporterDealModel(

      id: json['_id'] ?? '',

      exhibitionName:
      json['exhibition']
      ?['name'] ??
          '',

      vehicleNo:
      json['vehicleNo'] ??
          '',

      totalAmount:
      (json['totalAmount'] ??
          0)
          .toInt(),

      remarks:
      json['remarks'] ?? '',

      createdAt:
      json['createdAt'] ?? '',

      purposes:
      (json['purposes']
      as List? ??
          [])
          .map(
            (e) =>
            TransporterDealPurpose
                .fromJson(
              e,
            ),
      )
          .toList(),
    );
  }
}

class TransporterDealPurpose {

  final String purpose;

  final int amount;

  TransporterDealPurpose({

    required this.purpose,
    required this.amount,
  });

  factory TransporterDealPurpose
      .fromJson(
      Map<String, dynamic> json,
      ) {

    return TransporterDealPurpose(

      purpose:
      json['purpose'] ?? '',

      amount:
      (json['amount'] ?? 0)
          .toInt(),
    );
  }
}