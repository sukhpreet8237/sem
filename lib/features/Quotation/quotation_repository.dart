import 'package:sem_group_new/features/Quotation/quotation_model.dart';
import 'package:sem_group_new/network/api_client.dart';
import 'package:sem_group_new/network/api_endpoints.dart';

enum QuotationErrorType { network, server, unknown }

class QuotationException implements Exception {
  final String message;
  final QuotationErrorType type;

  const QuotationException(this.message, {this.type = QuotationErrorType.unknown});

  @override
  String toString() => message;
}

class QuotationRepository {
  final ApiClient _api = ApiClient();

  Future<void> createQuotation(Quotation quotation) async {
    final res = await _api.postJson(
      ApiEndpoints.createQuotation,
      quotation.toJson(),
      requireAuth: true,
    );

    if (res == null) {
      throw const QuotationException(
        'Failed to save quotation',
        type: QuotationErrorType.server,
      );
    }
  }

  Future<List<Quotation>> getAllQuotations() async {
    final res = await _api.get(ApiEndpoints.getAllQuotations);

    if (res == null) {
      throw const QuotationException(
        'Failed to load quotations',
        type: QuotationErrorType.server,
      );
    }

    final data = res['data'] as List<dynamic>? ?? [];
    return data.map((e) => Quotation.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<Quotation> getQuotationById(String id) async {
    final res = await _api.get(ApiEndpoints.getQuotationById(id));

    if (res == null || res['data'] == null) {
      throw const QuotationException(
        'Failed to load quotation',
        type: QuotationErrorType.server,
      );
    }

    return Quotation.fromJson(res['data'] as Map<String, dynamic>);
  }

  Future<void> updateQuotation(String id, Quotation quotation) async {
    final res = await _api.putJson(
      ApiEndpoints.updateQuotation(id),
      quotation.toJson(),
      requireAuth: true,
    );

    if (res == null) {
      throw const QuotationException(
        'Failed to update quotation',
        type: QuotationErrorType.server,
      );
    }
  }

  Future<void> deleteQuotation(String id) async {
    final res = await _api.delete(
      ApiEndpoints.deleteQuotation(id),
      requireAuth: true,
    );

    if (res == null) {
      throw const QuotationException(
        'Failed to delete quotation',
        type: QuotationErrorType.server,
      );
    }
  }
}
