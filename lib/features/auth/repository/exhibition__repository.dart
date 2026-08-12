import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:sem_group_new/features/auth/model/client_model.dart';
import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
import 'package:sem_group_new/network/api_client.dart';
import 'package:sem_group_new/network/api_endpoints.dart';

class ExhibitionRepository {
  final ApiClient _api = ApiClient();

  /// ============================ EXHIBITIONS =================================

  Future<List<Exhibition>> getExhibitions() async {
    final res = await _api.get(ApiEndpoints.getExhibitions);
    return (res?['data'] as List)
        .map((e) => Exhibition.fromJson(e))
        .toList();
  }

  Future<Exhibition> getSingle(String id) async {
        final res = await _api.get(ApiEndpoints.getSngleExhibition(id));
    return Exhibition.fromJson(res?['data']);
  }

  Future<void> addExhibtion(Map<String, dynamic> body) async {
    await _api.post(ApiEndpoints.createExhibition, body,requireAuth: true);
  }

  Future<void> updateExhibition(String id, Map<String, dynamic> body) async {
    await _api.put(ApiEndpoints.updateExhibition(id), body,requireAuth: true);
  }

  Future<void> deleteExhibition(String id) async {
    await _api.delete(ApiEndpoints.deleteExhibition(id),requireAuth: true);
  }

  /// ================= EXCEL UPLOAD =================

  Future<void> uploadExcelClients(String filePath) async {
    final uri = Uri.parse("https://api.semgroup.in/upload-excel");

    final request = http.MultipartRequest(
      "POST",
      uri,
    );

    request.headers["Accept"] = "application/json";

    request.files.add(
      await http.MultipartFile.fromPath(
        "file",
        filePath,
        contentType: MediaType(
          "application",
          "vnd.openxmlformats-officedocument.spreadsheetml.sheet",
        ),
      ),
    );

    final response = await request.send();
    final body = await response.stream.bytesToString();

    print("STATUS : ${response.statusCode}");
    print("BODY : $body");

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception(body);
    }
  }
  // Future<List<ExhibitionClient>> getExhibitionClients(
  //     String exhibitionId) async {
  //   final response = await http.get(
  //     Uri.parse('https://api.semgroup.in/$exhibitionId/clients'),
  //   );
  //   final data = jsonDecode(response.body);
  //   return (data['clients'] as List)
  //       .map((e) => ExhibitionClient.fromJson(e as Map<String, dynamic>))
  //       .toList();
  // }

  /// ================= CLIENT FETCH =================

  Future<Client> getClientById(String clientId) async {
    final res = await _api.get(ApiEndpoints.clientById(clientId));
    return Client.fromJson(res?['data']);
  }

  Future<List<Client>> getClientsByIds(List<String> clientIds) async {
    final List<Client> clients = [];
    for (final id in clientIds) {
      try {
        final client = await getClientById(id);
        clients.add(client);
      } catch (e) {
        // ignore broken / deleted clients
      }
    }
    return clients;
}


  Future<void> addClientToExhibition(
      String exhibitionId,
      String clientId,
      ) async {

    await _api.post(
      ApiEndpoints.linkClientToExhibition(
        clientId, exhibitionId,
      ),
      {},
    );
  }

 // Future<void> addClientToExhibition(
 //      String exhibitionId,
 //      String clientId,
 //      ) async {
 //    await _api.put(
 //      ApiEndpoints.linkClientToExhibition(exhibitionId),
 //      {
 //        "clientid": clientId, // backend expects this key
 //      },
 //    );
 //  }


  Future<List<ExhibitionClient>> getExhibitionClients(
      String exhibitionId,
      ) async {

    final res = await _api.get(
      ApiEndpoints.exhibitionClients(
        exhibitionId,
      ),
    );

    return (res["data"] as List).map((e) {

      print("RAW CLIENT JSON");
      print(e);

      return ExhibitionClient.fromJson(e);

    }).toList();
  }

}




// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:sem_group_new/features/auth/model/client_model.dart';
// import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
// import 'package:sem_group_new/network/api_client.dart';
// import 'package:sem_group_new/network/api_endpoints.dart';
//
// class ExhibitionRepository {
//   final ApiClient _api = ApiClient();
//
//   /// ================= EXHIBITIONS =================
//
//   Future<List<Exhibition>> getExhibitions() async {
//     final res = await _api.get(ApiEndpoints.getExhibitions);
//     return (res?['data'] as List)
//         .map((e) => Exhibition.fromJson(e))
//         .toList();
//   }
//
//   Future<Exhibition> getSingle(String id) async {
//     final res = await _api.get(ApiEndpoints.getSngleExhibition(id));
//     return Exhibition.fromJson(res?['data']);
//   }
//
//   Future<void> addExhibtion(Map<String, dynamic> body) async {
//     await _api.post(ApiEndpoints.createExhibition, body);
//   }
//
//   Future<void> updateExhibition(String id, Map<String, dynamic> body) async {
//     await _api.put(ApiEndpoints.updateExhibition(id), body);
//   }
//
//   Future<void> deleteExhibition(String id) async {
//     await _api.delete(ApiEndpoints.deleteExhibition(id));
//   }
//
//   /// ================= CLIENT LINKING =================
//
//   /// 🔗 Link client to exhibition
//   // Future<void> addClientToExhibition(
//   //     String exhibitionId,
//   //     String clientId,
//   //     ) async {
//   //   await _api.put(
//   //     ApiEndpoints.linkClientToExhibition(exhibitionId),
//   //     {
//   //       "clientid": clientId, // backend expects this key
//   //     },
//   //   );
//   // }
//
//
//   // Add these two methods in your ExhibitionRepository
//
//   Future<void> uploadExcelClients(String filePath) async {
//     final request = http.MultipartRequest(
//       'POST',
//       Uri.parse('http://187.127.135.28:8000/uploadexcel'),
//     );
//     request.files.add(
//       await http.MultipartFile.fromPath('file', filePath),
//     );
//     final streamed = await request.send();
//     if (streamed.statusCode != 200) throw Exception("Upload failed");
//   }
//
//   Future<List<ExhibitionClient>> getExhibitionClients(
//       String exhibitionId) async {
//     final response = await http.get(
//       Uri.parse('http://187.127.135.28:8000/$exhibitionId/clients'),
//     );
//     final data = jsonDecode(response.body);
//     return (data['clients'] as List)
//         .map((e) => ExhibitionClient.fromJson(e as Map<String, dynamic>))
//         .toList();
//   }
// }
//
//   /// ================= CLIENT FETCH =================
//
//   /// 🔹 Fetch single client (REQUIRED)
//   Future<Client> getClientById(String clientId) async {
//     final res =
//     await http.get(ApiEndpoints.clientById(clientId) as Uri);
//     return Client.fromJson(res?['data']);
//   }
//
//   /// 🔹 Fetch multiple clients from ID list
//   Future<List<Client>> getClientsByIds(List<String> clientIds) async {
//     final List<Client> clients = [];
//
//     for (final id in clientIds) {
//       try {
//         final client = await getClientById(id);
//         clients.add(client);
//       } catch (e) {
//         // ignore broken / deleted clients
//       }
//     }
//
//     return clients;
//   }
// }
