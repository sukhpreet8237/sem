// ─── lib/features/DealAmount/purpose_totals_provider.dart ───

import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/DealAmount/transactionPurposeTotal/purpose_total_model.dart';

// ══════════════════════════════════════════════════════════════════════════════
//  REPOSITORY
// ══════════════════════════════════════════════════════════════════════════════

class PurposeTotalsRepository {
  final Dio _dio;

  PurposeTotalsRepository({Dio? dio})
      : _dio = dio ??
      Dio(BaseOptions(
        baseUrl: 'https://api.semgroup.in',
        connectTimeout: const Duration(seconds: 12),
        receiveTimeout: const Duration(seconds: 12),
      ));

  /// GET /transactions/:exhibitionId/labour/:labourId/purpose-totals
  Future<PurposeTotalsResponse> getPurposeTotals({
    required String exhibitionId,
    required String personId,
    required bool isSupervisor,
  }) async  {
    try {
      final res = await _dio.get(
        isSupervisor
            ? '/transactions/$exhibitionId/supervisor/$personId/purpose-totals'
            : '/transactions/$exhibitionId/labour/$personId/purpose-totals',
      );

      debugPrint("========== PURPOSE TOTALS API ==========");
      debugPrint("URL TYPE => ${isSupervisor ? 'SUPERVISOR' : 'LABOUR'}");
      debugPrint("EXHIBITION ID => $exhibitionId");
      debugPrint("PERSON ID => $personId");
      debugPrint("STATUS => ${res.statusCode}");
      debugPrint("RESPONSE => ${res.data}");
      debugPrint("========================================");

      if (res.statusCode == 200 && res.data['success'] == true) {
        return PurposeTotalsResponse.fromJson(
            res.data as Map<String, dynamic>);
      }

      throw Exception('Failed to fetch purpose totals');
    } on SocketException {
      throw Exception('No internet connection.');
    } on DioException catch (e) {

      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw Exception('Connection timed out.');
      }
      if (e.type == DioExceptionType.connectionError) {
        throw Exception('No internet connection.');
      }
      final msg = e.response?.data?['message'];
      throw Exception(msg ?? 'Server error.');
    }
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  PROVIDER  — family keyed by (exhibitionId, labourId)
// ══════════════════════════════════════════════════════════════════════════════

//typedef _TotalsKey = ({String exhibitionId, String labourId});


typedef TotalsKey = ({
String exhibitionId,
String personId,
bool isSupervisor,
});



final purposeTotalsProvider =
FutureProvider.family<PurposeTotalsResponse, TotalsKey>((ref, key) async {

  debugPrint("========== PURPOSE TOTALS PROVIDER ==========");
  debugPrint("EXHIBITION ID => ${key.exhibitionId}");
  debugPrint("PERSON ID     => ${key.personId}");
  debugPrint("IS SUPERVISOR => ${key.isSupervisor}");

  final result = await PurposeTotalsRepository().getPurposeTotals(
    exhibitionId: key.exhibitionId,
    personId: key.personId,
    isSupervisor: key.isSupervisor,
  );

  debugPrint(
    "PURPOSE TOTALS COUNT => ${result.purposeTotals.length}",
  );

  for (final item in result.purposeTotals) {
    debugPrint(
      "PURPOSE => ${item.purpose} | AMOUNT => ${item.totalAmount}",
    );
  }

  debugPrint(
    "GRAND TOTAL => ${result.grandTotal}",
  );

  debugPrint("============================================");

  return result;
});

// final purposeTotalsProvider = FutureProvider.family<PurposeTotalsResponse, TotalsKey>((ref, key) async {
//
//   return PurposeTotalsRepository().getPurposeTotals(
//     exhibitionId: key.exhibitionId,
//     personId: key.personId,
//     isSupervisor: key.isSupervisor,
//   );
// });