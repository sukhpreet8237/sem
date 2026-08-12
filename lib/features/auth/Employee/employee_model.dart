// ─── lib/features/auth/Employee/employee_model.dart ───

// ── Safe parsers ──────────────────────────────────────────────────────────
int _toInt(dynamic v) {
  if (v == null) return 0;
  if (v is int) return v;
  if (v is double) return v.toInt();
  if (v is String) return int.tryParse(v) ?? 0;
  return 0;
}

DateTime _toDate(dynamic v) =>
    (v == null ? DateTime.now() : DateTime.tryParse(v.toString()) ?? DateTime.now()).toLocal();

// ══════════════════════════════════════════════════════════════════════════════
//  INCREMENT HISTORY ENTRY
// ══════════════════════════════════════════════════════════════════════════════

class IncrementHistory {
  final String id;
  final int amount;
  final int previousSalary;
  final int newSalary;
  final DateTime updatedAt;

  const IncrementHistory({
    required this.id,
    required this.amount,
    required this.previousSalary,
    required this.newSalary,
    required this.updatedAt,
  });

  factory IncrementHistory.fromJson(Map<String, dynamic> json) =>
      IncrementHistory(
        id: json['_id'] ?? '',
        amount: _toInt(json['amount']),
        previousSalary: _toInt(json['previous_salary']),
        newSalary: _toInt(json['new_salary']),
        updatedAt: _toDate(json['updated_at']),
      );
}

// ══════════════════════════════════════════════════════════════════════════════
//  ACCOUNT DETAILS
// ══════════════════════════════════════════════════════════════════════════════

class AccountDetails {
  final String id;
  final String bankName;
  final String accountNumber;
  final String ifscCode;
  final String upiId;

  const AccountDetails({
    this.id = '',
    required this.bankName,
    required this.accountNumber,
    required this.ifscCode,
    required this.upiId,
  });

  factory AccountDetails.empty() => const AccountDetails(
      bankName: '', accountNumber: '', ifscCode: '', upiId: '');

  factory AccountDetails.fromJson(Map<String, dynamic> json) => AccountDetails(
    id: json['_id'] ?? '',
    bankName: json['bank_name'] ?? '',
    accountNumber: json['account_number'] ?? '',
    ifscCode: json['ifsc_code'] ?? '',
    upiId: json['upi_id'] ?? '',
  );

  Map<String, dynamic> toJson() => {
    'bank_name': bankName,
    'account_number': accountNumber,
    'ifsc_code': ifscCode,
    'upi_id': upiId,
  };

  AccountDetails copyWith({
    String? bankName,
    String? accountNumber,
    String? ifscCode,
    String? upiId,
  }) =>
      AccountDetails(
        id: id,
        bankName: bankName ?? this.bankName,
        accountNumber: accountNumber ?? this.accountNumber,
        ifscCode: ifscCode ?? this.ifscCode,
        upiId: upiId ?? this.upiId,
      );
}

// ══════════════════════════════════════════════════════════════════════════════
//  EMPLOYEE
// ══════════════════════════════════════════════════════════════════════════════

class Employee {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String gender;
  final DateTime joiningDate;
  final String company;
  final String panCard;
  final String aadhaarCard;
  final String photo;
  final int currentSalary;
  final String status;
  final AccountDetails accountDetails;
  final DateTime createdAt;
  final DateTime updatedAt;

  // ── Increment fields (new) ───────────────────────────────────────
  final int increment;
  final List<IncrementHistory> incrementHistory;

  const Employee({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.gender,
    required this.joiningDate,
    required this.company,
    required this.panCard,
    required this.aadhaarCard,
    required this.photo,
    required this.currentSalary,
    required this.status,
    required this.accountDetails,
    required this.createdAt,
    required this.updatedAt,
    this.increment = 0,
    this.incrementHistory = const [],
  });

  factory Employee.fromJson(Map<String, dynamic> json) => Employee(
    id: json['_id'] ?? '',
    name: json['name'] ?? '',
    phone: json['phone'] ?? '',
    email: json['email'] ?? '',
    gender: json['gender'] ?? '',
    joiningDate: _toDate(json['joining_date']),
    company: json['company'] ?? '',
    panCard: json['pan_card'] ?? '',
    aadhaarCard: json['aadhaar_card'] ?? '',
    photo: json['photo'] ?? '',
    // ✅ safe cast — API can return String "45000" or int 45000
    currentSalary: _toInt(json['current_salary']),
    status: json['status'] ?? 'active',
    accountDetails: json['account_details'] != null
        ? AccountDetails.fromJson(
        json['account_details'] as Map<String, dynamic>)
        : AccountDetails.empty(),
    createdAt: _toDate(json['createdAt']),
    updatedAt: _toDate(json['updatedAt']),
    // ── Increment (safe, absent in older records → 0 / []) ───
    increment: _toInt(json['increment']),
    incrementHistory: (json['increment_history'] as List<dynamic>? ?? [])
        .map((e) =>
        IncrementHistory.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  // ── Computed helpers ─────────────────────────────────────────────
  bool get hasPhoto => photo.startsWith('http');
  bool get hasPan => panCard.startsWith('http');
  bool get hasAadhaar => aadhaarCard.startsWith('http');
  bool get isActive => status.toLowerCase() == 'active';
  bool get hasIncrements => incrementHistory.isNotEmpty;

  /// Salary before the very first increment
  int get baseSalary => incrementHistory.isNotEmpty
      ? incrementHistory.first.previousSalary
      : currentSalary;

  /// Total increment given across all history entries
  int get totalIncrementGiven =>
      incrementHistory.fold(0, (sum, h) => sum + h.amount);

  String get initials {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : 'E';
  }

  /// Returns a copy with updated salary + increment fields
  Employee withIncrement({
    required int newSalary,
    required int incrementAmount,
    required List<IncrementHistory> history,
  }) =>
      Employee(
        id: id,
        name: name,
        phone: phone,
        email: email,
        gender: gender,
        joiningDate: joiningDate,
        company: company,
        panCard: panCard,
        aadhaarCard: aadhaarCard,
        photo: photo,
        currentSalary: newSalary,
        status: status,
        accountDetails: accountDetails,
        createdAt: createdAt,
        updatedAt: DateTime.now(),
        increment: incrementAmount,
        incrementHistory: history,
      );
}

const kGenderOptions = ['male', 'female', 'other'];
const kStatusOptions = ['active', 'inactive'];
























// ─── lib/features/auth/model/employee_model.dart ───

// class AccountDetails {
//   final String id;
//   final String bankName;
//   final String accountNumber;
//   final String ifscCode;
//   final String upiId;
//
//   const AccountDetails({
//     this.id = '',
//     required this.bankName,
//     required this.accountNumber,
//     required this.ifscCode,
//     required this.upiId,
//   });
//
//   factory AccountDetails.empty() => const AccountDetails(
//       bankName: '', accountNumber: '', ifscCode: '', upiId: '');
//
//   factory AccountDetails.fromJson(Map<String, dynamic> json) => AccountDetails(
//     id: json['_id'] ?? '',
//     bankName: json['bank_name'] ?? '',
//     accountNumber: json['account_number'] ?? '',
//     ifscCode: json['ifsc_code'] ?? '',
//     upiId: json['upi_id'] ?? '',
//   );
//
//   Map<String, dynamic> toJson() => {
//     'bank_name': bankName,
//     'account_number': accountNumber,
//     'ifsc_code': ifscCode,
//     'upi_id': upiId,
//   };
//
//   AccountDetails copyWith({
//     String? bankName,
//     String? accountNumber,
//     String? ifscCode,
//     String? upiId,
//   }) =>
//       AccountDetails(
//         id: id,
//         bankName: bankName ?? this.bankName,
//         accountNumber: accountNumber ?? this.accountNumber,
//         ifscCode: ifscCode ?? this.ifscCode,
//         upiId: upiId ?? this.upiId,
//       );
// }
//
// class Employee {
//   final String id;
//   final String name;
//   final String phone;
//   final String email;
//   final String gender;
//   final DateTime joiningDate;
//   final String company;
//   final String panCard;
//   final String aadhaarCard;
//   final String photo;
//   final int currentSalary;
//   final String status;
//   final AccountDetails accountDetails;
//   final DateTime createdAt;
//   final DateTime updatedAt;
//
//   const Employee({
//     required this.id,
//     required this.name,
//     required this.phone,
//     required this.email,
//     required this.gender,
//     required this.joiningDate,
//     required this.company,
//     required this.panCard,
//     required this.aadhaarCard,
//     required this.photo,
//     required this.currentSalary,
//     required this.status,
//     required this.accountDetails,
//     required this.createdAt,
//     required this.updatedAt,
//   });
//
//   factory Employee.fromJson(Map<String, dynamic> json) => Employee(
//     id: json['_id'] ?? '',
//     name: json['name'] ?? '',
//     phone: json['phone'] ?? '',
//     email: json['email'] ?? '',
//     gender: json['gender'] ?? '',
//     joiningDate: json['joining_date'] != null
//         ? DateTime.tryParse(json['joining_date']) ?? DateTime.now()
//         : DateTime.now(),
//     company: json['company'] ?? '',
//     panCard: json['pan_card'] ?? '',
//     aadhaarCard: json['aadhaar_card'] ?? '',
//     photo: json['photo'] ?? '',
//     currentSalary: (json['current_salary'] as num?)?.toInt() ?? 0,
//     status: json['status'] ?? 'active',
//     accountDetails: json['account_details'] != null
//         ? AccountDetails.fromJson(
//         json['account_details'] as Map<String, dynamic>)
//         : AccountDetails.empty(),
//     createdAt: json['createdAt'] != null
//         ? DateTime.tryParse(json['createdAt']) ?? DateTime.now()
//         : DateTime.now(),
//     updatedAt: json['updatedAt'] != null
//         ? DateTime.tryParse(json['updatedAt']) ?? DateTime.now()
//         : DateTime.now(),
//   );
//
//   bool get hasPhoto => photo.startsWith('http');
//   bool get hasPan => panCard.startsWith('http');
//   bool get hasAadhaar => aadhaarCard.startsWith('http');
//   bool get isActive => status.toLowerCase() == 'active';
//
//   String get initials {
//     final parts = name.trim().split(' ');
//     if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
//     return name.isNotEmpty ? name[0].toUpperCase() : 'E';
//   }
// }
//
// const kGenderOptions = ['male', 'female', 'other'];
// const kStatusOptions = ['active', 'inactive'];