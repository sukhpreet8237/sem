import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/Quotation/quotation_model.dart';
import 'package:sem_group_new/features/Quotation/quotation_repository.dart';
import 'package:sem_group_new/utils/app_toast.dart';

final quotationListProvider =
    StateNotifierProvider<QuotationListNotifier, List<Quotation>>(
  (ref) => QuotationListNotifier(QuotationRepository()),
);

class QuotationListNotifier extends StateNotifier<List<Quotation>> {
  final QuotationRepository _repository;

  QuotationListNotifier(this._repository) : super([]);

  Future<void> load() async {
    try {
      state = await _repository.getAllQuotations();
    } catch (e, s) {
      debugPrint('QUOTATION LIST ERROR: $e');
      debugPrintStack(stackTrace: s);
      AppToast.error('Failed to load quotations');
    }
  }

  Future<bool> delete(String id) async {
    try {
      await _repository.deleteQuotation(id);
      AppToast.success('Quotation deleted');
      await load();
      return true;
    } catch (e) {
      AppToast.error('Failed to delete quotation');
      return false;
    }
  }
}
