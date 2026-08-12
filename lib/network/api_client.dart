// import 'dart:convert';
// import 'dart:io';
// import 'package:http/http.dart' as http;
// import 'package:sem_group_new/features/auth/RoleBasedPermission/SessionManager.dart';
// import 'package:sem_group_new/utils/app_toast.dart';
// import 'api_endpoints.dart';
//
// class ApiClient {
//   static const baseUrl = ApiEndpoints.baseUrl;
//   static const bool debugMode = true;
//
//   /* ============================================================
//                       COMMON REQUEST LOGGER
//      ============================================================ */
//
//   void _logRequest({
//     required String method,
//     required Uri uri,
//     Map<String, dynamic>? body,
//     Map<String, String>? headers,
//   }) {
//     if (!debugMode) return;
//
//     print("\n========== API REQUEST ==========");
//     print("METHOD     : $method");
//     print("BASE URL   : ${uri.origin}");
//     print("ENDPOINT   : ${uri.path}");
//     print("FULL URL   : $uri");
//
//     if (headers != null) {
//       print("\nHEADERS:");
//       headers.forEach((k, v) => print("$k : $v"));
//     }
//
//     if (body != null) {
//       print("\nBODY:");
//       body.forEach((k, v) => print("$k : $v"));
//     }
//
//     print("=================================\n");
//   }
//
//   void _logResponse(http.Response response) {
//     if (!debugMode) return;
//
//     print("\n========== API RESPONSE ==========");
//     print("STATUS CODE : ${response.statusCode}");
//     print("BODY        : ${response.body}");
//     print("==================================\n");
//   }
//
//   void _logResult(bool success, String message) {
//     if (!debugMode) return;
//
//     print("\n========== API RESULT ==========");
//     print(success ? "SUCCESS ✅" : "ERROR ❌");
//     print("MESSAGE : $message");
//     print("================================\n");
//   }
//
//   /* ============================================================
//                             POST
//      ============================================================ */
//
//   Future<Map<String, dynamic>?> post(
//       String endpoint,
//       Map<String, dynamic> body,
//       ) async {
//     final uri = Uri.parse("$baseUrl$endpoint");
//
//     final headers = {
//       "Content-Type": "application/x-www-form-urlencoded",
//       "Accept": "application/json",
//     };
//
//     _logRequest(method: "POST", uri: uri, body: body, headers: headers);
//
//     try {
//       final response = await http.post(
//         uri,
//         headers: headers,
//         body: body.map((k, v) => MapEntry(k, v.toString())),
//       );
//
//       _logResponse(response);
//       final result = _safeJson(response);
//
//       _logResult(result != null, result?["message"] ?? "Request Failed");
//       return result;
//
//     } on SocketException {
//       AppToast.error("No internet connection");
//       _logResult(false, "No internet connection");
//       return null;
//     } catch (e) {
//       AppToast.error("Something went wrong");
//       _logResult(false, e.toString());
//       return null;
//     }
//   }
//
//   /* ============================================================
//                          POST JSON
//      ============================================================ */
//
//   Future<Map<String, dynamic>?> postJson(
//       String endpoint,
//       Map<String, dynamic> body,
//       ) async {
//     final uri = Uri.parse("$baseUrl$endpoint");
//
//     final headers = {
//       "Content-Type": "application/json",
//       "Accept": "application/json",
//     };
//
//     _logRequest(method: "POST JSON", uri: uri, body: body, headers: headers);
//
//     try {
//       final response = await http.post(
//         uri,
//         headers: headers,
//         body: jsonEncode(body),
//       );
//
//       _logResponse(response);
//       final result = _safeJson(response);
//
//       _logResult(result != null, result?["message"] ?? "Request Failed");
//       return result;
//
//     } on SocketException {
//       AppToast.error("No internet connection");
//       _logResult(false, "No internet connection");
//       return null;
//     } catch (e) {
//       AppToast.error("Something went wrong");
//       _logResult(false, e.toString());
//       return null;
//     }
//   }
//
//   /* ============================================================
//                             GET
//      ============================================================ */
//
//   Future<dynamic> get(String endpoint) async {
//     final uri = Uri.parse("$baseUrl$endpoint");
//
//     final headers = {
//       "Accept": "application/json",
//     };
//
//     _logRequest(method: "GET", uri: uri, headers: headers);
//
//     try {
//       final response = await http.get(uri, headers: headers);
//
//       _logResponse(response);
//       final result = _safeJson(response);
//
//       _logResult(result != null, result?["message"] ?? "Request Failed");
//       return result;
//
//     } on SocketException {
//       AppToast.error("No internet connection");
//       _logResult(false, "No internet connection");
//       return null;
//     } catch (e) {
//       AppToast.error("Something went wrong");
//       _logResult(false, e.toString());
//       return null;
//     }
//   }
//
//
//
//   /* ============================================================
//                           PATCH
//    ============================================================ */
//
//   Future<Map<String, dynamic>?> patch(
//       String endpoint,
//       {Map<String, dynamic>? body}
//       ) async {
//
//     final uri = Uri.parse("$baseUrl$endpoint");
//
//     final headers = {
//       "Content-Type": "application/json",
//       "Accept": "application/json",
//     };
//
//     _logRequest(
//       method: "PATCH",
//       uri: uri,
//       body: body,
//       headers: headers,
//     );
//
//     try {
//       final response = await http.patch(
//         uri,
//         headers: headers,
//         body: body != null ? jsonEncode(body) : null,
//       );
//
//       _logResponse(response);
//
//       final result = _safeJson(response);
//
//       _logResult(
//         result != null,
//         result?["message"] ?? "Request Failed",
//       );
//
//       return result;
//
//     } on SocketException {
//       AppToast.error("No internet connection");
//       _logResult(false, "No internet connection");
//       return null;
//     } catch (e) {
//       AppToast.error("Something went wrong");
//       _logResult(false, e.toString());
//       return null;
//     }
//   }
//
//
//   Future<Map<String, dynamic>?>
//   deleteWithBody(
//       String endpoint,
//       Map<String, dynamic> body,
//       ) async {
//
//     final uri =
//     Uri.parse("$baseUrl$endpoint");
//
//     final headers = {
//       "Content-Type":
//       "application/json",
//       "Accept":
//       "application/json",
//       "Authorization":
//       "Bearer ${SessionManager.token}",
//     };
//     print("Authorization Header = Bearer ${SessionManager.token}");
//     final request =
//     http.Request(
//       "DELETE",
//       uri,
//     );
//
//     request.headers.addAll(
//       headers,
//     );
//
//     request.body =
//         jsonEncode(body);
//
//     final streamed =
//     await request.send();
//
//     final response =
//     await http.Response
//         .fromStream(
//       streamed,
//     );
//
//     return _safeJson(
//       response,
//     );
//   }
//
//
//   /* ============================================================
//                             PUT
//      ============================================================ */
//
//   Future<Map<String, dynamic>?> put(
//       String endpoint,
//       Map<String, dynamic> body,
//       ) async {
//     final uri = Uri.parse("$baseUrl$endpoint");
//
//     final headers = {
//       "Content-Type": "application/x-www-form-urlencoded",
//       "Accept": "application/json",
//     };
//
//     _logRequest(method: "PUT", uri: uri, body: body, headers: headers);
//
//     try {
//       final response = await http.put(
//         uri,
//         headers: headers,
//         body: body.map((k, v) => MapEntry(k, v.toString())),
//       );
//
//       _logResponse(response);
//       final result = _safeJson(response);
//
//       _logResult(result != null, result?["message"] ?? "Request Failed");
//       return result;
//
//     } on SocketException {
//       AppToast.error("No internet connection");
//       _logResult(false, "No internet connection");
//       return null;
//     } catch (e) {
//       AppToast.error("Something went wrong");
//       _logResult(false, e.toString());
//       return null;
//     }
//   }
//
//   /* ============================================================
//                             DELETE
//      ============================================================ */
//
//   Future<Map<String, dynamic>?> delete(String endpoint) async {
//     final uri = Uri.parse("$baseUrl$endpoint");
//
//     final headers = {
//       "Accept": "application/json",
//     };
//
//     _logRequest(method: "DELETE", uri: uri, headers: headers);
//
//     try {
//       final response = await http.delete(uri, headers: headers);
//
//       _logResponse(response);
//       final result = _safeJson(response);
//
//       _logResult(result != null, result?["message"] ?? "Request Failed");
//       return result;
//
//     } on SocketException {
//       AppToast.error("No internet connection");
//       _logResult(false, "No internet connection");
//       return null;
//     } catch (e) {
//       AppToast.error("Something went wrong");
//       _logResult(false, e.toString());
//       return null;
//     }
//   }
//
//   /* ============================================================
//                         SAFE JSON HANDLER
//      ============================================================ */
//
//   Map<String, dynamic>? _safeJson(http.Response response) {
//     if (response.body.isEmpty) {
//       AppToast.error("Empty server response");
//       return null;
//     }
//
//     if (response.headers['content-type']?.contains('text/html') == true) {
//       AppToast.error("Server error occurred");
//       return null;
//     }
//
//     try {
//       final decoded = jsonDecode(response.body);
//
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         if (decoded["message"] != null) {
//           AppToast.success(decoded["message"]);
//         }
//         return decoded;
//       }
//
//       AppToast.error(decoded["message"] ?? "Request failed");
//       return null;
//
//     } catch (e) {
//       AppToast.error("Invalid response from server");
//       return null;
//     }
//   }
// }













//
import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'package:sem_group_new/features/auth/RoleBasedPermission/SessionManager.dart';
import 'package:sem_group_new/utils/app_toast.dart';
import 'api_endpoints.dart';

class ApiClient {
  static const baseUrl = ApiEndpoints.baseUrl;
  static const bool debugMode = true;

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );


  Map<String, String> _buildHeaders({
    required String contentType,
    bool requireAuth = false,
  }) {
    final headers = <String, String>{
      "Content-Type": contentType,
      "Accept": "application/json",
    };

    if (requireAuth && SessionManager.token.isNotEmpty) {
      headers["Authorization"] = "Bearer ${SessionManager.token}";
    }

    return headers;
  }


  /* ============================================================
                      COMMON REQUEST LOGGER
     ============================================================ */

  void _logRequest({
    required String method,
    required Uri uri,
    Map<String, dynamic>? body,
    Map<String, String>? headers,
  }) {
    if (!debugMode) return;

    print("\n========== API REQUEST ==========");
    print("METHOD     : $method");
    print("BASE URL   : ${uri.origin}");
    print("ENDPOINT   : ${uri.path}");
    print("FULL URL   : $uri");

    if (headers != null) {
      print("\nHEADERS:");
      headers.forEach((k, v) => print("$k : $v"));
    }

    if (body != null) {
      print("\nBODY:");
      body.forEach((k, v) => print("$k : $v"));
    }

    print("=================================\n");
  }

  void _logResponse(http.Response response) {
    if (!debugMode) return;

    print("\n========== API RESPONSE ==========");
    print("STATUS CODE : ${response.statusCode}");
    print("BODY        : ${response.body}");
    print("==================================\n");
  }

  void _logResult(bool success, String message) {
    if (!debugMode) return;

    print("\n========== API RESULT ==========");
    print(success ? "SUCCESS ✅" : "ERROR ❌");
    print("MESSAGE : $message");
    print("================================\n");
  }



  Future<Response<dynamic>> multipartPost({
    required String endpoint,
    required FormData formData,
    bool requireAuth = false,
  }) async {

    final headers = <String, String>{
      "Accept": "application/json",
    };

    if (requireAuth && SessionManager.token.isNotEmpty) {
      headers["Authorization"] =
      "Bearer ${SessionManager.token}";
    }

    if (debugMode) {
      print("\n========== MULTIPART POST ==========");
      print("URL : $baseUrl$endpoint");
      print("Headers : $headers");
      print("====================================\n");
    }

    try {

      final response = await _dio.post(
        endpoint,
        data: formData,
        options: Options(
          headers: headers,
          contentType: "multipart/form-data",
        ),
      );

      if (debugMode) {
        print("Status : ${response.statusCode}");
        print("Response : ${response.data}");
      }

      return response;

    } on DioException catch (e) {

      if (debugMode) {
        print(e.response?.data);
      }

      rethrow;
    }
  }


  Future<Response<dynamic>> multipartPut({
    required String endpoint,
    required FormData formData,
    bool requireAuth = false,
  }) async {

    final headers = <String, String>{
      "Accept": "application/json",
    };

    if (requireAuth && SessionManager.token.isNotEmpty) {
      headers["Authorization"] =
      "Bearer ${SessionManager.token}";
    }

    if (debugMode) {
      print("\n========== MULTIPART PUT ==========");
      print("URL : $baseUrl$endpoint");
      print("Headers : $headers");
      print("===================================\n");
    }

    try {

      final response = await _dio.put(
        endpoint,
        data: formData,
        options: Options(
          headers: headers,
          contentType: "multipart/form-data",
        ),
      );

      if (debugMode) {
        print("Status : ${response.statusCode}");
        print("Response : ${response.data}");
      }

      return response;

    } on DioException catch (e) {

      if (debugMode) {
        print(e.response?.data);
      }

      rethrow;
    }
  }


  /* ============================================================
                            POST
     ============================================================ */

  Future<Map<String, dynamic>?> post(
      String endpoint,
      Map<String, dynamic> body, {
        bool requireAuth = false,
      }) async {
    final uri = Uri.parse("$baseUrl$endpoint");

    final headers = _buildHeaders(
      contentType: "application/x-www-form-urlencoded",
      requireAuth: requireAuth,
    );

    _logRequest(method: "POST", uri: uri, body: body, headers: headers);

    try {
      final response = await http.post(
        uri,
        headers: headers,
        body: body.map((k, v) => MapEntry(k, v.toString())),
      );

      _logResponse(response);
      final result = _safeJson(response);

      _logResult(result != null, result?["message"] ?? "Request Failed");
      return result;

    } on SocketException {
      AppToast.error("No internet connection");
      _logResult(false, "No internet connection");
      return null;
    } catch (e) {
      AppToast.error("Something went wrong");
      _logResult(false, e.toString());
      return null;
    }
  }

  /* ============================================================
                         POST JSON
     ============================================================ */

  Future<Map<String, dynamic>?> postJson(
      String endpoint,
      Map<String, dynamic> body, {
        bool requireAuth = false,
      }) async {
    final uri = Uri.parse("$baseUrl$endpoint");

    final headers = _buildHeaders(
      contentType: "application/json",
      requireAuth: requireAuth,
    );

    _logRequest(method: "POST JSON", uri: uri, body: body, headers: headers);

    try {
      final response = await http.post(
        uri,
        headers: headers,
        body: jsonEncode(body),
      );

      _logResponse(response);
      final result = _safeJson(response);

      _logResult(result != null, result?["message"] ?? "Request Failed");
      return result;

    } on SocketException {
      AppToast.error("No internet connection");
      _logResult(false, "No internet connection");
      return null;
    } catch (e) {
      AppToast.error("Something went wrong");
      _logResult(false, e.toString());
      return null;
    }
  }

  /* ============================================================
                            GET
     ============================================================ */

  Future<dynamic> get(
      String endpoint, {
        bool requireAuth = false,
      }) async {
    final uri = Uri.parse("$baseUrl$endpoint");

    final headers = {
      "Accept": "application/json",
    };

    if (requireAuth && SessionManager.token.isNotEmpty) {
      headers["Authorization"] = "Bearer ${SessionManager.token}";
    }

    _logRequest(method: "GET", uri: uri, headers: headers);

    try {
      final response = await http.get(uri, headers: headers);

      _logResponse(response);
      final result = _safeJson(response);

      _logResult(result != null, result?["message"] ?? "Request Failed");
      return result;

    } on SocketException {
      AppToast.error("No internet connection");
      _logResult(false, "No internet connection");
      return null;
    } catch (e) {
      AppToast.error("Something went wrong");
      _logResult(false, e.toString());
      return null;
    }
  }



  /* ============================================================
                          PATCH
   ============================================================ */

  Future<Map<String, dynamic>?> patch(
      String endpoint, {
        Map<String, dynamic>? body,
        bool requireAuth = false,
      }) async {

    final uri = Uri.parse("$baseUrl$endpoint");

    final headers = _buildHeaders(
      contentType: "application/json",
      requireAuth: requireAuth,
    );

    _logRequest(
      method: "PATCH",
      uri: uri,
      body: body,
      headers: headers,
    );

    try {
      final response = await http.patch(
        uri,
        headers: headers,
        body: body != null ? jsonEncode(body) : null,
      );

      _logResponse(response);

      final result = _safeJson(response);

      _logResult(
        result != null,
        result?["message"] ?? "Request Failed",
      );

      return result;

    } on SocketException {
      AppToast.error("No internet connection");
      _logResult(false, "No internet connection");
      return null;
    } catch (e) {
      AppToast.error("Something went wrong");
      _logResult(false, e.toString());
      return null;
    }
  }


  Future<Map<String, dynamic>?>
  deleteWithBody(
      String endpoint,
      Map<String, dynamic> body,
      ) async {

    final uri =
    Uri.parse("$baseUrl$endpoint");

    final headers = {
      "Content-Type":
      "application/json",
      "Accept":
      "application/json",
      "Authorization":
      "Bearer ${SessionManager.token}",
    };
    print("Authorization Header = Bearer ${SessionManager.token}");
    final request =
    http.Request(
      "DELETE",
      uri,
    );

    request.headers.addAll(
      headers,
    );

    request.body =
        jsonEncode(body);

    final streamed =
    await request.send();

    final response =
    await http.Response
        .fromStream(
      streamed,
    );

    return _safeJson(
      response,
    );
  }


  /* ============================================================
                          PUT JSON
     ============================================================ */

  Future<Map<String, dynamic>?> putJson(
      String endpoint,
      Map<String, dynamic> body, {
        bool requireAuth = false,
      }) async {
    final uri = Uri.parse("$baseUrl$endpoint");

    final headers = _buildHeaders(
      contentType: "application/json",
      requireAuth: requireAuth,
    );

    _logRequest(method: "PUT JSON", uri: uri, body: body, headers: headers);

    try {
      final response = await http.put(
        uri,
        headers: headers,
        body: jsonEncode(body),
      );

      _logResponse(response);
      final result = _safeJson(response);

      _logResult(result != null, result?["message"] ?? "Request Failed");
      return result;

    } on SocketException {
      AppToast.error("No internet connection");
      _logResult(false, "No internet connection");
      return null;
    } catch (e) {
      AppToast.error("Something went wrong");
      _logResult(false, e.toString());
      return null;
    }
  }

  /* ============================================================
                            PUT
     ============================================================ */

  Future<Map<String, dynamic>?> put(
      String endpoint,
      Map<String, dynamic> body, {
        bool requireAuth = false,
      }) async {
    final uri = Uri.parse("$baseUrl$endpoint");

    final headers = _buildHeaders(
      contentType: "application/x-www-form-urlencoded",
      requireAuth: requireAuth,
    );

    _logRequest(method: "PUT", uri: uri, body: body, headers: headers);

    try {
      final response = await http.put(
        uri,
        headers: headers,
        body: body.map((k, v) => MapEntry(k, v.toString())),
      );

      _logResponse(response);
      final result = _safeJson(response);

      _logResult(result != null, result?["message"] ?? "Request Failed");
      return result;

    } on SocketException {
      AppToast.error("No internet connection");
      _logResult(false, "No internet connection");
      return null;
    } catch (e) {
      AppToast.error("Something went wrong");
      _logResult(false, e.toString());
      return null;
    }
  }

  /* ============================================================
                            DELETE
     ============================================================ */

  Future<Map<String, dynamic>?> delete(
      String endpoint, {
        bool requireAuth = false,
      }) async {
    final uri = Uri.parse("$baseUrl$endpoint");

    final headers = _buildHeaders(
      contentType: "application/json",
      requireAuth: requireAuth,
    );

    _logRequest(method: "DELETE", uri: uri, headers: headers);

    try {
      final response = await http.delete(uri, headers: headers);

      _logResponse(response);
      final result = _safeJson(response);

      _logResult(result != null, result?["message"] ?? "Request Failed");
      return result;

    } on SocketException {
      AppToast.error("No internet connection");
      _logResult(false, "No internet connection");
      return null;
    } catch (e) {
      AppToast.error("Something went wrong");
      _logResult(false, e.toString());
      return null;
    }
  }

  /* ============================================================
                        SAFE JSON HANDLER
     ============================================================ */

  Map<String, dynamic>? _safeJson(http.Response response) {
    if (response.body.isEmpty) {
      AppToast.error("Empty server response");
      return null;
    }

    if (response.headers['content-type']?.contains('text/html') == true) {
      AppToast.error("Server error occurred");
      return null;
    }

    try {
      final decoded = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (decoded["message"] != null) {
          AppToast.success(decoded["message"]);
        }
        return decoded;
      }

      AppToast.error(decoded["message"] ?? "Request failed");
      return null;

    } catch (e) {
      AppToast.error("Invalid response from server");
      return null;
    }
  }
}