import 'package:sem_group_new/network/api_client.dart';

class SearchRepository {

  final ApiClient api = ApiClient();

  Future<List<dynamic>> search({
    required String endpoint,
    required String keyword,
  }) async {

    final response = await api.post(
      endpoint,
      {
        "keyword": keyword,
      },
    );

    if (response == null) {
      return [];
    }

    return response["data"] ?? [];
  }
}