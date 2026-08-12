import 'package:flutter/material.dart';
import 'package:sem_group_new/features/auth/model/labour_exhibition_model.dart';
import 'package:sem_group_new/features/auth/model/labour_model.dart';
import 'package:sem_group_new/features/auth/model/labour_stall_model.dart';
import 'package:sem_group_new/network/api_client.dart';

class LabourRepository {
  final ApiClient _api = ApiClient();

  /// GET ALL LABOURS
  Future<List<Labour>> getLabours() async {
    final res = await _api.get("/getlabours");
    return (res?['labours'] as List)
        .map((e) => Labour.fromJson(e))
        .toList();
  }


  Future<Map<String, dynamic>> addNewStall({
    required String labourId,
    required String exhibitionId,
    required Map<String, dynamic> body,
  }) async {
    final res = await _api.postJson(
      "/labour/$labourId/exhibitions/$exhibitionId/stalls",
      body,
      requireAuth: true,
    );

    if (res == null) {
      throw Exception("Unable to add stall");
    }

    if (res["success"] != true) {
      throw Exception(
        res["message"] ?? "Unable to add stall",
      );
    }

    return res;
  }




  /// ADD LABOUR (x-www-form-urlencoded)

  /// ADD LABOUR
  Future<void> addLabour({
    required String name,
    required String phone,
    required String address,
    required String labourType,
  }) async {
    final res = await _api.post(
      "/addlabour",
      {
        "name": name,
        "phone_number": phone,
        "address": address,
        "labour_type": labourType,
      },
      requireAuth: true,
    );

    if (res == null) {
      throw Exception("Unable to add labour");
    }
  }


  // Future<void> addLabour({
  //   required String name,
  //   required String phone,
  //   required String address,
  // }) async {
  //   await _api.post("/addlabour", {
  //     "name": name,
  //     "phone_number": phone,
  //     "address": address,
  //   },requireAuth: true);
  // }

  /// UPDATE LABOUR

  /// UPDATE LABOUR
  Future<void> updateLabour(
      String id, {
        required String name,
        required String phone,
        required String address,
        required String labourType,
      }) async {
    final res = await _api.put(
      "/updatelabour/$id",
      {
        "name": name,
        "phone_number": phone,
        "address": address,
        "labour_type": labourType,
      },
      requireAuth: true,
    );

    if (res == null) {
      throw Exception("Unable to update labour");
    }
  }

  // Future<void> updateLabour(
  //     String id, {
  //       required String name,
  //       required String phone,
  //       required String address,
  //     }) async {
  //   await _api.put("/updatelabour/$id", {
  //     "name": name,
  //     "phone_number": phone,
  //     "address": address,
  //   },requireAuth: true);
  // }

  /// DELETE LABOUR
  Future<void> deleteLabour(String id) async {
    await _api.delete("/deletelabour/$id",requireAuth: true);
  }


  /// LINK EXHIBITION TO LABOUR
  Future<void> linkExhibition({
    required String labourId,
    required String exhibitionId,
  }) async {
    final res = await _api.post(
      "/labour/$labourId/exhibitions/$exhibitionId",
      {},
      requireAuth: true,
    );

    if (res == null) {
      throw Exception("Unable to link exhibition");
    }
  }


  Future<List<LabourExhibitionModel>> fetchLabourExhibitions(
      String labourId,
      ) async {
    try {
      final res = await _api.get(
        "/labour/$labourId/exhibitions",
      );

      final List list = res?["data"] ?? [];

      return list
          .map(
            (e) => LabourExhibitionModel.fromJson(e),
      )
          .toList();
    } catch (e) {
      throw Exception(e.toString());
    }
  }



  /// ADD STALL TO LABOUR EXHIBITION
  Future<void> addStall({
    required String labourId,
    required String exhibitionId,
    required String stallNo,
    required String stallName,
    required String stallSize,
    required int agreementAmount,
  }) async {
    final res = await _api.post(
      "/labour/$labourId/exhibitions/$exhibitionId",
      {
        "stall_no": stallNo,
        "stall_name": stallName,
        "stall_size": stallSize,
        "agreement_amount": agreementAmount,
      },
      requireAuth: true,
    );

    if (res?["success"] != true) {
      throw Exception(
        res?["message"] ?? "Unable to add stall",
      );
    }
  }

  /// UPDATE STALL
  Future<void> updateStall({
    required String labourId,
    required String exhibitionId,
    required String stallId,

    required String stallType,

    String? stallNo,
    String? stallName,
    String? stallSize,
    String? remarks,

    String? personId,
    double? wageDays,
    double? pms,
    double? rate,
  }) async {
    final Map<String, dynamic> body = {
      "stall_no": stallNo ?? "",
      "stall_name": stallName ?? "",
      "stall_size": stallSize ?? "",
      "remarks": remarks ?? "",
    };

    // WAGES
    if (stallType == "WAGES") {
      if (personId != null) {
        body["person"] = personId;
      }

      if (wageDays != null) {
        body["wageDays"] = wageDays;
      }

      if (rate != null) {
        body["rate"] = rate;
      }
    }

    // TENDER
    if (stallType == "TENDER") {
      if (pms != null) {
        body["pms"] = pms;
      }

      if (rate != null) {
        body["rate"] = rate;
      }
    }

    debugPrint("========== UPDATE STALL ==========");
    debugPrint("LABOUR ID     => $labourId");
    debugPrint("EXHIBITION ID => $exhibitionId");
    debugPrint("STALL ID      => $stallId");
    debugPrint("STALL TYPE    => $stallType");
    debugPrint("BODY          => $body");
    debugPrint("==================================");

    final result = await _api.patch(
      "/labour/$labourId/exhibitions/$exhibitionId/stalls/$stallId",
      body: body,
      requireAuth: true,
    );

    if (result == null) {
      throw Exception("Unable to update stall");
    }

    if (result["success"] != true) {
      throw Exception(
        result["message"] ?? "Unable to update stall",
      );
    }
  }


  /// DELETE STALL
  Future<void> deleteStall({
    required String labourId,
    required String exhibitionId,
    required String stallId,
  }) async {
    debugPrint("========== DELETE STALL ==========");
    debugPrint("LABOUR ID     => $labourId");
    debugPrint("EXHIBITION ID => $exhibitionId");
    debugPrint("STALL ID      => $stallId");
    debugPrint("==================================");

    final result = await _api.delete(
      "/labour/$labourId/exhibitions/$exhibitionId/stalls/$stallId",
      requireAuth: true,
    );

    if (result == null) {
      throw Exception("Unable to delete stall");
    }

    if (result["success"] != true) {
      throw Exception(
        result["message"] ?? "Unable to delete stall",
      );
    }
  }


  /// REMOVE EXHIBITION FROM LABOUR
  Future<void> removeExhibitionFromLabour({
    required String labourId,
    required String exhibitionId,
  }) async {
    final res = await _api.delete(
      "/labour/$labourId/exhibitions/$exhibitionId",
      requireAuth: true,
    );

    if (res?["success"] != true) {
      throw Exception(
        res?["message"] ?? "Unable to remove exhibition",
      );
    }
  }

  /// GET STALLS OF LABOUR EXHIBITION
  Future<List<LabourStall>> fetchStalls({
    required String labourId,
    required String exhibitionId,
  }) async {
    debugPrint("========== FETCH STALLS ==========");
    debugPrint("LABOUR ID     => $labourId");
    debugPrint("EXHIBITION ID => $exhibitionId");
    debugPrint("==================================");

    final res = await _api.get(
      "/labour/$labourId/exhibitions/$exhibitionId/stalls",
    );

    if (res == null) {
      throw Exception("Unable to fetch stalls");
    }

    if (res["success"] != true) {
      throw Exception(
        res["message"] ?? "Unable to fetch stalls",
      );
    }

    final List<dynamic> stallList =
        res["stalls"] ?? [];

    final stalls = stallList
        .map(
          (item) => LabourStall.fromJson(
        Map<String, dynamic>.from(item),
      ),
    )
        .toList();

    debugPrint(
      "FETCHED STALL COUNT => ${stalls.length}",
    );

    return stalls;
  }




}