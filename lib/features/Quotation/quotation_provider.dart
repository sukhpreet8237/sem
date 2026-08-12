import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/Quotation/quotation_model.dart';
import 'package:sem_group_new/features/Quotation/quotation_repository.dart';

enum QuotationSubmitStatus { idle, loading, success, error }

class QuotationSubmitState {
  final QuotationSubmitStatus status;
  final String? errorMessage;

  const QuotationSubmitState({
    this.status = QuotationSubmitStatus.idle,
    this.errorMessage,
  });

  bool get isLoading => status == QuotationSubmitStatus.loading;

  QuotationSubmitState copyWith({
    QuotationSubmitStatus? status,
    String? errorMessage,
  }) {
    return QuotationSubmitState(
      status: status ?? this.status,
      errorMessage: errorMessage,
    );
  }
}

class QuotationNotifier extends StateNotifier<QuotationSubmitState> {
  final QuotationRepository _repository;

  QuotationNotifier(this._repository) : super(const QuotationSubmitState());

  Future<bool> submit(Quotation quotation) async {
    state = state.copyWith(status: QuotationSubmitStatus.loading);
    try {
      await _repository.createQuotation(quotation);
      state = state.copyWith(status: QuotationSubmitStatus.success);
      return true;
    } on QuotationException catch (e) {
      state = state.copyWith(
        status: QuotationSubmitStatus.error,
        errorMessage: e.message,
      );
      return false;
    } catch (e) {
      state = state.copyWith(
        status: QuotationSubmitStatus.error,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  Future<bool> update(String id, Quotation quotation) async {
    state = state.copyWith(status: QuotationSubmitStatus.loading);
    try {
      await _repository.updateQuotation(id, quotation);
      state = state.copyWith(status: QuotationSubmitStatus.success);
      return true;
    } on QuotationException catch (e) {
      state = state.copyWith(
        status: QuotationSubmitStatus.error,
        errorMessage: e.message,
      );
      return false;
    } catch (e) {
      state = state.copyWith(
        status: QuotationSubmitStatus.error,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  void reset() => state = const QuotationSubmitState();
}

final quotationProvider =
    StateNotifierProvider<QuotationNotifier, QuotationSubmitState>(
  (ref) => QuotationNotifier(QuotationRepository()),
);
