class TransporterSummaryModel {
  final TransporterInfo transporter;
  final List<TransporterSummaryExhibition> byExhibition;
  final TransporterSummaryTotals totals;

  TransporterSummaryModel({
    required this.transporter,
    required this.byExhibition,
    required this.totals,
  });

  factory TransporterSummaryModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return TransporterSummaryModel(
      transporter: TransporterInfo.fromJson(
        json['transporter'] ?? {},
      ),
      byExhibition: (json['byExhibition'] as List? ?? [])
          .map(
            (e) => TransporterSummaryExhibition.fromJson(
          Map<String, dynamic>.from(e),
        ),
      )
          .toList(),
      totals: TransporterSummaryTotals.fromJson(
        json['totals'] ?? {},
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'transporter': transporter.toJson(),
      'byExhibition':
      byExhibition.map((e) => e.toJson()).toList(),
      'totals': totals.toJson(),
    };
  }
}


// ============================================================
// TRANSPORTER INFO
// ============================================================

class TransporterInfo {
  final String id;
  final String name;
  final String phoneNumber;

  TransporterInfo({
    required this.id,
    required this.name,
    required this.phoneNumber,
  });

  factory TransporterInfo.fromJson(
      Map<String, dynamic> json,
      ) {
    return TransporterInfo(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      phoneNumber:
      json['phone_number']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone_number': phoneNumber,
    };
  }
}


// ============================================================
// BY EXHIBITION
// ============================================================

class TransporterSummaryExhibition {
  final String exhibitionId;
  final String exhibitionName;

  final num dealAmount;
  final num recordedAmount;
  final num pendingAmount;

  final List<TransporterPurpose> purposes;

  TransporterSummaryExhibition({
    required this.exhibitionId,
    required this.exhibitionName,
    required this.dealAmount,
    required this.recordedAmount,
    required this.pendingAmount,
    required this.purposes,
  });

  factory TransporterSummaryExhibition.fromJson(
      Map<String, dynamic> json,
      ) {
    return TransporterSummaryExhibition(
      exhibitionId:
      json['exhibition_id']?.toString() ?? '',
      exhibitionName:
      json['exhibition_name']?.toString() ?? '',

      dealAmount: json['deal_amount'] ?? 0,
      recordedAmount: json['recorded_amount'] ?? 0,
      pendingAmount: json['pending_amount'] ?? 0,

      purposes: (json['purposes'] as List? ?? [])
          .map(
            (e) => TransporterPurpose.fromJson(
          Map<String, dynamic>.from(e),
        ),
      )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'exhibition_id': exhibitionId,
      'exhibition_name': exhibitionName,
      'deal_amount': dealAmount,
      'recorded_amount': recordedAmount,
      'pending_amount': pendingAmount,
      'purposes':
      purposes.map((e) => e.toJson()).toList(),
    };
  }
}


// ============================================================
// PURPOSE
// ============================================================

class TransporterPurpose {
  final String purpose;
  final num amount;

  TransporterPurpose({
    required this.purpose,
    required this.amount,
  });

  factory TransporterPurpose.fromJson(
      Map<String, dynamic> json,
      ) {
    return TransporterPurpose(
      purpose: json['purpose']?.toString() ?? '',
      amount: json['amount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'purpose': purpose,
      'amount': amount,
    };
  }
}


// ============================================================
// TOTALS
// ============================================================

class TransporterSummaryTotals {
  final num dealAmount;
  final num recordedAmount;
  final num pendingAmount;

  TransporterSummaryTotals({
    required this.dealAmount,
    required this.recordedAmount,
    required this.pendingAmount,
  });

  factory TransporterSummaryTotals.fromJson(
      Map<String, dynamic> json,
      ) {
    return TransporterSummaryTotals(
      dealAmount: json['deal_amount'] ?? 0,
      recordedAmount:
      json['recorded_amount'] ?? 0,
      pendingAmount: json['pending_amount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'deal_amount': dealAmount,
      'recorded_amount': recordedAmount,
      'pending_amount': pendingAmount,
    };
  }
}