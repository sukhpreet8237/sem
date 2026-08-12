// ─── lib/features/auth/Employee/employee_detail_screen.dart ───

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sem_group_new/features/auth/Employee/edit_employee_screen.dart';
import 'package:sem_group_new/features/auth/Employee/employee_leave_screen.dart';
import 'package:sem_group_new/features/auth/Employee/employee_model.dart';
import 'package:sem_group_new/features/auth/Employee/employee_provider.dart';
import 'package:sem_group_new/features/auth/salestarget/employee_sales_screen.dart';
import 'package:sem_group_new/features/auth/salestarget/increment_provider.dart';
import 'package:sem_group_new/theme/app_colors.dart';

class EmployeeDetailScreen extends ConsumerStatefulWidget {
  final Employee employee;
  const EmployeeDetailScreen({super.key, required this.employee});

  @override
  ConsumerState<EmployeeDetailScreen> createState() =>
      _EmployeeDetailScreenState();
}

class _EmployeeDetailScreenState
    extends ConsumerState<EmployeeDetailScreen> {
  late Employee _employee;

  @override
  void initState() {
    super.initState();
    _employee = widget.employee;
  }

  void _goToLeave() => Navigator.push(
    context,
    MaterialPageRoute(
        builder: (_) => EmployeeLeaveScreen(employee: _employee)),
  );

  void _goToSales() => Navigator.push(
    context,
    MaterialPageRoute(
        builder: (_) => EmployeeSalesScreen(employee: _employee)),
  );

  void _openIncrementSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _IncrementSheet(
        employee: _employee,
        onSuccess: (updated) => setState(() => _employee = updated),
      ),
    );
  }

  Future<void> _confirmDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Employee"),
        content: Text(
          "Are you sure you want to delete ${_employee.name}? "
          "This will also remove their leave, salary and sales records.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Delete"),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    final success = await ref
        .read(employeeListProvider.notifier)
        .deleteEmployee(_employee.id);

    if (success && mounted) {
      Navigator.pop(context);
    }
  }

  void _openIncrementHistory() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _IncrementHistorySheet(employee: _employee),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // ── APP BAR ──────────────────────────────────────────────
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_rounded,
                  color: Colors.white, size: 20),
              onPressed: () => Navigator.pop(context, _employee),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.add_task_sharp, color: Colors.white),
                tooltip: "Sales Targets",
                onPressed: _goToSales,
              ),
              IconButton(
                icon: const Icon(Icons.edit_rounded, color: Colors.white),
                tooltip: "Edit Employee",
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) =>
                          EditEmployeeScreen(employee: _employee)),
                ).then((updated) {
                  if (updated is Employee) {
                    setState(() => _employee = updated);
                  }
                }),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline_rounded,
                    color: Colors.white),
                tooltip: "Delete Employee",
                onPressed: _confirmDelete,
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: _HeroHeader(employee: _employee),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // ── Personal ──────────────────────────────────────
                  _InfoCard(
                    icon: Icons.person_rounded,
                    title: "Personal Information",
                    color: AppColors.primary,
                    rows: [
                      _Row("Full Name", _employee.name),
                      _Row("Phone", _employee.phone),
                      _Row("Email", _employee.email),
                      _Row("Gender", _employee.gender.capitalize()),
                      _Row("Joining Date",
                          DateFormat('dd MMM yyyy')
                              .format(_employee.joiningDate)),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // ── Employment ────────────────────────────────────
                  _InfoCard(
                    icon: Icons.business_center_rounded,
                    title: "Employment Details",
                    color: const Color(0xFF0891B2),
                    rows: [
                      _Row("Company", _employee.company),
                      _Row("Salary",
                          "₹${_fmt(_employee.currentSalary)}/month"),
                      _Row("Status", _employee.status.capitalize()),
                      if (_employee.increment > 0)
                        _Row("Last Increment",
                            "+ ₹${_fmt(_employee.increment)}"),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // ── SALARY INCREMENT CARD ─────────────────────────
                  _IncrementCard(
                    employee: _employee,
                    onAddIncrement: _openIncrementSheet,
                    onViewHistory: _openIncrementHistory,
                  ),
                  const SizedBox(height: 14),

                  // ── LEAVE MANAGEMENT CARD ─────────────────────────
                  _LeaveManagementCard(onTap: _goToLeave),
                  const SizedBox(height: 14),

                  // ── Bank ──────────────────────────────────────────
                  _InfoCard(
                    icon: Icons.account_balance_rounded,
                    title: "Bank Account",
                    color: const Color(0xFF7C3AED),
                    rows: [
                      _Row("Bank", _employee.accountDetails.bankName),
                      _Row("Account No",
                          _employee.accountDetails.accountNumber,
                          copyable: true),
                      _Row("IFSC", _employee.accountDetails.ifscCode,
                          copyable: true),
                      if (_employee.accountDetails.upiId.isNotEmpty)
                        _Row("UPI ID", _employee.accountDetails.upiId,
                            copyable: true),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // ── Documents ─────────────────────────────────────
                  _DocumentsCard(employee: _employee),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  SALARY INCREMENT CARD
// ══════════════════════════════════════════════════════════════════════════════

class _IncrementCard extends StatelessWidget {
  final Employee employee;
  final VoidCallback onAddIncrement;
  final VoidCallback onViewHistory;

  const _IncrementCard({
    required this.employee,
    required this.onAddIncrement,
    required this.onViewHistory,
  });

  @override
  Widget build(BuildContext context) {
    final hasHistory = employee.hasIncrements;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFD97706), Color(0xFFB45309)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFD97706).withOpacity(0.3),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Decorative circle
          Positioned(
            right: -20, top: -20,
            child: Container(
              width: 100, height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.07),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header row
                Row(children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.trending_up_rounded,
                        color: Colors.white, size: 22),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Salary Increment",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w800)),
                        Text("Manage salary revisions",
                            style: TextStyle(
                                color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                  ),
                ]),

                // Stats row (shown when history exists)
                if (hasHistory) ...[
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(children: [
                      _IncrStat(
                        label: "Base Salary",
                        value: "₹${_fmt(employee.baseSalary)}",
                      ),
                      Container(
                          width: 1, height: 30,
                          color: Colors.white.withOpacity(0.25),
                          margin:
                          const EdgeInsets.symmetric(horizontal: 12)),
                      _IncrStat(
                        label: "Current",
                        value: "₹${_fmt(employee.currentSalary)}",
                      ),
                      Container(
                          width: 1, height: 30,
                          color: Colors.white.withOpacity(0.25),
                          margin:
                          const EdgeInsets.symmetric(horizontal: 12)),
                      _IncrStat(
                        label: "Total Raised",
                        value: "+₹${_fmt(employee.totalIncrementGiven)}",
                      ),
                    ]),
                  ),
                ],

                const SizedBox(height: 14),

                // Action buttons
                Row(children: [
                  Expanded(
                    child: _IncrBtn(
                      label: "Add Increment",
                      icon: Icons.add_rounded,
                      onTap: onAddIncrement,
                      filled: true,
                    ),
                  ),
                  if (hasHistory) ...[
                    const SizedBox(width: 10),
                    Expanded(
                      child: _IncrBtn(
                        label: "View History",
                        icon: Icons.history_rounded,
                        onTap: onViewHistory,
                        filled: false,
                      ),
                    ),
                  ],
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IncrStat extends StatelessWidget {
  final String label, value;
  const _IncrStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(children: [
        Text(value,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w800)),
        Text(label,
            style: const TextStyle(color: Colors.white70, fontSize: 9)),
      ]),
    );
  }
}

class _IncrBtn extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool filled;

  const _IncrBtn({
    required this.label,
    required this.icon,
    required this.onTap,
    required this.filled,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: filled
              ? Colors.white
              : Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(10),
          border: filled
              ? null
              : Border.all(color: Colors.white.withOpacity(0.4)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon,
                color: filled
                    ? const Color(0xFFD97706)
                    : Colors.white,
                size: 16),
            const SizedBox(width: 6),
            Text(label,
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: filled
                        ? const Color(0xFFD97706)
                        : Colors.white)),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  ADD INCREMENT BOTTOM SHEET
// ══════════════════════════════════════════════════════════════════════════════

class _IncrementSheet extends ConsumerStatefulWidget {
  final Employee employee;
  final void Function(Employee) onSuccess;

  const _IncrementSheet(
      {required this.employee, required this.onSuccess});

  @override
  ConsumerState<_IncrementSheet> createState() => _IncrementSheetState();
}

class _IncrementSheetState extends ConsumerState<_IncrementSheet> {
  final _formKey = GlobalKey<FormState>();
  final _amountCtrl = TextEditingController();

  @override
  void dispose() {
    _amountCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final success = await ref.read(incrementProvider.notifier).updateIncrement(
      employeeId: widget.employee.id,
      increment: int.tryParse(_amountCtrl.text.trim()) ?? 0,
    );

    if (!mounted) return;
    if (success) {
      final updated = ref.read(incrementProvider).updatedEmployee!;
      widget.onSuccess(updated);
      ref.read(incrementProvider.notifier).reset();
      Navigator.pop(context);
      _showSnack(
          "₹${_fmt(updated.increment)} increment applied. New salary: ₹${_fmt(updated.currentSalary)}");
    }
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      behavior: SnackBarBehavior.floating,
      backgroundColor: const Color(0xFF059669),
      shape:
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      content: Row(children: [
        const Icon(Icons.check_circle_rounded,
            color: Colors.white, size: 18),
        const SizedBox(width: 10),
        Expanded(
            child: Text(msg,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 12))),
      ]),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(incrementProvider);
    final pad = MediaQuery.of(context).viewInsets.bottom +
        MediaQuery.of(context).padding.bottom;

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + pad),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle
            Center(
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 12),
                width: 40, height: 4,
                decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2)),
              ),
            ),

            // Header
            Row(children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                    color: const Color(0xFFD97706).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.trending_up_rounded,
                    color: Color(0xFFD97706), size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Add Increment",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textPrimary)),
                    Text(widget.employee.name,
                        style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary)),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close_rounded),
                color: AppColors.textSecondary,
              ),
            ]),

            const SizedBox(height: 16),

            // Current salary info tile
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFD97706).withOpacity(0.06),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                    color: const Color(0xFFD97706).withOpacity(0.25)),
              ),
              child: Row(children: [
                _SalaryInfo(
                    label: "Current Salary",
                    value: "₹${_fmt(widget.employee.currentSalary)}"),
                Container(
                    width: 1, height: 28,
                    color: const Color(0xFFD97706).withOpacity(0.3),
                    margin: const EdgeInsets.symmetric(horizontal: 12)),
                _SalaryInfo(
                    label: "Increment #",
                    value:
                    "${widget.employee.incrementHistory.length + 1}"),
              ]),
            ),

            const SizedBox(height: 16),

            // Error banner
            if (state.isError) ...[
              _ErrBanner(
                message: state.errorMessage ?? 'Failed',
                isNetwork: state.isNetworkError,
                onRetry: _submit,
              ),
              const SizedBox(height: 14),
            ],

            // Amount field
            const _Label("Increment Amount (₹)"),
            const SizedBox(height: 8),
            TextFormField(
              controller: _amountCtrl,
              keyboardType: TextInputType.number,
              autofocus: true,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary),
              decoration: InputDecoration(
                hintText: "e.g. 5000",
                hintStyle: TextStyle(
                    color: AppColors.textSecondary.withOpacity(0.45),
                    fontWeight: FontWeight.w400,
                    fontSize: 13),
                prefixIcon: const Padding(
                  padding: EdgeInsets.only(left: 14, right: 10),
                  child: Icon(Icons.currency_rupee_rounded,
                      color: Color(0xFFD97706), size: 20),
                ),
                prefixIconConstraints: const BoxConstraints(minWidth: 0),
                filled: true,
                fillColor: AppColors.background,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: AppColors.border)),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: AppColors.border)),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(
                        color: Color(0xFFD97706), width: 2)),
                errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(
                        color: AppColors.error, width: 1.5)),
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 14),
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return "Amount required";
                if ((int.tryParse(v) ?? 0) <= 0) {
                  return "Enter a valid amount";
                }
                return null;
              },
              // Live preview of new salary
              onChanged: (_) => setState(() {}),
            ),

            // New salary preview
            if (_amountCtrl.text.isNotEmpty &&
                (int.tryParse(_amountCtrl.text) ?? 0) > 0) ...[
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFF059669).withOpacity(0.07),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: const Color(0xFF059669).withOpacity(0.25)),
                ),
                child: Row(children: [
                  const Icon(Icons.arrow_upward_rounded,
                      color: Color(0xFF059669), size: 16),
                  const SizedBox(width: 8),
                  Text(
                    "New salary will be ₹${_fmt(widget.employee.currentSalary + (int.tryParse(_amountCtrl.text) ?? 0))}",
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF059669)),
                  ),
                ]),
              ),
            ],

            const SizedBox(height: 24),

            // Submit button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: state.isLoading ? null : _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD97706),
                  foregroundColor: Colors.white,
                  disabledBackgroundColor:
                  const Color(0xFFD97706).withOpacity(0.6),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: state.isLoading
                    ? const SizedBox(
                    width: 22, height: 22,
                    child: CircularProgressIndicator(
                        strokeWidth: 2.5, color: Colors.white))
                    : const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.trending_up_rounded, size: 20),
                    SizedBox(width: 8),
                    Text("Apply Increment",
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  INCREMENT HISTORY BOTTOM SHEET
// ══════════════════════════════════════════════════════════════════════════════

class _IncrementHistorySheet extends StatelessWidget {
  final Employee employee;
  const _IncrementHistorySheet({required this.employee});

  @override
  Widget build(BuildContext context) {
    final history = employee.incrementHistory.reversed.toList();

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Center(
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40, height: 4,
              decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2)),
            ),
          ),

          // Header
          Row(children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                  color: const Color(0xFFD97706).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(11)),
              child: const Icon(Icons.history_rounded,
                  color: Color(0xFFD97706), size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Increment History",
                      style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary)),
                  Text("${employee.name} · ${history.length} revisions",
                      style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary)),
                ],
              ),
            ),
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.close_rounded),
              color: AppColors.textSecondary,
            ),
          ]),

          const SizedBox(height: 16),

          // Summary strip
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFD97706), Color(0xFFB45309)],
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(children: [
              _HistStat("Base Salary",
                  "₹${_fmt(employee.baseSalary)}"),
              _HistDiv(),
              _HistStat("Current",
                  "₹${_fmt(employee.currentSalary)}"),
              _HistDiv(),
              _HistStat("Total Raised",
                  "+₹${_fmt(employee.totalIncrementGiven)}"),
              _HistDiv(),
              _HistStat("Revisions",
                  "${history.length}"),
            ]),
          ),

          const SizedBox(height: 16),

          // History list
          ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.45,
            ),
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: history.length,
              separatorBuilder: (_, __) =>
              const Divider(height: 1, color: AppColors.border),
              itemBuilder: (_, i) {
                final h = history[i];
                final isLatest = i == 0;
                return Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 4, vertical: 12),
                  child: Row(children: [
                    // Index bubble
                    Container(
                      width: 34, height: 34,
                      decoration: BoxDecoration(
                        color: isLatest
                            ? const Color(0xFFD97706)
                            : const Color(0xFFD97706).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          "${history.length - i}",
                          style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: isLatest
                                  ? Colors.white
                                  : const Color(0xFFD97706)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: [
                            Text("+₹${_fmt(h.amount)}",
                                style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFFD97706))),
                            if (isLatest) ...[
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFD97706)
                                      .withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Text("Latest",
                                    style: TextStyle(
                                        fontSize: 9,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFFD97706))),
                              ),
                            ],
                          ]),
                          const SizedBox(height: 3),
                          Text(
                            "₹${_fmt(h.previousSalary)}  →  ₹${_fmt(h.newSalary)}",
                            style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary),
                          ),
                          Text(
                            DateFormat('dd MMM yyyy, hh:mm a')
                                .format(h.updatedAt.toLocal()),
                            style: TextStyle(
                                fontSize: 10,
                                color: AppColors.textSecondary
                                    .withOpacity(0.6)),
                          ),
                        ],
                      ),
                    ),

                    // Growth badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFF059669).withOpacity(0.08),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "+${((h.amount / h.previousSalary) * 100).toStringAsFixed(1)}%",
                        style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF059669)),
                      ),
                    ),
                  ]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _HistStat extends StatelessWidget {
  final String label, value;
  const _HistStat(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(children: [
        Text(value,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w800)),
        Text(label,
            style: const TextStyle(color: Colors.white70, fontSize: 8)),
      ]),
    );
  }
}

class _HistDiv extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    width: 1, height: 28,
    color: Colors.white.withOpacity(0.25),
    margin: const EdgeInsets.symmetric(horizontal: 6),
  );
}

class _SalaryInfo extends StatelessWidget {
  final String label, value;
  const _SalaryInfo({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(children: [
        Text(value,
            style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: Color(0xFFD97706))),
        Text(label,
            style: const TextStyle(
                fontSize: 10, color: AppColors.textSecondary)),
      ]),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  LEAVE MANAGEMENT CARD  (unchanged)
// ══════════════════════════════════════════════════════════════════════════════

class _LeaveManagementCard extends StatelessWidget {
  final VoidCallback onTap;
  const _LeaveManagementCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFDB2777), Color(0xFFBE185D)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFDB2777).withOpacity(0.28),
              blurRadius: 14,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              right: -18, top: -18,
              child: Container(
                width: 90, height: 90,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.07)),
              ),
            ),
            Row(children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(14)),
                child: const Icon(Icons.event_busy_rounded,
                    color: Colors.white, size: 26),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Leave Management",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w800)),
                      const SizedBox(height: 3),
                      Text("View & manage monthly leave records",
                          style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 12)),
                    ]),
              ),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.arrow_forward_ios_rounded,
                    color: Colors.white, size: 16),
              ),
            ]),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  HERO HEADER
// ══════════════════════════════════════════════════════════════════════════════

class _HeroHeader extends StatelessWidget {
  final Employee employee;
  const _HeroHeader({required this.employee});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0D9488), Color(0xFF0F766E)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -40, top: -30,
            child: Container(
              width: 160, height: 160,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.05)),
            ),
          ),
          Positioned(
            left: -20, bottom: 0,
            child: Container(
              width: 80, height: 80,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.04)),
            ),
          ),
          Positioned.fill(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const SizedBox(height: 40),
                Container(
                  width: 80, height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: Colors.white.withOpacity(0.15),
                    border: Border.all(
                        color: Colors.white.withOpacity(0.4), width: 2.5),
                    image: employee.hasPhoto
                        ? DecorationImage(
                        image: NetworkImage(employee.photo),
                        fit: BoxFit.cover)
                        : null,
                  ),
                  child: employee.hasPhoto
                      ? null
                      : Center(
                      child: Text(employee.initials,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.w800))),
                ),
                const SizedBox(height: 10),
                Text(employee.name,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(employee.company,
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 13)),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _HeaderChip(
                      label: employee.status.capitalize(),
                      icon: employee.isActive
                          ? Icons.check_circle_rounded
                          : Icons.cancel_rounded,
                      color: employee.isActive
                          ? const Color(0xFF6EE7B7)
                          : const Color(0xFFFCA5A5),
                    ),
                    const SizedBox(width: 10),
                    _HeaderChip(
                      label:
                      "₹${NumberFormat('#,##,###').format(employee.currentSalary)}/mo",
                      icon: Icons.currency_rupee_rounded,
                      color: Colors.white70,
                    ),
                    if (employee.increment > 0) ...[
                      const SizedBox(width: 10),
                      _HeaderChip(
                        label: "+₹${_fmt(employee.increment)}",
                        icon: Icons.trending_up_rounded,
                        color: const Color(0xFFFBBF24),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  const _HeaderChip(
      {required this.label, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: color, size: 12),
        const SizedBox(width: 4),
        Text(label,
            style: TextStyle(
                color: color, fontSize: 11, fontWeight: FontWeight.w600)),
      ]),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  INFO CARD
// ══════════════════════════════════════════════════════════════════════════════

class _Row {
  final String label, value;
  final bool copyable;
  const _Row(this.label, this.value, {this.copyable = false});
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final List<_Row> rows;

  const _InfoCard({
    required this.icon, required this.title,
    required this.color, required this.rows,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
              color: color.withOpacity(0.05),
              blurRadius: 12, offset: const Offset(0, 3)),
        ],
      ),
      child: Column(children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          decoration: BoxDecoration(
            color: color.withOpacity(0.05),
            borderRadius:
            const BorderRadius.vertical(top: Radius.circular(18)),
          ),
          child: Row(children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(9)),
              child: Icon(icon, color: color, size: 16),
            ),
            const SizedBox(width: 10),
            Text(title,
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: color)),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
              children: rows.map((r) => _InfoRow(row: r)).toList()),
        ),
      ]),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final _Row row;
  const _InfoRow({required this.row});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(
          width: 100,
          child: Text(row.label,
              style: const TextStyle(
                  fontSize: 12, color: AppColors.textSecondary)),
        ),
        Expanded(
          child: Text(row.value,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary)),
        ),
        if (row.copyable)
          GestureDetector(
            onTap: () {
              Clipboard.setData(ClipboardData(text: row.value));
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                behavior: SnackBarBehavior.floating,
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                margin: const EdgeInsets.all(16),
                duration: const Duration(seconds: 1),
                content: Text("${row.label} copied",
                    style: const TextStyle(fontSize: 12)),
              ));
            },
            child: const Icon(Icons.copy_rounded,
                size: 14, color: AppColors.textSecondary),
          ),
      ]),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  DOCUMENTS CARD
// ══════════════════════════════════════════════════════════════════════════════

class _DocumentsCard extends StatelessWidget {
  final Employee employee;
  const _DocumentsCard({required this.employee});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          decoration: BoxDecoration(
            color: const Color(0xFFDB2777).withOpacity(0.05),
            borderRadius:
            const BorderRadius.vertical(top: Radius.circular(18)),
          ),
          child: Row(children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                  color: const Color(0xFFDB2777).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(9)),
              child: const Icon(Icons.folder_rounded,
                  color: Color(0xFFDB2777), size: 16),
            ),
            const SizedBox(width: 10),
            const Text("KYC Documents",
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFDB2777))),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            Expanded(
              child: _DocTile(
                  label: "PAN Card",
                  icon: Icons.credit_card_rounded,
                  color: const Color(0xFF7C3AED),
                  imageUrl: employee.hasPan ? employee.panCard : null,
                  hasDoc: employee.hasPan),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _DocTile(
                  label: "Aadhaar",
                  icon: Icons.fingerprint_rounded,
                  color: const Color(0xFFDB2777),
                  imageUrl:
                  employee.hasAadhaar ? employee.aadhaarCard : null,
                  hasDoc: employee.hasAadhaar),
            ),
          ]),
        ),
      ]),
    );
  }
}

class _DocTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final String? imageUrl;
  final bool hasDoc;

  const _DocTile({
    required this.label, required this.icon, required this.color,
    required this.imageUrl, required this.hasDoc,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: hasDoc && imageUrl != null
          ? () => _showFull(context, imageUrl!, label)
          : null,
      child: Container(
        height: 110,
        decoration: BoxDecoration(
          color: hasDoc ? color.withOpacity(0.05) : AppColors.background,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
              color: hasDoc ? color.withOpacity(0.3) : AppColors.border),
        ),
        child: hasDoc && imageUrl != null
            ? ClipRRect(
          borderRadius: BorderRadius.circular(13),
          child: Stack(fit: StackFit.expand, children: [
            Image.network(imageUrl!, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _placeholder()),
            Positioned(
              bottom: 0, left: 0, right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withOpacity(0.6),
                      Colors.transparent,
                    ],
                  ),
                ),
                child: Text(label,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600)),
              ),
            ),
          ]),
        )
            : _placeholder(),
      ),
    );
  }

  Widget _placeholder() => Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(icon,
          color: hasDoc ? color : AppColors.textSecondary, size: 28),
      const SizedBox(height: 6),
      Text(label,
          style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: hasDoc ? color : AppColors.textSecondary)),
      if (!hasDoc) ...[
        const SizedBox(height: 2),
        Text("Not uploaded",
            style: TextStyle(
                fontSize: 9,
                color: AppColors.textSecondary.withOpacity(0.6))),
      ],
    ],
  );

  void _showFull(BuildContext ctx, String url, String title) {
    showDialog(
      context: ctx,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(children: [
            Image.network(url, fit: BoxFit.contain),
            Positioned(
              top: 8, right: 8,
              child: GestureDetector(
                onTap: () => Navigator.pop(ctx),
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                      color: Colors.black54, shape: BoxShape.circle),
                  child: const Icon(Icons.close_rounded,
                      color: Colors.white, size: 18),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  SMALL HELPERS
// ══════════════════════════════════════════════════════════════════════════════

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);
  @override
  Widget build(BuildContext context) => Text(text,
      style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.textSecondary));
}

class _ErrBanner extends StatelessWidget {
  final String message;
  final bool isNetwork;
  final VoidCallback onRetry;
  const _ErrBanner(
      {required this.message,
        required this.isNetwork,
        required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.error.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.error.withOpacity(0.3)),
      ),
      child: Row(children: [
        Icon(
            isNetwork
                ? Icons.wifi_off_rounded
                : Icons.error_outline_rounded,
            color: AppColors.error, size: 18),
        const SizedBox(width: 8),
        Expanded(
            child: Text(message,
                style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.error,
                    fontWeight: FontWeight.w500))),
        TextButton(
          onPressed: onRetry,
          style: TextButton.styleFrom(
              foregroundColor: AppColors.error,
              padding: const EdgeInsets.symmetric(horizontal: 6),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap),
          child: const Text("Retry",
              style:
              TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
        ),
      ]),
    );
  }
}

String _fmt(int v) => NumberFormat('#,##,###').format(v);

extension on String {
  String capitalize() =>
      isEmpty ? this : this[0].toUpperCase() + substring(1);
}








//
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:intl/intl.dart';
// import 'package:sem_group_new/features/auth/Employee/edit_employee_screen.dart';
// import 'package:sem_group_new/features/auth/Employee/employee_leave_screen.dart';
// import 'package:sem_group_new/features/auth/Employee/employee_model.dart';
// import 'package:sem_group_new/features/auth/salestarget/employee_sales_screen.dart';
// import 'package:sem_group_new/theme/app_colors.dart';
//
// class EmployeeDetailScreen extends ConsumerStatefulWidget {
//   final Employee employee;
//   const EmployeeDetailScreen({super.key, required this.employee});
//
//   @override
//   ConsumerState<EmployeeDetailScreen> createState() =>
//       _EmployeeDetailScreenState();
// }
//
// class _EmployeeDetailScreenState
//     extends ConsumerState<EmployeeDetailScreen> {
//   late Employee _employee;
//
//   @override
//   void initState() {
//     super.initState();
//     _employee = widget.employee;
//   }
//
//   void _goToLeave() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => EmployeeLeaveScreen(employee: _employee),
//       ),
//     );
//   }
//
//   void _goTaskScreen() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => EmployeeSalesScreen(employee: _employee,),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       body: CustomScrollView(
//         slivers: [
//           // ── APP BAR ──────────────────────────────────────────────
//           SliverAppBar(
//             expandedHeight: 220,
//             pinned: true,
//             backgroundColor: AppColors.primary,
//             foregroundColor: Colors.white,
//             elevation: 0,
//             leading: IconButton(
//               icon: const Icon(Icons.arrow_back_ios_rounded,
//                   color: Colors.white, size: 20),
//               onPressed: () => Navigator.pop(context, _employee),
//             ),
//             actions: [
//               // ✅ Leave shortcut in AppBar
//               IconButton(
//                 icon: const Icon(Icons.add_task_sharp,
//                     color: Colors.white),
//                 tooltip: "Sales Targets",
//                 onPressed: _goTaskScreen,
//               ),
//               IconButton(
//                 icon: const Icon(Icons.edit_rounded, color: Colors.white),
//                 tooltip: "Edit Employee",
//                 onPressed: () => Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => EditEmployeeScreen(employee: _employee),
//                   ),
//                 ).then((updated) {
//                   if (updated is Employee) {
//                     setState(() => _employee = updated);
//                   }
//                 }),
//               ),
//             ],
//             flexibleSpace: FlexibleSpaceBar(
//               background: _HeroHeader(employee: _employee),
//             ),
//           ),
//
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 children: [
//                   // ── Personal ──────────────────────────────────────
//                   _InfoCard(
//                     icon: Icons.person_rounded,
//                     title: "Personal Information",
//                     color: AppColors.primary,
//                     rows: [
//                       _Row("Full Name", _employee.name),
//                       _Row("Phone", _employee.phone),
//                       _Row("Email", _employee.email),
//                       _Row("Gender", _employee.gender.capitalize()),
//                       _Row("Joining Date",
//                           DateFormat('dd MMM yyyy')
//                               .format(_employee.joiningDate)),
//                     ],
//                   ),
//                   const SizedBox(height: 14),
//
//                   // ── Employment ────────────────────────────────────
//                   _InfoCard(
//                     icon: Icons.business_center_rounded,
//                     title: "Employment Details",
//                     color: const Color(0xFF0891B2),
//                     rows: [
//                       _Row("Company", _employee.company),
//                       _Row("Salary",
//                           "₹${NumberFormat('#,##,###').format(_employee.currentSalary)}/month"),
//                       _Row("Status", _employee.status.capitalize()),
//                     ],
//                   ),
//                   const SizedBox(height: 14),
//
//                   // ✅ LEAVE MANAGEMENT CARD ─────────────────────────
//                   _LeaveManagementCard(onTap: _goToLeave),
//                   const SizedBox(height: 14),
//
//                   // ── Bank ──────────────────────────────────────────
//                   _InfoCard(
//                     icon: Icons.account_balance_rounded,
//                     title: "Bank Account",
//                     color: const Color(0xFF7C3AED),
//                     rows: [
//                       _Row("Bank", _employee.accountDetails.bankName),
//                       _Row("Account No",
//                           _employee.accountDetails.accountNumber,
//                           copyable: true),
//                       _Row("IFSC", _employee.accountDetails.ifscCode,
//                           copyable: true),
//                       if (_employee.accountDetails.upiId.isNotEmpty)
//                         _Row("UPI ID", _employee.accountDetails.upiId,
//                             copyable: true),
//                     ],
//                   ),
//                   const SizedBox(height: 14),
//
//                   // ── Documents ─────────────────────────────────────
//                   _DocumentsCard(employee: _employee),
//                   const SizedBox(height: 30),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  ✅ LEAVE MANAGEMENT CARD
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _LeaveManagementCard extends StatelessWidget {
//   final VoidCallback onTap;
//   const _LeaveManagementCard({required this.onTap});
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           gradient: const LinearGradient(
//             colors: [Color(0xFFDB2777), Color(0xFFBE185D)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//           borderRadius: BorderRadius.circular(18),
//           boxShadow: [
//             BoxShadow(
//               color: const Color(0xFFDB2777).withOpacity(0.28),
//               blurRadius: 14,
//               offset: const Offset(0, 5),
//             ),
//           ],
//         ),
//         child: Stack(
//           children: [
//             // Decorative circle
//             Positioned(
//               right: -18,
//               top: -18,
//               child: Container(
//                 width: 90,
//                 height: 90,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: Colors.white.withOpacity(0.07),
//                 ),
//               ),
//             ),
//
//             Row(
//               children: [
//                 // Icon bubble
//                 Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.18),
//                     borderRadius: BorderRadius.circular(14),
//                   ),
//                   child: const Icon(
//                     Icons.event_busy_rounded,
//                     color: Colors.white,
//                     size: 26,
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//
//                 // Labels
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text(
//                         "Leave Management",
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 16,
//                           fontWeight: FontWeight.w800,
//                         ),
//                       ),
//                       const SizedBox(height: 3),
//                       Text(
//                         "View & manage monthly leave records",
//                         style: TextStyle(
//                           color: Colors.white.withOpacity(0.8),
//                           fontSize: 12,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 // Arrow
//                 Container(
//                   padding: const EdgeInsets.all(6),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.15),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: const Icon(
//                     Icons.arrow_forward_ios_rounded,
//                     color: Colors.white,
//                     size: 16,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  REST OF FILE — UNCHANGED
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _HeroHeader extends StatelessWidget {
//   final Employee employee;
//   const _HeroHeader({required this.employee});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [Color(0xFF0D9488), Color(0xFF0F766E)],
//         ),
//       ),
//       child: Stack(
//         children: [
//           Positioned(
//             right: -40, top: -30,
//             child: Container(
//               width: 160, height: 160,
//               decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: Colors.white.withOpacity(0.05)),
//             ),
//           ),
//           Positioned(
//             left: -20, bottom: 0,
//             child: Container(
//               width: 80, height: 80,
//               decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: Colors.white.withOpacity(0.04)),
//             ),
//           ),
//           Positioned.fill(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 const SizedBox(height: 40),
//                 Container(
//                   width: 80,
//                   height: 80,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(24),
//                     color: Colors.white.withOpacity(0.15),
//                     border: Border.all(
//                         color: Colors.white.withOpacity(0.4), width: 2.5),
//                     image: employee.hasPhoto
//                         ? DecorationImage(
//                         image: NetworkImage(employee.photo),
//                         fit: BoxFit.cover)
//                         : null,
//                   ),
//                   child: employee.hasPhoto
//                       ? null
//                       : Center(
//                     child: Text(
//                       employee.initials,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 32,
//                         fontWeight: FontWeight.w800,
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 Text(
//                   employee.name,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 18,
//                     fontWeight: FontWeight.w800,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   employee.company,
//                   style: TextStyle(
//                       color: Colors.white.withOpacity(0.8), fontSize: 13),
//                 ),
//                 const SizedBox(height: 10),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     _HeaderChip(
//                       label: employee.status.capitalize(),
//                       icon: employee.isActive
//                           ? Icons.check_circle_rounded
//                           : Icons.cancel_rounded,
//                       color: employee.isActive
//                           ? const Color(0xFF6EE7B7)
//                           : const Color(0xFFFCA5A5),
//                     ),
//                     const SizedBox(width: 10),
//                     _HeaderChip(
//                       label:
//                       "₹${NumberFormat('#,##,###').format(employee.currentSalary)}/mo",
//                       icon: Icons.currency_rupee_rounded,
//                       color: Colors.white70,
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 18),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _HeaderChip extends StatelessWidget {
//   final String label;
//   final IconData icon;
//   final Color color;
//   const _HeaderChip(
//       {required this.label, required this.icon, required this.color});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.12),
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: Colors.white.withOpacity(0.2)),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, color: color, size: 13),
//           const SizedBox(width: 5),
//           Text(label,
//               style: TextStyle(
//                   color: color,
//                   fontSize: 12,
//                   fontWeight: FontWeight.w600)),
//         ],
//       ),
//     );
//   }
// }
//
// class _Row {
//   final String label;
//   final String value;
//   final bool copyable;
//   const _Row(this.label, this.value, {this.copyable = false});
// }
//
// class _InfoCard extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final Color color;
//   final List<_Row> rows;
//
//   const _InfoCard({
//     required this.icon,
//     required this.title,
//     required this.color,
//     required this.rows,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: AppColors.border),
//         boxShadow: [
//           BoxShadow(
//               color: color.withOpacity(0.05),
//               blurRadius: 12,
//               offset: const Offset(0, 3)),
//         ],
//       ),
//       child: Column(
//         children: [
//           Container(
//             padding:
//             const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
//             decoration: BoxDecoration(
//               color: color.withOpacity(0.05),
//               borderRadius:
//               const BorderRadius.vertical(top: Radius.circular(18)),
//             ),
//             child: Row(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(7),
//                   decoration: BoxDecoration(
//                     color: color.withOpacity(0.12),
//                     borderRadius: BorderRadius.circular(9),
//                   ),
//                   child: Icon(icon, color: color, size: 16),
//                 ),
//                 const SizedBox(width: 10),
//                 Text(
//                   title,
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w700,
//                     color: color,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               children: rows.map((r) => _InfoRow(row: r)).toList(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _InfoRow extends StatelessWidget {
//   final _Row row;
//   const _InfoRow({required this.row});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           SizedBox(
//             width: 100,
//             child: Text(
//               row.label,
//               style: const TextStyle(
//                   fontSize: 12, color: AppColors.textSecondary),
//             ),
//           ),
//           Expanded(
//             child: Text(
//               row.value,
//               style: const TextStyle(
//                   fontSize: 13,
//                   fontWeight: FontWeight.w600,
//                   color: AppColors.textPrimary),
//             ),
//           ),
//           if (row.copyable)
//             GestureDetector(
//               onTap: () {
//                 Clipboard.setData(ClipboardData(text: row.value));
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(
//                     behavior: SnackBarBehavior.floating,
//                     backgroundColor: AppColors.primary,
//                     shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                     margin: const EdgeInsets.all(16),
//                     duration: const Duration(seconds: 1),
//                     content: Text("${row.label} copied",
//                         style: const TextStyle(fontSize: 12)),
//                   ),
//                 );
//               },
//               child: const Icon(Icons.copy_rounded,
//                   size: 14, color: AppColors.textSecondary),
//             ),
//         ],
//       ),
//     );
//   }
// }
//
// class _DocumentsCard extends StatelessWidget {
//   final Employee employee;
//   const _DocumentsCard({required this.employee});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: AppColors.border),
//       ),
//       child: Column(
//         children: [
//           Container(
//             padding:
//             const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
//             decoration: BoxDecoration(
//               color: const Color(0xFFDB2777).withOpacity(0.05),
//               borderRadius:
//               const BorderRadius.vertical(top: Radius.circular(18)),
//             ),
//             child: Row(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(7),
//                   decoration: BoxDecoration(
//                     color: const Color(0xFFDB2777).withOpacity(0.12),
//                     borderRadius: BorderRadius.circular(9),
//                   ),
//                   child: const Icon(Icons.folder_rounded,
//                       color: Color(0xFFDB2777), size: 16),
//                 ),
//                 const SizedBox(width: 10),
//                 const Text(
//                   "KYC Documents",
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w700,
//                     color: Color(0xFFDB2777),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: _DocTile(
//                     label: "PAN Card",
//                     icon: Icons.credit_card_rounded,
//                     color: const Color(0xFF7C3AED),
//                     imageUrl: employee.hasPan ? employee.panCard : null,
//                     hasDoc: employee.hasPan,
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: _DocTile(
//                     label: "Aadhaar",
//                     icon: Icons.fingerprint_rounded,
//                     color: const Color(0xFFDB2777),
//                     imageUrl: employee.hasAadhaar ? employee.aadhaarCard : null,
//                     hasDoc: employee.hasAadhaar,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _DocTile extends StatelessWidget {
//   final String label;
//   final IconData icon;
//   final Color color;
//   final String? imageUrl;
//   final bool hasDoc;
//
//   const _DocTile({
//     required this.label,
//     required this.icon,
//     required this.color,
//     required this.imageUrl,
//     required this.hasDoc,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: hasDoc && imageUrl != null
//           ? () => _showFullImage(context, imageUrl!, label)
//           : null,
//       child: Container(
//         height: 110,
//         decoration: BoxDecoration(
//           color: hasDoc ? color.withOpacity(0.05) : AppColors.background,
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(
//             color: hasDoc ? color.withOpacity(0.3) : AppColors.border,
//           ),
//         ),
//         child: hasDoc && imageUrl != null
//             ? ClipRRect(
//           borderRadius: BorderRadius.circular(13),
//           child: Stack(
//             fit: StackFit.expand,
//             children: [
//               Image.network(imageUrl!, fit: BoxFit.cover,
//                   errorBuilder: (_, __, ___) => _placeholder()),
//               Positioned(
//                 bottom: 0, left: 0, right: 0,
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(
//                       horizontal: 8, vertical: 6),
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       begin: Alignment.bottomCenter,
//                       end: Alignment.topCenter,
//                       colors: [
//                         Colors.black.withOpacity(0.6),
//                         Colors.transparent,
//                       ],
//                     ),
//                   ),
//                   child: Text(label,
//                       style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 11,
//                           fontWeight: FontWeight.w600)),
//                 ),
//               ),
//             ],
//           ),
//         )
//             : _placeholder(),
//       ),
//     );
//   }
//
//   Widget _placeholder() {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Icon(icon,
//             color: hasDoc ? color : AppColors.textSecondary, size: 28),
//         const SizedBox(height: 6),
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 11,
//             fontWeight: FontWeight.w600,
//             color: hasDoc ? color : AppColors.textSecondary,
//           ),
//         ),
//         if (!hasDoc) ...[
//           const SizedBox(height: 2),
//           Text("Not uploaded",
//               style: TextStyle(
//                   fontSize: 9,
//                   color: AppColors.textSecondary.withOpacity(0.6))),
//         ],
//       ],
//     );
//   }
//
//   void _showFullImage(BuildContext ctx, String url, String title) {
//     showDialog(
//       context: ctx,
//       builder: (_) => Dialog(
//         backgroundColor: Colors.transparent,
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(16),
//           child: Stack(
//             children: [
//               Image.network(url, fit: BoxFit.contain),
//               Positioned(
//                 top: 8, right: 8,
//                 child: GestureDetector(
//                   onTap: () => Navigator.pop(ctx),
//                   child: Container(
//                     padding: const EdgeInsets.all(6),
//                     decoration: const BoxDecoration(
//                         color: Colors.black54, shape: BoxShape.circle),
//                     child: const Icon(Icons.close_rounded,
//                         color: Colors.white, size: 18),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// extension on String {
//   String capitalize() =>
//       isEmpty ? this : this[0].toUpperCase() + substring(1);
// }