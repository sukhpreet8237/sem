import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/exhibition_summary_model.dart';
import '../repository/exhibition_summary_repository.dart';

final exhibitionSummaryRepositoryProvider =
Provider<ExhibitionSummaryRepository>((ref) {
  return ExhibitionSummaryRepository();
});

final exhibitionSummaryProvider = FutureProvider.family<
    ExhibitionSummaryModel,
    String>((ref, exhibitionId) async {

  final repo = ref.read(
    exhibitionSummaryRepositoryProvider,
  );

  return repo.getSummary(exhibitionId);
});