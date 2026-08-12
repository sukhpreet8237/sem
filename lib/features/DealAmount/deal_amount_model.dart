  class DealPurpose {
     final String purpose;
     final int amount;
     const DealPurpose({
     required this.purpose,
     required this.amount,
  });
     factory DealPurpose.fromJson(Map<String, dynamic> json) {
       return DealPurpose(
         purpose: (json['purpose'] ?? '')
             .toString()
             .trim()
             .toLowerCase(),
         amount: (json['amount'] as num?)?.toInt() ?? 0,
       );
     }

  //  factory DealPurpose.fromJson(Map<String, dynamic> json) {
  //     return DealPurpose(
  //     purpose: json['purpose'] ?? '',
  //     amount: (json['amount'] as num?)?.toInt() ?? 0,
  //   );
  // }
  Map<String, dynamic> toJson() => {
    'purpose': purpose,
    'amount': amount,
  };
 }
  class DealAmount {
    final String id;
    final List<DealPurpose> purposes;
    final int totalAmount;
    final String exhibitionId;
    final String remarks;
    const DealAmount({
    required this.id,
    required this.purposes,
    required this.totalAmount,
    required this.exhibitionId,
    required this.remarks,
 });
  factory DealAmount.fromJson(Map<String, dynamic> json) {
    final exhibition = json['exhibition'];
    return DealAmount(
    id: json['_id'] ?? '',

      exhibitionId: exhibition is Map<String, dynamic>
          ? (exhibition['_id'] ?? '')
          : (exhibition?.toString() ?? ''),

    purposes: (json['purposes'] as List<dynamic>? ?? [])
    .map((e) => DealPurpose.fromJson(e))
    .toList(),
     totalAmount: (json['totalAmount'] as num?)?.toInt() ?? 0,
     remarks: json['remarks'] ?? '',
 );
 }
 }
   class DealAmountEntry {
    final String purpose;
    final int amount;
    const DealAmountEntry({
    required this.purpose,
    required this.amount,
  });
  Map<String, dynamic> toJson() => {
  'purpose': purpose,
  'amount': amount,
  };
  }
  const kDealAmountPurposes = [
  'food',
  'loading',
  'unloading',
  'transportation',
  'other',
  'labour',
  'travel',
  'stay',
  'misc',
  'material',
  ];
  const kPurposeLabels = {
  'food': 'Food',
  'loading': 'Loading',
  'unloading': 'Unloading',
  'transportation': 'Transportation',
  'other': 'Other',
  'labour': 'Labour',
  'travel': 'Travel',
  'stay': 'Stay',
  'misc': 'Misc',
  'material': 'Material',
  };
  const kPurposeIcons = {
  'food': '🍽️',
  'loading': '📦',
  'unloading': '🚛',
  'transportation': '🚌',
  'other': '📋',
  'labour': '👷',
  'travel': '✈️',
  'stay': '🏨',
  'misc': '🔧',
  'material': '🧱',
  };





// ─── lib/features/DealAmount/deal_amount_model.dart ───

// class DealAmount {
//   final String id;
//   final String dealAmountPurpose;
//   final int dealAmount;
//
//   const DealAmount({
//     required this.id,
//     required this.dealAmountPurpose,
//     required this.dealAmount,
//   });
//
//   factory DealAmount.fromJson(Map<String, dynamic> json) {
//     return DealAmount(
//       id: json['_id'] ?? '',
//       dealAmountPurpose: json['deal_amount_purpose'] ?? '',
//       dealAmount: (json['deal_amount'] as num?)?.toInt() ?? 0,
//     );
//   }
//
//   Map<String, dynamic> toJson() => {
//     '_id': id,
//     'deal_amount_purpose': dealAmountPurpose,
//     'deal_amount': dealAmount,
//   };
// }
//
// // ── New: represents one row in the "add multiple" form ──
// class DealAmountEntry {
//   final String purpose;
//   final int amount;
//
//   const DealAmountEntry({required this.purpose, required this.amount});
//
//   Map<String, dynamic> toJson() => {
//     'deal_amount_purpose': purpose,
//     'deal_amount': amount,
//   };
// }
//
// const kDealAmountPurposes = [
//   'food', 'loading', 'unloading', 'transportation',
//   'other', 'labour', 'travel', 'Stay', 'Misc', 'material',
// ];
//
// const kPurposeLabels = {
//   'food': 'Food', 'loading': 'Loading', 'unloading': 'Unloading',
//   'transportation': 'Transportation', 'other': 'Other', 'labour': 'Labour',
//   'travel': 'Travel', 'Stay': 'Stay', 'Misc': 'Misc', 'material': 'Material',
// };
//
// const kPurposeIcons = {
//   'food': '🍽️', 'loading': '📦', 'unloading': '🚛',
//   'transportation': '🚌', 'other': '📋', 'labour': '👷',
//   'travel': '✈️', 'Stay': '🏨', 'Misc': '🔧', 'material': '🧱',
// };