import 'package:sem_group_new/features/auth/model/exhibition_model.dart';

class ClientExhibition {

  final String id;

  final Exhibition exhibition;

  final List<Stall> stalls;

  final double totalDealAmount;

  final double totalPaid;

  final double totalRemaining;

  ClientExhibition({

    required this.id,

    required this.exhibition,

    required this.stalls,

    required this.totalDealAmount,

    required this.totalPaid,

    required this.totalRemaining,
  });


  factory ClientExhibition.fromJson(Map<String, dynamic> json) {

    final exhibitionJson = json["exhibition"];

    final stalls = (json["stalls"] as List? ?? [])
        .map((e) => Stall.fromJson(e))
        .toList();

    return ClientExhibition(

      id: exhibitionJson?["_id"] ?? "",

      exhibition: Exhibition.fromJson(
        exhibitionJson ?? {},
      ),

      stalls: stalls,


  // factory ClientExhibition.fromJson(Map<String, dynamic> json) {
  //
  //   final stalls = (json["stalls"] as List)
  //       .map((e) => Stall.fromJson(e))
  //       .toList();
  //
  //   return ClientExhibition(
  //
  //     // ✅ Exhibition id
  //     id: json["exhibition"]["_id"],
  //
  //     exhibition: Exhibition.fromJson(json["exhibition"]),
  //
  //     stalls: stalls,

      // ✅ Calculate totals from stalls
      totalDealAmount: stalls.fold(
        0.0,
            (sum, stall) => sum + stall.dealAmount,
      ),

      totalPaid: stalls.fold(
        0.0,
            (sum, stall) => sum + stall.totalPaid,
      ),

      totalRemaining: stalls.fold(
        0.0,
            (sum, stall) => sum + stall.remainingPayment,
      ),
    );
  }
}





class Stall {

  final String id;

  final String stallNo;
  final String stallName;
  final String stallSize;

  final double dealAmount;
  final double advancePayment;
  final double receivedPayment;
  final double totalPaid;
  final double remainingPayment;

  const Stall({
    required this.id,
    required this.stallNo,
    required this.stallName,
    required this.stallSize,
    required this.dealAmount,
    required this.advancePayment,
    required this.receivedPayment,
    required this.totalPaid,
    required this.remainingPayment,
  });

  //factory Stall.fromJson(Map<String,dynamic> json){

    factory Stall.fromJson(Map<String, dynamic> json) {
      return Stall(
        id: json["_id"]?.toString() ?? "",
        stallNo: json["stall_no"]?.toString() ?? "",
        stallName: json["stall_name"]?.toString() ?? "",
        stallSize: json["stall_size"]?.toString() ?? "",
        dealAmount: (json["deal_amount"] ?? 0).toDouble(),
        advancePayment: (json["advance_payment"] ?? 0).toDouble(),
        receivedPayment: (json["received_payment"] ?? 0).toDouble(),
        totalPaid: (json["total_paid"] ?? 0).toDouble(),
        remainingPayment: (json["remaining_payment"] ?? 0).toDouble(),
      );


    // return Stall(
    //   id: json["_id"],
    //
    //   stallNo: json["stall_no"] ?? "",
    //
    //   stallName: json["stall_name"] ?? "",
    //
    //   stallSize: json["stall_size"] ?? "",
    //
    //   dealAmount: (json["deal_amount"] ?? 0).toDouble(),
    //
    //   advancePayment: (json["advance_payment"] ?? 0).toDouble(),
    //
    //   receivedPayment: (json["received_payment"] ?? 0).toDouble(),
    //
    //   totalPaid: (json["total_paid"] ?? 0).toDouble(),
    //
    //   remainingPayment: (json["remaining_payment"] ?? 0).toDouble(),
    // );
  }
}