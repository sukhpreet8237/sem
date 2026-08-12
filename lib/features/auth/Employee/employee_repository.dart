// // ─── lib/features/auth/repository/employee_repository.dart ───
//
// import 'dart:io';
// import 'package:dio/dio.dart';
// import 'package:sem_group_new/features/auth/Employee/employee_model.dart';
//
// enum EmployeeErrorType { network, timeout, server, validation, unknown }
//
// class EmployeeException implements Exception {
//   final String message;
//   final EmployeeErrorType type;
//   const EmployeeException(this.message,
//       {this.type = EmployeeErrorType.unknown});
//
//   @override
//   String toString() => message;
// }
//
// class EmployeeRepository {
//   final Dio _dio;
//
//   EmployeeRepository({Dio? dio})
//       : _dio = dio ??
//       Dio(BaseOptions(
//         baseUrl: 'http://187.127.135.28:8000',
//         connectTimeout: const Duration(seconds: 15),
//         receiveTimeout: const Duration(seconds: 15),
//       ));
//
//   /// POST /createemployee  (multipart/form-data)
//   Future<Employee> createEmployee({
//     required String name,
//     required String phone,
//     required String email,
//     required String gender,
//     required String joiningDate,   // "YYYY-MM-DD"
//     required String company,
//     required int currentSalary,
//     required String status,
//     required AccountDetails accountDetails,
//     String? panCardPath,
//     String? aadhaarCardPath,
//     String? photoPath,
//   }) async {
//     try {
//       final formData = FormData.fromMap({
//         'name': name,
//         'phone': phone,
//         'email': email,
//         'gender': gender,
//         'joining_date': joiningDate,
//         'company': company,
//         'current_salary': currentSalary,
//         'status': status,
//         'account_details': _encodeAccountDetails(accountDetails),
//         if (panCardPath != null)
//           'pan_card': await MultipartFile.fromFile(panCardPath,
//               filename: 'pan_${DateTime.now().millisecondsSinceEpoch}.jpg'),
//         if (aadhaarCardPath != null)
//           'aadhaar_card': await MultipartFile.fromFile(aadhaarCardPath,
//               filename:
//               'aadhaar_${DateTime.now().millisecondsSinceEpoch}.jpg'),
//         if (photoPath != null)
//           'photo': await MultipartFile.fromFile(photoPath,
//               filename:
//               'photo_${DateTime.now().millisecondsSinceEpoch}.jpg'),
//       });
//
//       final response = await _dio.post(
//         '/createemployee',
//         data: formData,
//       );
//
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         if (response.data['success'] == true) {
//           return Employee.fromJson(
//               response.data['data'] as Map<String, dynamic>);
//         }
//         throw EmployeeException(
//           response.data['message'] ?? 'Failed to create employee',
//           type: EmployeeErrorType.server,
//         );
//       }
//       throw EmployeeException('Unexpected response: ${response.statusCode}',
//           type: EmployeeErrorType.server);
//     } on SocketException {
//       throw const EmployeeException(
//         'No internet connection. Please check your network.',
//         type: EmployeeErrorType.network,
//       );
//     } on DioException catch (e) {
//       if (e.type == DioExceptionType.connectionTimeout ||
//           e.type == DioExceptionType.receiveTimeout) {
//         throw const EmployeeException(
//           'Connection timed out. Please try again.',
//           type: EmployeeErrorType.timeout,
//         );
//       }
//       if (e.type == DioExceptionType.connectionError) {
//         throw const EmployeeException(
//           'No internet connection. Please check your network.',
//           type: EmployeeErrorType.network,
//         );
//       }
//       final msg = e.response?.data?['message'];
//       throw EmployeeException(
//         msg ?? 'Server error. Please try again later.',
//         type: EmployeeErrorType.server,
//       );
//     } catch (e) {
//       if (e is EmployeeException) rethrow;
//       throw EmployeeException('Unexpected error: $e');
//     }
//   }
//
//   /// Encode account_details as JSON string for form-data
//   String _encodeAccountDetails(AccountDetails d) {
//     return '{"bank_name":"${d.bankName}","account_number":"${d.accountNumber}",'
//         '"ifsc_code":"${d.ifscCode}","upi_id":"${d.upiId}"}';
//   }
// }




















// ─── lib/features/auth/repository/employee_repository.dart ───

import 'dart:io';
import 'package:dio/dio.dart';
import 'package:sem_group_new/features/auth/Employee/employee_model.dart';
import 'package:sem_group_new/network/api_client.dart';
import 'package:sem_group_new/network/api_endpoints.dart';

enum EmployeeErrorType { network, timeout, server, unknown }

class EmployeeException implements Exception {
  final String message;
  final EmployeeErrorType type;
  const EmployeeException(this.message,
      {this.type = EmployeeErrorType.unknown});
  @override
  String toString() => message;
}

class EmployeeRepository {
 // final Dio _dio;

  final ApiClient _api = ApiClient();

  // EmployeeRepository({Dio? dio})
  //     : _dio = dio ??
  //     Dio(BaseOptions(
  //       baseUrl: 'https://api.semgroup.in',
  //       connectTimeout: const Duration(seconds: 15),
  //       receiveTimeout: const Duration(seconds: 15),
  //     ));


  Future<List<Employee>> getAllEmployees() async {
    try {
      final res = await _api.get(
        '/getemployee',
        requireAuth: true,
      );

      if (res == null) {
        throw const EmployeeException(
          'Failed to load employees',
          type: EmployeeErrorType.server,
        );
      }

      final list = res['employees'] as List<dynamic>;

      return list
          .map((e) => Employee.fromJson(e as Map<String, dynamic>))
          .toList();
    } on SocketException {
      throw const EmployeeException(
        'No internet connection.',
        type: EmployeeErrorType.network,
      );
    } on DioException catch (e) {
      _throwDio(e);
    } catch (e) {
      if (e is EmployeeException) rethrow;
      throw EmployeeException('$e');
    }

    throw const EmployeeException('Unknown error');
  }


  // ── GET all ───────────────────────────────────────────────────────
  // Future<List<Employee>> getAllEmployees() async {
  //   try {
  //     final res = await _api.get('/getemployee');
  //     if (res.statusCode == 200) {
  //       final list = res.data['employees'] as List<dynamic>;
  //       return list.map((e) => Employee.fromJson(e as Map<String, dynamic>)).toList();
  //     }
  //     throw const EmployeeException('Failed to load employees', type: EmployeeErrorType.server);
  //   } on SocketException {
  //     throw const EmployeeException('No internet connection.', type: EmployeeErrorType.network);
  //   } on DioException catch (e) { _throwDio(e); }
  //   catch (e) { if (e is EmployeeException) rethrow; throw EmployeeException('$e'); }
  //   throw const EmployeeException('Unknown error');
  // }

  // ── GET by id ─────────────────────────────────────────────────────

  Future<Employee> getEmployeeById(String id) async {
    try {
      final res = await _api.get(
        '/getemployeebyid/$id',
        requireAuth: true,
      );

      if (res == null) {
        throw const EmployeeException(
          'Employee not found',
          type: EmployeeErrorType.server,
        );
      }

      return Employee.fromJson(
        res['employee'] as Map<String, dynamic>,
      );
    } on SocketException {
      throw const EmployeeException(
        'No internet connection.',
        type: EmployeeErrorType.network,
      );
    } on DioException catch (e) {
      _throwDio(e);
    } catch (e) {
      if (e is EmployeeException) rethrow;
      throw EmployeeException('$e');
    }

    throw const EmployeeException('Unknown error');
  }


  // Future<Employee> getEmployeeById(String id) async {
  //   try {
  //     final res = await _api.get('/getemployeebyid/$id');
  //     if (res.statusCode == 200) {
  //       return Employee.fromJson(res.data['employee'] as Map<String, dynamic>);
  //     }
  //     throw const EmployeeException('Employee not found', type: EmployeeErrorType.server);
  //   } on SocketException {
  //     throw const EmployeeException('No internet connection.', type: EmployeeErrorType.network);
  //   } on DioException catch (e) { _throwDio(e); }
  //   catch (e) { if (e is EmployeeException) rethrow; throw EmployeeException('$e'); }
  //   throw const EmployeeException('Unknown error');
  // }

  // ── POST create ───────────────────────────────────────────────────
  Future<Employee> createEmployee({
    required String name, required String phone, required String email,
    required String gender, required String joiningDate, required String company,
    required int currentSalary, required String status,
    required AccountDetails accountDetails,
    String? panCardPath, String? aadhaarCardPath, String? photoPath
  }) async {
    try {
      final fd = await _buildFormData(
        name: name, phone: phone, email: email, gender: gender,
        joiningDate: joiningDate, company: company, currentSalary: currentSalary,
        status: status, accountDetails: accountDetails,
        panCardPath: panCardPath, aadhaarCardPath: aadhaarCardPath, photoPath: photoPath,
      );
     // final res = await _dio.post('/createemployee', data: fd);
      final res = await _api.multipartPost(
        endpoint: '/createemployee',
        formData: fd,
        requireAuth: true,
      );

      // if ((res.statusCode == 200 || res.statusCode == 201) &&
      //     res.data['success'] == true) {
      //   return Employee.fromJson(res.data['data']);
      // }

      if ((res.statusCode == 200 || res.statusCode == 201) && res.data['success'] == true) {
        return Employee.fromJson(res.data['data'] as Map<String, dynamic>);
      }
      throw EmployeeException(res.data['message'] ?? 'Create failed', type: EmployeeErrorType.server);
    } on SocketException {
      throw const EmployeeException('No internet connection.', type: EmployeeErrorType.network);
    } on DioException catch (e) { _throwDio(e); }
    catch (e) { if (e is EmployeeException) rethrow; throw EmployeeException('$e'); }
    throw const EmployeeException('Unknown error');
  }

  // ── PUT update ────────────────────────────────────────────────────
  Future<Employee> updateEmployee({
    required String id,
    required String name, required String phone, required String email,
    required String gender, required String joiningDate, required String company,
    required int currentSalary, required String status,
    required AccountDetails accountDetails,
    String? panCardPath, String? aadhaarCardPath, String? photoPath,
  }) async {
    try {
      final fd = await _buildFormData(
        name: name, phone: phone, email: email, gender: gender,
        joiningDate: joiningDate, company: company, currentSalary: currentSalary,
        status: status, accountDetails: accountDetails,
        panCardPath: panCardPath, aadhaarCardPath: aadhaarCardPath, photoPath: photoPath,
      );

      final res = await _api.multipartPut(
        endpoint: '/updateemployee/$id',
        formData: fd,
        requireAuth: true,
      );




   //   final res = await _dio.put('/updateemployee/$id', data: fd);
      if (res.statusCode == 200 && res.data['success'] == true) {
        return Employee.fromJson(res.data['data'] as Map<String, dynamic>);
      }
      throw EmployeeException(res.data['message'] ?? 'Update failed', type: EmployeeErrorType.server);
    } on SocketException {
      throw const EmployeeException('No internet connection.', type: EmployeeErrorType.network);
    } on DioException catch (e) { _throwDio(e); }
    catch (e) { if (e is EmployeeException) rethrow; throw EmployeeException('$e'); }
    throw const EmployeeException('Unknown error');
  }

  // ── Shared form builder ───────────────────────────────────────────
  Future<FormData> _buildFormData({
    required String name, required String phone, required String email,
    required String gender, required String joiningDate, required String company,
    required int currentSalary, required String status,
    required AccountDetails accountDetails,
    String? panCardPath, String? aadhaarCardPath, String? photoPath,
  }) async {
    final map = <String, dynamic>{
      'name': name, 'phone': phone, 'email': email, 'gender': gender,
      'joining_date': joiningDate, 'company': company,
      'current_salary': currentSalary, 'status': status,
      'account_details': {
        "bank_name": accountDetails.bankName,
        "account_number": accountDetails.accountNumber,
        "ifsc_code": accountDetails.ifscCode,
        "upi_id": accountDetails.upiId,
      },

      // 'account_details': '{"bank_name":"${accountDetails.bankName}",'
      //     '"account_number":"${accountDetails.accountNumber}",'
      //     '"ifsc_code":"${accountDetails.ifscCode}",'
      //     '"upi_id":"${accountDetails.upiId}"}',
    };
    if (panCardPath != null) {
      map['pan_card'] = await MultipartFile.fromFile(panCardPath,
          filename: 'pan_${DateTime.now().millisecondsSinceEpoch}.jpg');
    }
    if (aadhaarCardPath != null) {
      map['aadhaar_card'] = await MultipartFile.fromFile(aadhaarCardPath,
          filename: 'aadhaar_${DateTime.now().millisecondsSinceEpoch}.jpg');
    }
    if (photoPath != null) {
      map['photo'] = await MultipartFile.fromFile(photoPath,
          filename: 'photo_${DateTime.now().millisecondsSinceEpoch}.jpg');
    }
    return FormData.fromMap(map);
  }

  // ── DELETE ────────────────────────────────────────────────────────
  Future<void> deleteEmployee(String id) async {
    try {
      final res = await _api.delete(
        ApiEndpoints.deleteEmployee(id),
        requireAuth: true,
      );

      if (res == null || res['success'] != true) {
        throw EmployeeException(
          res?['message'] ?? 'Failed to delete employee',
          type: EmployeeErrorType.server,
        );
      }
    } on SocketException {
      throw const EmployeeException(
        'No internet connection.',
        type: EmployeeErrorType.network,
      );
    } on DioException catch (e) {
      _throwDio(e);
    } catch (e) {
      if (e is EmployeeException) rethrow;
      throw EmployeeException('$e');
    }
  }

  Never _throwDio(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      throw const EmployeeException('Connection timed out.', type: EmployeeErrorType.timeout);
    }
    if (e.type == DioExceptionType.connectionError) {
      throw const EmployeeException('No internet connection.', type: EmployeeErrorType.network);
    }
    final msg = e.response?.data?['message'];
    throw EmployeeException(msg ?? 'Server error.', type: EmployeeErrorType.server);
  }
}