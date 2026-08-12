import 'package:sem_group_new/features/auth/model/exhibition_model.dart';

class VendorDetail {

  final String id;
  final String vendorName;
  final String category;
  final String phoneNo;
  final String email;

  final List<VendorTransaction> transactions;
  final List<Exhibition> exhibitions;

  VendorDetail({
    required this.id,
    required this.vendorName,
    required this.category,
    required this.phoneNo,
    required this.email,
    required this.transactions,
    required this.exhibitions,
  });

  factory VendorDetail.fromJson(Map<String, dynamic> json) {

    return VendorDetail(

      id: json["_id"] ?? "",

      vendorName: json["vendorName"] ?? "",

      category: json["category"] ?? "",

      phoneNo: json["phoneNo"] ?? "",

      email: json["email"] ?? "",

      transactions: (json["transactions"] as List? ?? [])
          .map((e) => VendorTransaction.fromJson(e))
          .toList(),

      exhibitions: (json["exhibition"] as List? ?? [])
          .map((e) => Exhibition.fromJson(e))
          .toList(),
    );
  }
}

class VendorTransaction {

  final String id;

  final String exhibitionName;

  final String category;

  final List<TransactionPurpose> purposes;

  final String vendorName;

  final String paymentMode;

  final String remark;

  final DateTime transactionDate;

  final double totalAmount;

  VendorTransaction({

    required this.id,

    required this.exhibitionName,

    required this.category,

    required this.purposes,

    required this.vendorName,

    required this.paymentMode,

    required this.remark,

    required this.transactionDate,

    required this.totalAmount,
  });

  factory VendorTransaction.fromJson(Map<String,dynamic> json){

    return VendorTransaction(

      id: json["_id"] ?? "",

      exhibitionName: json["exhibition_name"] ?? "",

      category: json["category"] ?? "",

      purposes: (json["purposes"] as List? ?? [])
          .map((e)=>TransactionPurpose.fromJson(e))
          .toList(),

      vendorName: json["vendor_name"] ?? "",

      paymentMode: json["payment_mode"] ?? "",

      remark: json["remark"] ?? "",

      transactionDate:
      DateTime.parse(json["transaction_date"]).toLocal(),

      totalAmount:
      (json["total_amount"] ?? 0).toDouble(),
    );
  }
}

class TransactionPurpose {

  final String purpose;

  final double amount;

  TransactionPurpose({

    required this.purpose,

    required this.amount,
  });

  factory TransactionPurpose.fromJson(
      Map<String,dynamic> json){

    return TransactionPurpose(

      purpose: json["purpose"] ?? "",

      amount:
      (json["amount"] ?? 0).toDouble(),
    );
  }
}