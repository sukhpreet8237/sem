import 'package:dio/dio.dart';
import 'person_model.dart';

class PersonRepository {

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "https://api.semgroup.in",
    ),
  );

  Options _authOptions(String token) {
    return Options(
      headers: {
        "Authorization": "Bearer $token",
      },
      contentType: Headers.formUrlEncodedContentType,
    );
  }
  Future<List<Person>> getPersons() async {

    final response =
    await _dio.get(
      "/getallpersons",
    );

    return (response.data["data"] as List).map((e) => Person.fromJson(e),).toList();
  }

  Future<void> createPerson({
    required String token,
    required String name,
    required String phone,
  }) async {
    await _dio.post(
      "/createperson",
      data: {
        "name": name,
        "phone": phone,
      },
      options: _authOptions(token),
    );
  }

  Future<void> updatePerson({
    required String token,
    required String id,
    required String name,
    required String phone,
  }) async {
    await _dio.put(
      "/updateperson/$id",
      data: {
        "name": name,
        "phone": phone,
      },
      options: _authOptions(token),
    );
  }

  Future<void> deletePerson({
    required String token,
    required String id,
  }) async {
    await _dio.delete(
      "/deleteperson/$id",
      options: _authOptions(token),
    );
  }

}