// ============================================================
// 📁 lib/core/role_permissions.dart
//
// 🔑 SINGLE SOURCE OF TRUTH FOR ROLE PERMISSIONS
//
// HOW TO ADD A NEW ROLE IN FUTURE:
//   1. Add the role string (e.g., "manager") to _blockedModules.
//   2. List the module titles it CANNOT access.
//   3. That's it — no other file needs to change!
//
// Module titles (must match DashboardScreen items list exactly):
//   "Stock", "Labour", "Exhibitions", "Vendor", "Transport",
//   "Client", "Transaction", "Documents", "Reports"
// ============================================================


class RolePermissions {
  // Map<role, List<blocked module titles>>
  // ✅ "admin" has an empty blocked list → can access everything
  // ✅ Any role NOT in this map is treated as most restricted (same as employee)
  static const Map<String, List<String>> _blockedModules = {
    "admin":      [],                                         // full access

    "supervisor": ["Exhibitions","Client","Reports","Employe's","Finance Vendor","Activity","Quotation"],
    "employee":   ["Reports","Finance Vendor","Supervisor","Activity" ],
   // "employee": [],
    "account": ["Exhibitions","Client","Reports","Activity",],

    "labour": ["Exhibitions","Client","Reports","Employe's","Finance Vendor","Activity","Quotation"],



    // ["Stock","Contractor","Supervisor","Exhibitions","Vendor","Transport","Client","Transaction","Outgoing",
    //   "Incoming","Reports","Employe's","Manpower","Finance Vendor"],

  //  "employe":   ["Reports"],                                // blocked 1

    // ── ADD NEW ROLES BELOW ──────────────────────────────────
    // "manager":    ["Reports", "Transaction"],
    // "viewer":     ["Stock", "Labour", "Exhibitions", "Vendor",
    //                "Transport", "Client", "Transaction", "Documents"],
  };

  /// Returns true if [role] is allowed to open [moduleTitle].
  static bool canAccess(String role, String moduleTitle) {
    final normalised = role.toLowerCase().trim();

    // If role is empty or unknown → deny all (safe default)
    if (normalised.isEmpty || !_blockedModules.containsKey(normalised)) {
      return false;
    }

    final blocked = _blockedModules[normalised]!;
    return !blocked.contains(moduleTitle);
  }
}