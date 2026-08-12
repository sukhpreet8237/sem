import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/auth/transferProductModule/transfer_product_model.dart';
import 'package:sem_group_new/features/auth/transferProductModule/transfer_product_repository.dart';

final transferProductProvider = StateNotifierProvider<
    TransferProductViewModel,
    AsyncValue<void>>((ref) {

  return TransferProductViewModel();

});

class TransferProductViewModel
    extends StateNotifier<AsyncValue<void>> {

  TransferProductViewModel()
      : super(const AsyncData(null));

  final repo = TransferProductRepository();

  Future<void> transferProduct({
    required TransferProductRequest request,
  }) async {

    state = const AsyncLoading();

    try {

      await repo.transferProduct(
        request: request,
      );

      state = const AsyncData(null);

    } catch (e, st) {

      state = AsyncError(
        e,
        st,
      );

      rethrow;

    }

  }

}