import 'package:sem_group_new/features/summary_dashboard_screen/model/exhibition_summary_model.dart';
import 'package:sem_group_new/network/api_client.dart';
import 'package:sem_group_new/network/api_endpoints.dart';

class ExhibitionSummaryRepository {
  final ApiClient _api = ApiClient();

  Future<ExhibitionSummaryModel> getSummary(
      String exhibitionId) async {

    final res = await _api.get(
      ApiEndpoints.exhibitionSummary(exhibitionId),
    );

    return ExhibitionSummaryModel.fromJson(
      res["data"],
    );
  }
}