import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:sem_group_new/features/auth/transactions/transaction-modal.dart';
import 'package:sem_group_new/network/api_client.dart';

class TransactionRepository {
  final ApiClient _api = ApiClient();

  Future<Map<String, dynamic>> createTransaction(
      TransactionModel model) async {

    // ✅ Use postJson instead of post — sends raw JSON body
    final res = await _api.postJson("/createtransaction", model.toJson(),requireAuth: true);
    return res ?? {};
  }


  //
  // Future<String> getPaymentByName(
  //     String userId,
  //     ) async {
  //
  //   final res =
  //   await _api.get("/signup/$userId");
  //
  //   return res["data"]["full_name"];
  // }






  // Future<String> getUserNameById(String userId) async {
  //   try {
  //     final response = await _api.get("/signup/$userId");
  //
  //     if (response != null &&
  //         response["success"] == true) {
  //       return response["data"]["full_name"] ?? "";
  //     }
  //
  //     return "";
  //   } catch (e) {
  //     return "";
  //   }
  // }

  Future<String> getUserNameById(String userId,) async {
    try {
      final response = await _api.get("/signup/$userId");

      debugPrint("User API Response = $response");

      if (response != null && response["success"] == true && response["data"] != null) {
        return response["data"]["full_name"] ?? "";
      }
      return "SEM User";
    } catch (e) {
      debugPrint("User lookup error: $e");
      return "SEM User";
    }
  }

}