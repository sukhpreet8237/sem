// import 'package:dio/dio.dart';
// import 'package:sem_group_new/features/auth/challan_list/challan_model.dart';
//
// class ChallanRepository {
//   final Dio _dio;
//
//   ChallanRepository({Dio? dio})
//       : _dio = dio ??
//       Dio(BaseOptions(
//         baseUrl: 'https://api.semgroup.in',
//         connectTimeout: const Duration(seconds: 10),
//         receiveTimeout: const Duration(seconds: 10),
//       ));
//
//   Future<List<ChallanModel>> fetchOutgoingChallans({
//     required String warehouseId,
//     required String exhibitionId,
//   }) async {
//     final res = await _dio.get('/outgoing-challan/$warehouseId/$exhibitionId');
//     final List data = res.data['data'] ?? [];
//     return data
//         .map((e) => ChallanModel.fromJson(e, isIncoming: false))
//         .toList();
//   }
//
//   Future<List<ChallanModel>> fetchIncomingChallans({
//     required String warehouseId,
//     required String exhibitionId,
//   }) async {
//     final res = await _dio.get('/incoming-challan/$warehouseId/$exhibitionId');
//     final List data = res.data['data'] ?? [];
//     return data
//         .map((e) => ChallanModel.fromJson(e, isIncoming: true))
//         .toList();
//   }
// }





// ─────────────────────────────────────────────────────────────
// challan_repository.dart
// ─────────────────────────────────────────────────────────────

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'challan_model.dart';

class ChallanRepository {

  final Dio _dio = Dio(

    BaseOptions(

      baseUrl:
      "https://api.semgroup.in",

      headers: {
        "Accept":
        "application/json",
      },
    ),
  );

  /// OUTGOING
  Future<List<ChallanModel>>
  fetchOutgoingChallans({

    required String warehouseId,
    required String exhibitionId,
  }) async {

    try {

      final response =
      await _dio.get(

        "/outgoing-challan/$warehouseId/$exhibitionId",
      );

      final List data =
          response.data['data'] ?? [];

      return data.map((e) {

        return ChallanModel.fromJson(

          e,

          isIncoming: false,
        );
      }).toList();

    }

    /// EMPTY DATA
    on DioException catch (e) {

      debugPrint(
        "OUTGOING ERROR => ${e.response?.statusCode}",
      );

      /// 404 = NO DATA
      if (e.response?.statusCode == 404) {

        return [];
      }

      rethrow;
    }
  }

  /// INCOMING
  Future<List<ChallanModel>>
  fetchIncomingChallans({

    required String warehouseId,
    required String exhibitionId,
  }) async {

    try {

      final response =
      await _dio.get(

        "/incoming-challan/$warehouseId/$exhibitionId",
      );

      final List data =
          response.data['data'] ?? [];

      return data.map((e) {

        return ChallanModel.fromJson(

          e,

          isIncoming: true,
        );
      }).toList();

    }

    /// EMPTY DATA
    on DioException catch (e) {

      debugPrint(
        "INCOMING ERROR => ${e.response?.statusCode}",
      );

      /// 404 = NO DATA
      if (e.response?.statusCode == 404) {

        return [];
      }

      rethrow;
    }
  }
}