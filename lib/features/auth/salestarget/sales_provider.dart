// ─── lib/features/auth/Employee/sales_provider.dart ───



// ══════════════════════════════════════════════════════════════════════════════
//  1.  YEARLY REPORT  (GET)  — family keyed by (employeeId, year)
// ══════════════════════════════════════════════════════════════════════════════

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/auth/salestarget/sales_model.dart';
import 'package:sem_group_new/features/auth/salestarget/sales_repository.dart';

// typedef _ReportKey = ({String employeeId, int year});

typedef ReportKey = ({String employeeId, int year});

class YearlyReportNotifier
    extends StateNotifier<AsyncValue<YearlyReport>> {
  final SalesRepository _repo;
  // final _ReportKey _key;

  final ReportKey _key;

  YearlyReportNotifier(this._repo, this._key)
      : super(const AsyncValue.loading()) {
    fetch();
  }

  Future<void> fetch() async {
    state = const AsyncValue.loading();
    try {
      final report = await _repo.getYearlyReport(
          employeeId: _key.employeeId, year: _key.year);
      state = AsyncValue.data(report);
    } on SalesException catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  /// Patch a single month in the breakdown after upsert / add-achieved
  void patchReport(SalesReport updated) {
    state.whenData((report) {
      final newBreakdown = report.monthlyBreakdown.map((m) {
        if (m.month == updated.month && m.year == updated.year) {
          return MonthlyBreakdown(
            month: updated.month,
            monthName: updated.monthName,
            year: updated.year,
            target: updated.target,
            achieved: updated.achieved,
            remaining: updated.remaining,
            overAchieved: updated.overAchieved,
            completionPercent:
            '${updated.completionPercent.toStringAsFixed(2)}%',
            performanceStatus: updated.isAchieved
                ? '🏆 Target Achieved'
                : updated.completionPercent >= 75
                ? '✅ On Track'
                : updated.completionPercent >= 40
                ? '⚠️ Needs Attention'
                : '❌ Critical',
            remarks: updated.remarks,
            lastUpdated: updated.updatedAt,
          );
        }
        return m;
      }).toList();

      // Recalculate summary
      final totalTarget =
      newBreakdown.fold(0, (s, m) => s + m.target);
      final totalAchieved =
      newBreakdown.fold(0, (s, m) => s + m.achieved);
      final totalRemaining =
      newBreakdown.fold(0, (s, m) => s + m.remaining);
      final achieved =
          newBreakdown.where((m) => m.isAchieved).length;
      final missed = newBreakdown.length - achieved;
      final pct = totalTarget > 0
          ? (totalAchieved / totalTarget * 100)
          : 0.0;

      final newSummary = YearlySummary(
        year: report.yearlySummary.year,
        totalMonthsReported: newBreakdown.length,
        totalTarget: totalTarget,
        totalAchieved: totalAchieved,
        totalRemaining: totalRemaining,
        overallCompletionPercent: '${pct.toStringAsFixed(2)}%',
        monthsTargetAchieved: achieved,
        monthsTargetMissed: missed,
        overallGrade: report.yearlySummary.overallGrade,
        bestMonth: report.yearlySummary.bestMonth,
        worstMonth: report.yearlySummary.worstMonth,
      );

      state = AsyncValue.data(YearlyReport(
        employee: report.employee,
        yearlySummary: newSummary,
        monthlyBreakdown: newBreakdown,
      ));
    });
  }

  /// Add a brand-new month entry after upsert
  void addMonth(SalesReport r) {
    state.whenData((report) {
      final exists = report.monthlyBreakdown
          .any((m) => m.month == r.month && m.year == r.year);
      if (exists) {
        patchReport(r);
        return;
      }
      final newEntry = MonthlyBreakdown(
        month: r.month,
        monthName: r.monthName,
        year: r.year,
        target: r.target,
        achieved: r.achieved,
        remaining: r.remaining,
        overAchieved: r.overAchieved,
        completionPercent:
        '${r.completionPercent.toStringAsFixed(2)}%',
        performanceStatus: '❌ Critical',
        remarks: r.remarks,
        lastUpdated: r.updatedAt,
      );
      final newBreakdown = [...report.monthlyBreakdown, newEntry]
        ..sort((a, b) => a.month.compareTo(b.month));
      state = AsyncValue.data(YearlyReport(
        employee: report.employee,
        yearlySummary: report.yearlySummary,
        monthlyBreakdown: newBreakdown,
      ));
    });
  }
}

final yearlyReportProvider = StateNotifierProvider.family<
    YearlyReportNotifier, AsyncValue<YearlyReport>, ReportKey>(
      (ref, key) => YearlyReportNotifier(SalesRepository(), key),
);

// ══════════════════════════════════════════════════════════════════════════════
//  2.  UPSERT TARGET STATE  (PUT)
// ══════════════════════════════════════════════════════════════════════════════

enum SalesFormStatus { idle, loading, success, error }

class SalesFormState {
  final SalesFormStatus status;
  final SalesReport? result;
  final String? errorMessage;
  final SalesErrorType? errorType;

  const SalesFormState({
    this.status = SalesFormStatus.idle,
    this.result,
    this.errorMessage,
    this.errorType,
  });

  bool get isLoading => status == SalesFormStatus.loading;
  bool get isSuccess => status == SalesFormStatus.success;
  bool get isError => status == SalesFormStatus.error;
  bool get isNetworkError => errorType == SalesErrorType.network;

  SalesFormState copyWith({
    SalesFormStatus? status,
    SalesReport? result,
    String? errorMessage,
    SalesErrorType? errorType,
  }) =>
      SalesFormState(
        status: status ?? this.status,
        result: result ?? this.result,
        errorMessage: errorMessage,
        errorType: errorType,
      );
}

class UpsertTargetNotifier extends StateNotifier<SalesFormState> {
  final SalesRepository _repo;
  UpsertTargetNotifier(this._repo) : super(const SalesFormState());

  Future<bool> upsert({
    required String employeeId,
    required int month,
    required int year,
    required int target,
    String remarks = '',
  }) async {
    state = state.copyWith(status: SalesFormStatus.loading);
    try {
      final r = await _repo.upsertTarget(
        employeeId: employeeId,
        month: month,
        year: year,
        target: target,
        remarks: remarks,
      );
      state = state.copyWith(status: SalesFormStatus.success, result: r);
      return true;
    } on SalesException catch (e) {
      state = state.copyWith(
          status: SalesFormStatus.error,
          errorMessage: e.message,
          errorType: e.type);
      return false;
    }
  }

  void reset() => state = const SalesFormState();
}

final upsertTargetProvider =
StateNotifierProvider<UpsertTargetNotifier, SalesFormState>(
      (ref) => UpsertTargetNotifier(SalesRepository()),
);

// ══════════════════════════════════════════════════════════════════════════════
//  3.  ADD ACHIEVED STATE  (PATCH)
// ══════════════════════════════════════════════════════════════════════════════

class AddAchievedState {
  final SalesFormStatus status;
  final SalesReport? report;
  final AchievedSummary? summary;
  final String? errorMessage;
  final SalesErrorType? errorType;

  const AddAchievedState({
    this.status = SalesFormStatus.idle,
    this.report,
    this.summary,
    this.errorMessage,
    this.errorType,
  });

  bool get isLoading => status == SalesFormStatus.loading;
  bool get isSuccess => status == SalesFormStatus.success;
  bool get isError => status == SalesFormStatus.error;
  bool get isNetworkError => errorType == SalesErrorType.network;

  AddAchievedState copyWith({
    SalesFormStatus? status,
    SalesReport? report,
    AchievedSummary? summary,
    String? errorMessage,
    SalesErrorType? errorType,
  }) =>
      AddAchievedState(
        status: status ?? this.status,
        report: report ?? this.report,
        summary: summary ?? this.summary,
        errorMessage: errorMessage,
        errorType: errorType,
      );
}

class AddAchievedNotifier extends StateNotifier<AddAchievedState> {
  final SalesRepository _repo;
  AddAchievedNotifier(this._repo) : super(const AddAchievedState());

  Future<bool> addAchieved({
    required String employeeId,
    required int month,
    required int year,
    required int achieved,
  }) async {
    state = state.copyWith(status: SalesFormStatus.loading);
    try {
      final res = await _repo.addAchieved(
        employeeId: employeeId,
        month: month,
        year: year,
        achieved: achieved,
      );
      state = state.copyWith(
          status: SalesFormStatus.success,
          report: res.report,
          summary: res.summary);
      return true;
    } on SalesException catch (e) {
      state = state.copyWith(
          status: SalesFormStatus.error,
          errorMessage: e.message,
          errorType: e.type);
      return false;
    }
  }

  void reset() => state = const AddAchievedState();
}

final addAchievedProvider =
StateNotifierProvider<AddAchievedNotifier, AddAchievedState>(
      (ref) => AddAchievedNotifier(SalesRepository()),
);