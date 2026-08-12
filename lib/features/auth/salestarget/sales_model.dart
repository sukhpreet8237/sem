// ─── lib/features/auth/Employee/sales_model.dart ───

// ── Safe parsers (same pattern as leave_model) ────────────────────────────

int _toInt(dynamic v) {
  if (v == null) return 0;
  if (v is int) return v;
  if (v is double) return v.toInt();
  if (v is String) return int.tryParse(v) ?? 0;
  return 0;
}

double _toDouble(dynamic v) {
  if (v == null) return 0;
  if (v is double) return v;
  if (v is int) return v.toDouble();
  if (v is String) return double.tryParse(v) ?? 0;
  return 0;
}

String _str(dynamic v, [String fallback = '']) =>
    v == null ? fallback : v.toString();

DateTime _toDate(dynamic v) =>
    (v == null ? DateTime.now() : DateTime.tryParse(v.toString()) ?? DateTime.now()).toLocal();

// ══════════════════════════════════════════════════════════════════════════════
//  SALES EMPLOYEE  (nested in responses)
// ══════════════════════════════════════════════════════════════════════════════

class SalesEmployee {
  final String id;
  final String name;
  final String email;
  final String department;

  const SalesEmployee({
    required this.id,
    required this.name,
    required this.email,
    this.department = 'N/A',
  });

  factory SalesEmployee.fromJson(Map<String, dynamic> json) => SalesEmployee(
    id: _str(json['_id'] ?? json['id']),
    name: _str(json['name']),
    email: _str(json['email']),
    department: _str(json['department'], 'N/A'),
  );
}

// ══════════════════════════════════════════════════════════════════════════════
//  SALES REPORT  (single month — POST upsert / PATCH add-achieved response)
// ══════════════════════════════════════════════════════════════════════════════

class SalesReport {
  final String id;
  final SalesEmployee employee;
  final int month;
  final int year;
  final int target;
  final int achieved;
  final String remarks;
  final DateTime createdAt;
  final DateTime updatedAt;

  const SalesReport({
    required this.id,
    required this.employee,
    required this.month,
    required this.year,
    required this.target,
    required this.achieved,
    required this.remarks,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SalesReport.fromJson(Map<String, dynamic> json) => SalesReport(
    id: _str(json['_id']),
    employee: json['employee'] is Map<String, dynamic>
        ? SalesEmployee.fromJson(json['employee'] as Map<String, dynamic>)
        : SalesEmployee(id: _str(json['employee']), name: '', email: ''),
    month: _toInt(json['month']),
    year: _toInt(json['year']),
    target: _toInt(json['target']),
    achieved: _toInt(json['achieved']),
    remarks: _str(json['remarks']),
    createdAt: _toDate(json['createdAt']),
    updatedAt: _toDate(json['updatedAt']),
  );

  double get completionPercent =>
      target <= 0 ? 0 : (achieved / target * 100).clamp(0, 999);

  int get remaining => (target - achieved).clamp(0, target);
  bool get isAchieved => achieved >= target;
  int get overAchieved => achieved > target ? achieved - target : 0;

  String get monthName {
    const n = [
      '', 'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return month >= 1 && month <= 12 ? n[month] : 'Unknown';
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  ADD ACHIEVED SUMMARY  (extra info from PATCH response)
// ══════════════════════════════════════════════════════════════════════════════

class AchievedSummary {
  final int previousAchieved;
  final int addedAmount;
  final int newAchieved;
  final int target;
  final int remainingTarget;
  final String completionPercent;

  const AchievedSummary({
    required this.previousAchieved,
    required this.addedAmount,
    required this.newAchieved,
    required this.target,
    required this.remainingTarget,
    required this.completionPercent,
  });

  factory AchievedSummary.fromJson(Map<String, dynamic> json) =>
      AchievedSummary(
        previousAchieved: _toInt(json['previousAchieved']),
        addedAmount: _toInt(json['addedAmount']),
        newAchieved: _toInt(json['newAchieved']),
        target: _toInt(json['target']),
        remainingTarget: _toInt(json['remainingTarget']),
        completionPercent: _str(json['completionPercent'], '0%'),
      );
}

// ══════════════════════════════════════════════════════════════════════════════
//  MONTHLY BREAKDOWN  (one row in yearly report)
// ══════════════════════════════════════════════════════════════════════════════

class MonthlyBreakdown {
  final int month;
  final String monthName;
  final int year;
  final int target;
  final int achieved;
  final int remaining;
  final int overAchieved;
  final String completionPercent;
  final String performanceStatus;
  final String remarks;
  final DateTime lastUpdated;

  const MonthlyBreakdown({
    required this.month,
    required this.monthName,
    required this.year,
    required this.target,
    required this.achieved,
    required this.remaining,
    required this.overAchieved,
    required this.completionPercent,
    required this.performanceStatus,
    required this.remarks,
    required this.lastUpdated,
  });

  factory MonthlyBreakdown.fromJson(Map<String, dynamic> json) =>
      MonthlyBreakdown(
        month: _toInt(json['month']),
        monthName: _str(json['monthName']),
        year: _toInt(json['year']),
        target: _toInt(json['target']),
        achieved: _toInt(json['achieved']),
        remaining: _toInt(json['remaining']),
        overAchieved: _toInt(json['overAchieved']),
        completionPercent: _str(json['completionPercent'], '0%'),
        performanceStatus: _str(json['performanceStatus']),
        remarks: _str(json['remarks']),
        lastUpdated: _toDate(json['lastUpdated']),
      );

  double get completionDouble =>
      double.tryParse(completionPercent.replaceAll('%', '')) ?? 0;

  bool get isAchieved => achieved >= target;
}

// ══════════════════════════════════════════════════════════════════════════════
//  YEARLY SUMMARY
// ══════════════════════════════════════════════════════════════════════════════

class BestWorstMonth {
  final String month;
  final String completionPercent;
  final int achieved;
  final int target;

  const BestWorstMonth({
    required this.month,
    required this.completionPercent,
    required this.achieved,
    required this.target,
  });

  factory BestWorstMonth.fromJson(Map<String, dynamic> json) => BestWorstMonth(
    month: _str(json['month']),
    completionPercent: _str(json['completionPercent'], '0%'),
    achieved: _toInt(json['achieved']),
    target: _toInt(json['target']),
  );
}

class YearlySummary {
  final int year;
  final int totalMonthsReported;
  final int totalTarget;
  final int totalAchieved;
  final int totalRemaining;
  final String overallCompletionPercent;
  final int monthsTargetAchieved;
  final int monthsTargetMissed;
  final String overallGrade;
  final BestWorstMonth? bestMonth;
  final BestWorstMonth? worstMonth;

  const YearlySummary({
    required this.year,
    required this.totalMonthsReported,
    required this.totalTarget,
    required this.totalAchieved,
    required this.totalRemaining,
    required this.overallCompletionPercent,
    required this.monthsTargetAchieved,
    required this.monthsTargetMissed,
    required this.overallGrade,
    this.bestMonth,
    this.worstMonth,
  });

  factory YearlySummary.fromJson(Map<String, dynamic> json) => YearlySummary(
    year: _toInt(json['year']),
    totalMonthsReported: _toInt(json['totalMonthsReported']),
    totalTarget: _toInt(json['totalTarget']),
    totalAchieved: _toInt(json['totalAchieved']),
    totalRemaining: _toInt(json['totalRemaining']),
    overallCompletionPercent:
    _str(json['overallCompletionPercent'], '0%'),
    monthsTargetAchieved: _toInt(json['monthsTargetAchieved']),
    monthsTargetMissed: _toInt(json['monthsTargetMissed']),
    overallGrade: _str(json['overallGrade']),
    bestMonth: json['bestMonth'] != null
        ? BestWorstMonth.fromJson(
        json['bestMonth'] as Map<String, dynamic>)
        : null,
    worstMonth: json['worstMonth'] != null
        ? BestWorstMonth.fromJson(
        json['worstMonth'] as Map<String, dynamic>)
        : null,
  );

  double get completionDouble =>
      double.tryParse(overallCompletionPercent.replaceAll('%', '')) ?? 0;
}

// ══════════════════════════════════════════════════════════════════════════════
//  FULL YEARLY REPORT  (GET /monthly-report/:id/:year)
// ══════════════════════════════════════════════════════════════════════════════

class YearlyReport {
  final SalesEmployee employee;
  final YearlySummary yearlySummary;
  final List<MonthlyBreakdown> monthlyBreakdown;

  const YearlyReport({
    required this.employee,
    required this.yearlySummary,
    required this.monthlyBreakdown,
  });

  factory YearlyReport.fromJson(Map<String, dynamic> json) => YearlyReport(
    employee: SalesEmployee.fromJson(
        json['employee'] as Map<String, dynamic>),
    yearlySummary: YearlySummary.fromJson(
        json['yearlySummary'] as Map<String, dynamic>),
    monthlyBreakdown: (json['monthlyBreakdown'] as List<dynamic>? ?? [])
        .map((e) =>
        MonthlyBreakdown.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}