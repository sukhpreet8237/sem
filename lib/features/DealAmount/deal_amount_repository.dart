import 'dart:io';
import 'package:dio/dio.dart';
import 'package:sem_group_new/features/DealAmount/deal_amount_model.dart';
import 'package:sem_group_new/features/auth/RoleBasedPermission/SessionManager.dart';
class DealAmountRepository {
  final Dio _dio;
  DealAmountRepository({Dio? dio})
      : _dio = dio ??
      Dio(
        BaseOptions(
          baseUrl: 'https://api.semgroup.in',
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
        ),
      );
  // Future<List<DealAmount>> addDealAmounts({
  // required String exhibitionId,
  // required String labourId,
  // required List<DealAmountEntry> entries,
  // required String remarks,
  //
  //   })

  Future<List<DealAmount>> addDealAmounts({
    required String exhibitionId,
    required String personId,
    required bool isSupervisor,
    required List<DealAmountEntry> entries,
    required String remarks,
  })

  async {
    try {
   // final response = await _dio.post('/createDealAmount',
        final body = {
        "exhibition": exhibitionId,
        "purposes": entries.map((e) => e.toJson()).toList(),
        "remarks": remarks,
        };

        if (isSupervisor) {
      body["supervisor"] = personId;
    } else {
    body["labour"] = personId;
    }

        print("========== TOKEN ==========");
        print("Bearer ${SessionManager.token}");
        print("===========================");

        final response = await _dio.post(
          '/createDealAmount',
          data: body,
          options: Options(
            headers: {
              "Accept": "application/json",
              "Authorization": "Bearer ${SessionManager.token}",
            },
          ),
        );

    // final response = await _dio.post(
    // '/createDealAmount',
    // data: body,
    // );
  //   data: {
  //   "exhibition": exhibitionId,
  //   "labour": labourId,
  // //    "supervisor"
  //   "purposes": entries.map((e) => e.toJson()).toList(),
  //   "remarks": remarks,
  //   },

    if (response.data['success'] == true) {
    return [DealAmount.fromJson(response.data['data'])];
       }
       throw DealAmountException(response.data['message']);
    } on SocketException {
     throw DealAmountException(
      'No internet connection',
    type: DealAmountErrorType.network,
    );
  } on DioException catch (e) {
  throw DealAmountException(
  e.response?.data?['message'] ?? 'Server error',
  type: DealAmountErrorType.server,
  );
  }
  }

  Future<List<DealAmount>> getDealAmountsByPerson({
    required String personId,
    required bool isSupervisor,
  }) async {
    try {
      final response = await _dio.get(
        '/getbyperson',
        queryParameters: {
          isSupervisor
              ? 'supervisorId'
              : 'labourId': personId,
        },
      );

      if (response.data['success'] == true) {
        final list = response.data['data'] as List<dynamic>;

        return list
            .map((e) => DealAmount.fromJson(e))
            .toList();
      }

      return [];
    } on DioException catch (e) {
      throw DealAmountException(
        e.response?.data?['message'] ??
            'Failed to fetch deal amounts',
      );
    }
  }





//       Future<List<DealAmount>> getDealAmountsByLabour(
//          String labourId, )    async {
//             try {
//              final response = await _dio.get(
//              '/getbyperson',
//                 queryParameters: {
//                'labourId': labourId,
//            },
//          );
//        if (response.data['success'] == true) {
//           final list = response.data['data'] as List<dynamic>;
//           return list
//           .map((e) => DealAmount.fromJson(e))
//           .toList();
//     }
//     return [];
//   } on DioException catch (e) {
//
//     throw DealAmountException(
//       e.response?.data?['message'] ?? 'Failed to fetch deal amounts',
//     );
//   }
// }
  Future<DealAmount> updateDealAmount({
    required String dealId,
    required String exhibitionId,
  //  required String labourId,
    required String personId,
    required bool isSupervisor,
    required List<DealAmountEntry> entries,
    required String remarks,
  }) async {
    try {

      print("========== TOKEN ==========");
      print("Bearer ${SessionManager.token}");
      print("===========================");

      final body = {
        "exhibition": exhibitionId,
        "purposes": entries.map((e) => e.toJson()).toList(),
        "remarks": remarks,
      };

      if (isSupervisor) {
        body["supervisor"] = personId;
      } else {
        body["labour"] = personId;
      }

      final response = await _dio.put(
        '/updateDealAmount/$dealId',
        data: body,
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer ${SessionManager.token}",
          },
        ),
      );

      print("Status Code: ${response.statusCode}");
      print("Response: ${response.data}");

      if (response.data['success'] == true) {
        return DealAmount.fromJson(response.data['data']);
      }

      throw DealAmountException(response.data['message']);
    } on DioException catch (e) {
      print("Dio Error: ${e.response?.statusCode}");
      print("Dio Response: ${e.response?.data}");

      throw DealAmountException(
        e.response?.data?['message'] ?? 'Update failed',
      );
    }
  }
  Future<void> deleteDealAmount(String dealId) async {
    try {
      final response = await _dio.delete(
        '/deleteDealAmount/$dealId',
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer ${SessionManager.token}",
          },
        ),
      );

      if (response.data['success'] != true) {
        throw DealAmountException(response.data['message']);
      }
    } on DioException catch (e) {
      throw DealAmountException(
        e.response?.data?['message'] ?? 'Delete failed',
      );
    }
  }

}




    enum DealAmountErrorType {
       network,
       timeout,
        server,
        unknown,
}
  class DealAmountException implements Exception {
  final String message;
  final DealAmountErrorType type;
  const DealAmountException(
  this.message, {
  this.type = DealAmountErrorType.unknown,

  });
  @override
  String toString() => message;
}










//
// import 'dart:io';
// import 'dart:convert';
// import 'package:dio/dio.dart';
// import 'package:sem_group_new/features/DealAmount/deal_amount_model.dart';
//
// class DealAmountRepository {
//   final Dio _dio;
//
//   DealAmountRepository({Dio? dio})
//       : _dio = dio ??
//       Dio(BaseOptions(
//         baseUrl: 'http://187.127.135.28:8000',
//         connectTimeout: const Duration(seconds: 10),
//         receiveTimeout: const Duration(seconds: 10),
//       ));
//
//   /// POST /exhibition/{id}/deal-amount  with { "deals": [...] }
//   Future<List<DealAmount>> addDealAmounts({
//     required String exhibitionId,
//     required List<DealAmountEntry> entries,
//   }) async {
//     try {
//       final response = await _dio.patch(
//         '/exhibition/$exhibitionId/deal-amount',
//         data: jsonEncode({
//           'deals': entries.map((e) => e.toJson()).toList(),
//         }),
//         options: Options(contentType: 'application/json'),
//       );
//
//       if (response.statusCode == 200 && response.data['success'] == true) {
//         final exhibition = response.data['exhibition'];
//         final list = (exhibition['deal_amount'] as List<dynamic>?) ?? [];
//         return list
//             .map((e) => DealAmount.fromJson(e as Map<String, dynamic>))
//             .toList();
//       } else {
//         throw DealAmountException(
//             response.data['message'] ?? 'Failed to add deal amounts');
//       }
//     } on SocketException {
//       throw DealAmountException(
//         'No internet connection. Please check your network.',
//         type: DealAmountErrorType.network,
//       );
//     } on DioException catch (e) {
//       if (e.type == DioExceptionType.connectionTimeout ||
//           e.type == DioExceptionType.receiveTimeout) {
//         throw DealAmountException('Connection timed out. Please try again.',
//             type: DealAmountErrorType.timeout);
//       }
//       if (e.type == DioExceptionType.connectionError) {
//         throw DealAmountException(
//             'No internet connection. Please check your network.',
//             type: DealAmountErrorType.network);
//       }
//       final message = e.response?.data?['message'];
//       throw DealAmountException(message ?? 'Server error. Please try again.',
//           type: DealAmountErrorType.server);
//     } catch (e) {
//       throw DealAmountException('Unexpected error: $e');
//     }
//   }
// }
//
// enum DealAmountErrorType { network, timeout, server, unknown }
//
// class DealAmountException implements Exception {
//   final String message;
//   final DealAmountErrorType type;
//
//   const DealAmountException(this.message,
//       {this.type = DealAmountErrorType.unknown});
//
//   @override
//   String toString() => message;
// }