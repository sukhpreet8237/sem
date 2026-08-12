// ─── lib/features/auth/model/labour_model.dart ───

import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
import 'package:sem_group_new/features/auth/model/labour_stall_model.dart';

class Labour {
  final String id;
  final String name;
  final String phoneNumber;
  final String address;
  final int overallTotal;
  final int overallPaid;
  final int overallPending;
  final List<LabourExhibition> exhibitions;
  final List<LabourTransaction> transactions;
  final String labourType;

  Labour({
    required this.id,
    required this.name,
    required this.phoneNumber,
    required this.address,
    this.overallTotal = 0,
    this.overallPaid = 0,
    this.overallPending = 0,
    this.exhibitions = const [],
    this.transactions = const [],
    required this.labourType,

  });

  factory Labour.fromJson(Map<String, dynamic> json) {
    return Labour(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      phoneNumber: (json['phone_number'] ?? '').toString(),
      address: json['address'] ?? '',
      overallTotal: (json['overall_total'] ?? 0).toInt(),
      overallPaid: (json['overall_paid'] ?? 0).toInt(),
      overallPending: (json['overall_pending'] ?? 0).toInt(),
      exhibitions: (json['exhibition'] as List? ?? [])
          .map((e) => LabourExhibition.fromJson(e))
          .toList(),
      transactions: (json['transactions'] as List? ?? [])
          .whereType<Map<String, dynamic>>()
          .map((e) => LabourTransaction.fromJson(e))
          .toList(),
      labourType: json['labour_type'] ?? '',
    );
  }
}

// ── Exhibition embedded in Labour ─────────────────────────────────────────────

class LabourExhibition {
  /// This is the labour-exhibition entry _id
  /// Example: 6a7060a80ea8550c47b20156
  final String id;

  /// Actual exhibition
  final Exhibition exhibition;

  /// Stalls belonging to this labour + exhibition
  final List<LabourStall> stalls;

  final int totalAgreementAmount;
  final int totalPaid;
  final int totalRemaining;

  const LabourExhibition({
    required this.id,
    required this.exhibition,
    required this.stalls,
    required this.totalAgreementAmount,
    required this.totalPaid,
    required this.totalRemaining,
  });

  factory LabourExhibition.fromJson(Map<String, dynamic> json) {
    return LabourExhibition(
      id: json['_id']?.toString() ?? '',

      exhibition: Exhibition.fromJson(
        json['exhibition'] ?? {},
      ),

      stalls: (json['stalls'] as List? ?? [])
          .whereType<Map<String, dynamic>>()
          .map((e) => LabourStall.fromJson(e))
          .toList(),

      totalAgreementAmount:
      (json['total_agreement_amount'] as num?)?.toInt() ?? 0,

      totalPaid:
      (json['total_paid'] as num?)?.toInt() ?? 0,

      totalRemaining:
      (json['total_remaining'] as num?)?.toInt() ?? 0,
    );
  }
}

// ── Transaction embedded in Labour ────────────────────────────────────────────

class LabourTransaction {
  final String id;
  final String exhibitionName;
  final String labourName;
  final String category;
  final String paymentMode;
  final String remark;
  final String transactionDate;
  final int totalAmount;
  final int pendingAmount;
  final List<PurposeDetail> purposes;

  LabourTransaction({
    required this.id,
    required this.exhibitionName,
    required this.labourName,
    required this.category,
    required this.paymentMode,
    required this.remark,
    required this.transactionDate,
    required this.totalAmount,
    required this.pendingAmount,
    required this.purposes,
  });

  factory LabourTransaction.fromJson(Map<String, dynamic> json) {
    return LabourTransaction(
      id: json['_id'] ?? '',
      exhibitionName: json['exhibition_name'] ?? '',
      labourName: json['labour_name'] ?? '',
      category: json['category'] ?? '',
      paymentMode: json['payment_mode'] ?? '',
      remark: json['remark'] ?? '',
      transactionDate: _parseDate(json['transaction_date']),
      totalAmount: (json['total_amount'] ?? 0).toInt(),
      pendingAmount: (json['pending_amount'] ?? 0).toInt(),
      // API key is 'purposes' (fixing the old 'porposes' typo)
      purposes: (json['purposes'] as List? ?? [])
          .map((e) => PurposeDetail.fromJson(e))
          .toList(),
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
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec'
  ][m];
}

class PurposeDetail {
  final String purpose;
  final int amount;

  PurposeDetail({required this.purpose, required this.amount});

  factory PurposeDetail.fromJson(Map<String, dynamic> json) {
    return PurposeDetail(
      purpose: json['purpose'] ?? '',
      amount: (json['amount'] ?? 0).toInt(),
    );
  }
}




// ─── lib/features/auth/model/labour_model.dart ───

// class Labour {
//   final String id;
//   final String name;
//   final String phoneNumber;
//   final String address;
//   final int overallTotal;
//   final List<LabourExhibition> exhibitions;
//   final List<LabourTransaction> transactions;
//
//   Labour({
//     required this.id,
//     required this.name,
//     required this.phoneNumber,
//     required this.address,
//     this.overallTotal = 0,
//     this.exhibitions = const [],
//     this.transactions = const [],
//   });
//
//   factory Labour.fromJson(Map<String, dynamic> json) {
//     return Labour(
//       id: json['_id'] ?? '',
//       name: json['name'] ?? '',
//       phoneNumber: (json['phone_number'] ?? '').toString(),
//       address: json['address'] ?? '',
//       overallTotal: (json['overall_total'] ?? 0).toInt(),
//       exhibitions: (json['exhibition'] as List? ?? [])
//           .map((e) => LabourExhibition.fromJson(e))
//           .toList(),
//       transactions: (json['transactions'] as List? ?? [])
//           .map((e) => LabourTransaction.fromJson(e))
//           .toList(),
//     );
//   }
// }
//
// // ── Exhibition embedded in Labour ─────────────────────────────────────────
//
// class LabourExhibition {
//   final String id;
//   final String name;
//   final String venue;
//   final String city;
//   final String state;
//   final String startDate;
//   final String endDate;
//   final String organiser;
//
//   LabourExhibition({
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
//   factory LabourExhibition.fromJson(Map<String, dynamic> json) {
//     return LabourExhibition(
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
// // ── Transaction embedded in Labour ────────────────────────────────────────
//
// class LabourTransaction {
//   final String id;
//   final String exhibitionName;
//   final String category;
//   final String paymentMode;
//   final String remark;
//   final String transactionDate;
//   final int totalAmount;
//   final List<PurposeDetail> purposes;
//
//   LabourTransaction({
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
//   factory LabourTransaction.fromJson(Map<String, dynamic> json) {
//     return LabourTransaction(
//       id: json['_id'] ?? '',
//       exhibitionName: json['exhibition_name'] ?? '',
//       category: json['category'] ?? '',
//       paymentMode: json['payment_mode'] ?? '',
//       remark: json['remark'] ?? '',
//       transactionDate: _parseDate(json['transaction_date']),
//       totalAmount: (json['total_amount'] ?? 0).toInt(),
//       purposes: (json['porposes'] as List? ?? [])
//           .map((e) => PurposeDetail.fromJson(e))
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
// class PurposeDetail {
//   final String purpose;
//   final int amount;
//
//   PurposeDetail({required this.purpose, required this.amount});
//
//   factory PurposeDetail.fromJson(Map<String, dynamic> json) {
//     return PurposeDetail(
//       purpose: json['purpose'] ?? '',
//       amount: (json['amount'] ?? 0).toInt(),
//     );
//   }
// }