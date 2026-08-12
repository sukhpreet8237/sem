// ─── lib/features/auth/model/transaction_model.dart ───

class PurposeEntry {
  final String purpose;
  final double amount;

  PurposeEntry({required this.purpose, required this.amount});

  Map<String, dynamic> toJson() => {
    'purpose': purpose,
    'amount': amount,
  };
}

class TransactionModel {
  final String exhibition;
  final String paymentBy;
  final String category;
  final String? labourId;
  final String? vendorId;
  final String? vendorName;
  final String? labourName;
  final String? transporterId;
  final String? transporterName;
  final String? supervisorId;
  final String? supervisorName;
  final List<PurposeEntry> purposes;
  final String paymentMode;
  final String remark;
  final String transactionDate;
  final String? vehicleNumber;
  final String? stallId;


  TransactionModel({
    required this.exhibition,
    required this.paymentBy,
    required this.category,
    this.labourId,
    this.labourName,
    this.transporterId,
    this.transporterName,
    this.supervisorId,
    this.supervisorName,
    required this.purposes,
    required this.paymentMode,
    required this.remark,
    required this.transactionDate,
    this.vehicleNumber,
    this.vendorId,
    this.vendorName,
    this.stallId,
  });

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      'exhibition': exhibition,
      'payment_by': paymentBy,
      'category': category,
      'purposes': purposes.map((e) => e.toJson()).toList(),
      'payment_mode': paymentMode,
      'remark': remark,
      'transaction_date': transactionDate,
    };

    // LABOUR
    if (category == 'labour') {
      map['labour'] = labourId;
      map['labour_name'] = labourName;

      // Send selected stall ID
      if (stallId != null && stallId!.isNotEmpty) {
        map['stall'] = stallId;
      }
    }

    // TRANSPORTER
    else if (category == 'transporter') {
      map['transporter'] = transporterId;
      map['transporter_name'] = transporterName;
      map['vehicle_number'] = vehicleNumber;
    }

    // SUPERVISOR
    else if (category == 'supervisor') {
      map['supervisor'] = supervisorId;
      map['supervisor_name'] = supervisorName;
    }

    // VENDOR
    else if (category == 'vendor') {
      map['vendor'] = vendorId;
      map['vendor_name'] = vendorName;
    }

    return map;
  }


  // Map<String, dynamic> toJson() {
  //   final map = <String, dynamic>{
  //     'exhibition': exhibition,
  //     'payment_by': paymentBy,
  //     'category': category,
  //     'porposes': purposes.map((e) => e.toJson()).toList(),
  //     'payment_mode': paymentMode,
  //     'remark': remark,
  //     'transaction_date': transactionDate,
  //     'vechle_number': vehicleNumber,
  //   };
  //
  //   // ✅ Conditionally add person fields based on category
  //   if (category == 'labour') {
  //     map['labour'] = labourId;
  //     map['labour_name'] = labourName;
  //    } else if (category == 'transporter') {   // ✅ was 'transport'
  // map['transporter'] = transporterId;
  // map['transporter_name'] = transporterName;
  // map['vechle_number'] = vehicleNumber;
  //
  //   // else if (category == 'transport') {
  //   //   map['transporter'] = transporterId;
  //   //   map['transporter_name'] = transporterName;
  //   //   map['vechle_number'] = vehicleNumber;
  //   // } else if (category == 'supervisor') {
  //     map['supervisor'] = supervisorId;
  //     map['supervisor_name'] = supervisorName;
  //   }
  //
  //   return map;
  // }
}