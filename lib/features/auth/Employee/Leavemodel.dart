// ─── lib/features/auth/Employee/leave_model.dart ───

class LeaveEmployee {
  final String id;
  final String name;
  final String phone;
  final String email;

  const LeaveEmployee({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
  });

  factory LeaveEmployee.fromJson(Map<String, dynamic> json) => LeaveEmployee(
    id: json['_id'] ?? '',
    name: json['name'] ?? '',
    phone: json['phone'] ?? '',
    email: json['email'] ?? '',
  );
}

class LeaveRecord {
  final String id;
  final int month;
  final int year;
  final int leaveCount;
  final List<DateTime> leaveDates;
  final String leaveType;
  final String reason;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Populated only in the GET response (nested object)
  final LeaveEmployee? employee;

  /// Populated only in the POST response (plain string id)
  final String? employeeId;

  const LeaveRecord({
    required this.id,
    required this.month,
    required this.year,
    required this.leaveCount,
    required this.leaveDates,
    required this.leaveType,
    required this.reason,
    required this.createdAt,
    required this.updatedAt,
    this.employee,
    this.employeeId,
  });

  factory LeaveRecord.fromJson(Map<String, dynamic> json) {
    // employee field can be a Map (GET) or a String id (POST)
    LeaveEmployee? emp;
    String? empId;
    final empField = json['employee'];
    if (empField is Map<String, dynamic>) {
      emp = LeaveEmployee.fromJson(empField);
    } else if (empField is String) {
      empId = empField;
    }

    return LeaveRecord(
      id: json['_id'] ?? '',
      // ✅ _toInt() safely handles String "5", int 5, double 5.0 — no more cast errors
      month: _toInt(json['month']),
      year: _toInt(json['year']),
      leaveCount: _toInt(json['leave_count']),
      leaveDates: (json['leave_dates'] as List<dynamic>? ?? [])
          .map((d) => (DateTime.tryParse(d.toString()) ?? DateTime.now()).toLocal())
          .toList(),
      leaveType: _str(json['leave_type'], 'unpaid'),
      reason: _str(json['reason'], ''),
      createdAt: _toDate(json['createdAt']),
      updatedAt: _toDate(json['updatedAt']),
      employee: emp,
      employeeId: empId,
    );
  }

  String get monthName {
    const names = [
      '', 'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return month >= 1 && month <= 12 ? names[month] : 'Unknown';
  }


  bool get isPaid => leaveType.toLowerCase() == 'paid';
}

// ── Safe parsers ───────────────────────────────────────────────────────────

/// Converts String "5", int 5, double 5.0 → int 5.  Returns 0 on null/error.
int _toInt(dynamic value) {
  if (value == null) return 0;
  if (value is int) return value;
  if (value is double) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}

/// Safely converts any value to String, returning [fallback] on null.
String _str(dynamic value, String fallback) {
  if (value == null) return fallback;
  return value.toString();
}

/// Safely parses an ISO date string, returns DateTime.now() on null/error.
DateTime _toDate(dynamic value) {
  if (value == null) return DateTime.now();
  return (DateTime.tryParse(value.toString()) ?? DateTime.now()).toLocal();
}