import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
import 'labour_stall_model.dart';

class LabourExhibitionModel {
  final String id;

  final Exhibition exhibition;

  final List<LabourStall> stalls;

  final int totalAgreementAmount;

  final int totalPaid;

  final int totalRemaining;

  const LabourExhibitionModel({
    required this.id,
    required this.exhibition,
    required this.stalls,
    required this.totalAgreementAmount,
    required this.totalPaid,
    required this.totalRemaining,
  });

  factory LabourExhibitionModel.fromJson(
      Map<String, dynamic> json) {
    return LabourExhibitionModel(
      id: json["_id"]?.toString() ?? "",

      exhibition: Exhibition.fromJson(
        json["exhibition"] ?? {},
      ),

      stalls: (json["stalls"] as List? ?? [])
          .map((e) => LabourStall.fromJson(e))
          .toList(),

      totalAgreementAmount:
      int.tryParse(
          json["total_agreement_amount"].toString()) ??
          0,

      totalPaid:
      int.tryParse(json["total_paid"].toString()) ?? 0,

      totalRemaining:
      int.tryParse(json["total_remaining"].toString()) ??
          0,
    );
  }
}