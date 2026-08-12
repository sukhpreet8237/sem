import 'package:dio/dio.dart';

import '../model/labour_summary_model.dart';

class LabourSummaryRepository {
  final Dio dio;

  LabourSummaryRepository(this.dio);

  Future<LabourSummaryModel> getLabourSummary(
      String labourId,
      ) async {
    try {
      final response = await dio.get(
        "/labour/$labourId/summary",
      );

      final responseData =
      Map<String, dynamic>.from(
        response.data,
      );

      if (responseData["success"] != true) {
        throw Exception(
          "Failed to load labour summary",
        );
      }

      final data = responseData["data"];

      if (data == null) {
        throw Exception(
          "Labour summary data not found",
        );
      }

      return LabourSummaryModel.fromJson(
        Map<String, dynamic>.from(data),
      );
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?["message"] ??
            e.message ??
            "Failed to load labour summary",
      );
    } catch (e) {
      throw Exception(
        "Failed to load labour summary: $e",
      );
    }
  }
}