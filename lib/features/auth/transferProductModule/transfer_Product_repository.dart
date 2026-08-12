import 'package:sem_group_new/features/auth/transferProductModule/transfer_product_model.dart';
import 'package:sem_group_new/network/api_client.dart';
import 'package:sem_group_new/network/api_endpoints.dart';

class TransferProductRepository {

  final ApiClient _api = ApiClient();

  Future<void> transferProduct({
    required TransferProductRequest request,
  }) async {

    await _api.post(
      ApiEndpoints.transferProduct,
      request.toJson(),requireAuth: true
    );

  }

}