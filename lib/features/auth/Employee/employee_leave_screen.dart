// ─── lib/features/auth/view/employee_leave_screen.dart ───

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sem_group_new/features/auth/Employee/Leavemodel.dart';
import 'package:sem_group_new/features/auth/Employee/employee_model.dart';
import 'package:sem_group_new/features/auth/Employee/leave_provider.dart';
import 'package:sem_group_new/theme/app_colors.dart';

// ══════════════════════════════════════════════════════════════════════════════
//  MAIN SCREEN
// ══════════════════════════════════════════════════════════════════════════════

class EmployeeLeaveScreen extends ConsumerStatefulWidget {
  final Employee employee;

  const EmployeeLeaveScreen({super.key, required this.employee});

  @override
  ConsumerState<EmployeeLeaveScreen> createState() =>
      _EmployeeLeaveScreenState();
}

class _EmployeeLeaveScreenState
    extends ConsumerState<EmployeeLeaveScreen> {
  late int _selectedMonth;
  late int _selectedYear;

  @override
  void initState() {
    super.initState();
    _selectedMonth = DateTime.now().month;
    _selectedYear = DateTime.now().year;
  }

  void _changeMonth(int delta) {
    setState(() {
      _selectedMonth += delta;
      if (_selectedMonth > 12) {
        _selectedMonth = 1;
        _selectedYear++;
      } else if (_selectedMonth < 1) {
        _selectedMonth = 12;
        _selectedYear--;
      }
    });
    ref
        .read(leaveMonthProvider(widget.employee.id).notifier)
        .fetch(month: _selectedMonth, year: _selectedYear);
  }

  void _openEnterLeaveSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _EnterLeaveSheet(
        employee: widget.employee,
        selectedMonth: _selectedMonth,
        selectedYear: _selectedYear,
        onSuccess: (record) {
          ref
              .read(leaveMonthProvider(widget.employee.id).notifier)
              .applyNewRecord(record);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final leaveState =
    ref.watch(leaveMonthProvider(widget.employee.id));

    return Scaffold(
      backgroundColor: AppColors.background,
      body: RefreshIndicator(
        onRefresh: () => ref
            .read(leaveMonthProvider(widget.employee.id).notifier)
            .fetch(month: _selectedMonth, year: _selectedYear),
        child: CustomScrollView(
        slivers: [
          // ── APP BAR ──────────────────────────────────────────────
          SliverAppBar(
            expandedHeight: 160,
            pinned: true,
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_rounded,
                  color: Colors.white, size: 20),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.refresh_rounded,
                    color: Colors.white),
                onPressed: () => ref
                    .read(leaveMonthProvider(widget.employee.id).notifier)
                    .fetch(
                    month: _selectedMonth, year: _selectedYear),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: _LeaveAppBarBg(employee: widget.employee),
              titlePadding: const EdgeInsets.only(left: 20, bottom: 14),
              title: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.employee.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    "Leave Management",
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.75),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── MONTH SELECTOR ────────────────────────────────────────
          SliverToBoxAdapter(
            child: _MonthSelector(
              month: _selectedMonth,
              year: _selectedYear,
              onPrev: () => _changeMonth(-1),
              onNext: () => _changeMonth(1),
            ),
          ),

          // ── SUMMARY CARD ─────────────────────────────────────────
          SliverToBoxAdapter(
            child: _SummaryCard(
              leaveState: leaveState,
              month: _selectedMonth,
              year: _selectedYear,
            ),
          ),

          // ── CONTENT ──────────────────────────────────────────────
          if (leaveState.isLoading)
            const SliverFillRemaining(
              child: _LeaveLoader(),
            )
          else if (leaveState.isError)
            SliverFillRemaining(
              child: _LeaveError(
                message: leaveState.errorMessage ?? 'Something went wrong',
                isNetwork: leaveState.isNetworkError,
                onRetry: () => ref
                    .read(leaveMonthProvider(widget.employee.id).notifier)
                    .fetch(
                    month: _selectedMonth, year: _selectedYear),
              ),
            )
          else if (leaveState.isEmpty || leaveState.record == null)
              const SliverFillRemaining(
                child: _NoLeaveView(),
              )
            else ...[
                // Leave dates calendar
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  sliver: SliverToBoxAdapter(
                    child: _SectionHeader(title: "LEAVE DATES"),
                  ),
                ),
                SliverPadding(
                  padding:
                  const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  sliver: SliverToBoxAdapter(
                    child: _LeaveCalendarCard(
                      record: leaveState.record!,
                      month: _selectedMonth,
                      year: _selectedYear,
                    ),
                  ),
                ),

                // Leave details
                SliverPadding(
                  padding:
                  const EdgeInsets.fromLTRB(16, 12, 16, 4),
                  sliver: SliverToBoxAdapter(
                    child: _SectionHeader(title: "DETAILS"),
                  ),
                ),
                SliverPadding(
                  padding:
                  const EdgeInsets.fromLTRB(16, 8, 16, 80),
                  sliver: SliverToBoxAdapter(
                    child: _LeaveDetailsCard(record: leaveState.record!),
                  ),
                ),
              ],
        ],
        ),
      ),

      // ── FAB ──────────────────────────────────────────────────────
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

        floatingActionButton: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(
                bottom: 10,
              ),
              child: FloatingActionButton.extended(
        onPressed: _openEnterLeaveSheet,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.event_busy_rounded),
        label: const Text(
          "Enter Leave",
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
            ),
        )
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  ENTER LEAVE BOTTOM SHEET
// ══════════════════════════════════════════════════════════════════════════════

class _EnterLeaveSheet extends ConsumerStatefulWidget {
  final Employee employee;
  final int selectedMonth;
  final int selectedYear;
  final void Function(LeaveRecord) onSuccess;

  const _EnterLeaveSheet({
    required this.employee,
    required this.selectedMonth,
    required this.selectedYear,
    required this.onSuccess,
  });

  @override
  ConsumerState<_EnterLeaveSheet> createState() =>
      _EnterLeaveSheetState();
}

class _EnterLeaveSheetState extends ConsumerState<_EnterLeaveSheet> {
  final _reasonCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    // Default to today if it's within selected month/year
    final now = DateTime.now();
    if (now.month == widget.selectedMonth &&
        now.year == widget.selectedYear) {
      _selectedDate = now;
    }
  }

  @override
  void dispose() {
    _reasonCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final first = DateTime(widget.selectedYear, widget.selectedMonth, 1);
    final last = DateTime(widget.selectedYear, widget.selectedMonth + 1, 0);
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? first,
      firstDate: first,
      lastDate: last,
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(
              primary: AppColors.primary, onPrimary: Colors.white),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (_selectedDate == null) {
      _showSnack("Please select a leave date", isError: true);
      return;
    }

    final success =
    await ref.read(enterLeaveProvider.notifier).enterLeave(
      employeeId: widget.employee.id,
      month: widget.selectedMonth,
      year: widget.selectedYear,
      date: DateFormat('yyyy-MM-dd').format(_selectedDate!),
      reason: _reasonCtrl.text.trim(),
    );

    if (!mounted) return;

    if (success) {
      final record = ref.read(enterLeaveProvider).result!;
      widget.onSuccess(record);
      ref.read(enterLeaveProvider.notifier).reset();
      Navigator.pop(context);
      _showSnack(
          "Leave entered for ${DateFormat('dd MMM').format(_selectedDate!)}");
    }
  }

  void _showSnack(String msg, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isError ? AppColors.error : const Color(0xFF059669),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        content: Row(
          children: [
            Icon(
              isError
                  ? Icons.error_outline_rounded
                  : Icons.check_circle_rounded,
              color: Colors.white,
              size: 18,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(msg,
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(enterLeaveProvider);
    final bottomPad = MediaQuery.of(context).viewInsets.bottom +
        MediaQuery.of(context).padding.bottom;
    final monthName = _monthName(widget.selectedMonth);

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding:
      EdgeInsets.fromLTRB(20, 0, 20, 20 + bottomPad),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Handle ─────────────────────────────────────────────
            Center(
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),

            // ── Header ─────────────────────────────────────────────
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFDB2777).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.event_busy_rounded,
                      color: Color(0xFFDB2777), size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Enter Leave",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        "$monthName ${widget.selectedYear} · ${widget.employee.name}",
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded),
                  color: AppColors.textSecondary,
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ── Error Banner ───────────────────────────────────────
            if (state.isError) ...[
              _SheetErrorBanner(
                message: state.errorMessage ?? 'Failed to enter leave',
                isNetwork: state.isNetworkError,
                onRetry: _submit,
              ),
              const SizedBox(height: 14),
            ],

            // ── Date Picker ────────────────────────────────────────
            _SheetLabel("Leave Date"),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: _pickDate,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 14),
                decoration: BoxDecoration(
                  color: _selectedDate != null
                      ? const Color(0xFFDB2777).withOpacity(0.04)
                      : AppColors.background,
                  border: Border.all(
                    color: _selectedDate != null
                        ? const Color(0xFFDB2777)
                        : AppColors.border,
                    width: _selectedDate != null ? 1.5 : 1,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.calendar_today_rounded,
                      color: _selectedDate != null
                          ? const Color(0xFFDB2777)
                          : AppColors.textSecondary,
                      size: 18,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      _selectedDate != null
                          ? DateFormat('EEEE, dd MMM yyyy')
                          .format(_selectedDate!)
                          : 'Select date in $monthName ${widget.selectedYear}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: _selectedDate != null
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: _selectedDate != null
                            ? AppColors.textPrimary
                            : AppColors.textSecondary,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: AppColors.textSecondary.withOpacity(0.4),
                      size: 18,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ── Reason Field ───────────────────────────────────────
            _SheetLabel("Reason"),
            const SizedBox(height: 8),
            TextFormField(
              controller: _reasonCtrl,
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
              ),
              decoration: InputDecoration(
                hintText: 'e.g. Medical, Trip, Personal work...',
                hintStyle: TextStyle(
                  color: AppColors.textSecondary.withOpacity(0.5),
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
                filled: true,
                fillColor: AppColors.background,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: AppColors.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: AppColors.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                      color: AppColors.primary, width: 2),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                      color: AppColors.error, width: 1.5),
                ),
                contentPadding: const EdgeInsets.all(14),
              ),
              validator: (v) => v == null || v.trim().isEmpty
                  ? 'Reason is required'
                  : null,
            ),

            const SizedBox(height: 24),

            // ── Submit Button ──────────────────────────────────────
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: state.isLoading ? null : _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFDB2777),
                  foregroundColor: Colors.white,
                  disabledBackgroundColor:
                  const Color(0xFFDB2777).withOpacity(0.6),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: state.isLoading
                    ? const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                      strokeWidth: 2.5, color: Colors.white),
                )
                    : const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.event_busy_rounded, size: 20),
                    SizedBox(width: 8),
                    Text("Submit Leave",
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

  String _monthName(int m) {
    const n = [
      '', 'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return m >= 1 && m <= 12 ? n[m] : '';
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  MONTH SELECTOR
// ══════════════════════════════════════════════════════════════════════════════

class _MonthSelector extends StatelessWidget {
  final int month;
  final int year;
  final VoidCallback onPrev;
  final VoidCallback onNext;

  const _MonthSelector({
    required this.month,
    required this.year,
    required this.onPrev,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final monthName = DateFormat('MMMM').format(DateTime(year, month));
    final isCurrentMonth = month == DateTime.now().month &&
        year == DateTime.now().year;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          _NavBtn(icon: Icons.chevron_left_rounded, onTap: onPrev),
          Expanded(
            child: Column(
              children: [
                Text(
                  monthName,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      year.toString(),
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (isCurrentMonth) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 1),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          "Current",
                          style: TextStyle(
                            fontSize: 9,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          _NavBtn(icon: Icons.chevron_right_rounded, onTap: onNext),
        ],
      ),
    );
  }
}

class _NavBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _NavBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border),
        ),
        child: Icon(icon, color: AppColors.primary, size: 22),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  SUMMARY CARD
// ══════════════════════════════════════════════════════════════════════════════

class _SummaryCard extends StatelessWidget {
  final LeaveMonthState leaveState;
  final int month;
  final int year;

  const _SummaryCard({
    required this.leaveState,
    required this.month,
    required this.year,
  });

  @override
  Widget build(BuildContext context) {
    final record = leaveState.record;
    final daysInMonth = DateTime(year, month + 1, 0).day;
    final leaveCount = record?.leaveCount ?? 0;
    final workingDays = daysInMonth - leaveCount;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0D9488), Color(0xFF0F766E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.25),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            _SumItem(
              icon: Icons.calendar_month_rounded,
              label: "Total Days",
              value: "$daysInMonth",
            ),
            _SumDivider(),
            _SumItem(
              icon: Icons.event_busy_rounded,
              label: "Leaves",
              value: leaveState.isLoading ? "—" : "$leaveCount",
              highlight: leaveCount > 0,
            ),
            _SumDivider(),
            _SumItem(
              icon: Icons.work_rounded,
              label: "Working",
              value: leaveState.isLoading ? "—" : "$workingDays",
            ),
            _SumDivider(),
            _SumItem(
              icon: Icons.payment_rounded,
              label: "Type",
              value: record == null
                  ? "—"
                  : record.isPaid
                  ? "Paid"
                  : "Unpaid",
            ),
          ],
        ),
      ),
    );
  }
}

class _SumItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool highlight;

  const _SumItem({
    required this.icon,
    required this.label,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: Colors.white70, size: 16),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              color: highlight
                  ? const Color(0xFFFCA5A5)
                  : Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
                color: Colors.white70, fontSize: 9),
          ),
        ],
      ),
    );
  }
}

class _SumDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    width: 1,
    height: 40,
    color: Colors.white.withOpacity(0.2),
    margin: const EdgeInsets.symmetric(horizontal: 4),
  );
}

// ══════════════════════════════════════════════════════════════════════════════
//  LEAVE CALENDAR CARD  (mini calendar showing which days are leaves)
// ══════════════════════════════════════════════════════════════════════════════

class _LeaveCalendarCard extends StatelessWidget {
  final LeaveRecord record;
  final int month;
  final int year;

  const _LeaveCalendarCard({
    required this.record,
    required this.month,
    required this.year,
  });

  @override
  Widget build(BuildContext context) {
    final leaveDayNums =
    record.leaveDates.map((d) => d.day).toSet();
    final daysInMonth = DateTime(year, month + 1, 0).day;
    final firstWeekday =
        DateTime(year, month, 1).weekday % 7; // 0=Sun

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFDB2777).withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 13),
            decoration: BoxDecoration(
              color: const Color(0xFFDB2777).withOpacity(0.05),
              borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(18)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color:
                    const Color(0xFFDB2777).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: const Icon(Icons.calendar_month_rounded,
                      color: Color(0xFFDB2777), size: 16),
                ),
                const SizedBox(width: 10),
                const Text(
                  "Leave Calendar",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFDB2777),
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFFDB2777).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    "${leaveDayNums.length} day${leaveDayNums.length == 1 ? '' : 's'}",
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFDB2777),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                // Day labels
                Row(
                  children: ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat']
                      .map((d) => Expanded(
                    child: Text(
                      d,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: d == 'Sun' || d == 'Sat'
                            ? const Color(0xFFDB2777)
                            .withOpacity(0.6)
                            : AppColors.textSecondary,
                      ),
                    ),
                  ))
                      .toList(),
                ),
                const SizedBox(height: 8),

                // Grid
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    childAspectRatio: 1,
                    mainAxisSpacing: 4,
                    crossAxisSpacing: 4,
                  ),
                  itemCount: firstWeekday + daysInMonth,
                  itemBuilder: (_, i) {
                    if (i < firstWeekday) return const SizedBox();
                    final day = i - firstWeekday + 1;
                    final isLeave = leaveDayNums.contains(day);
                    final isToday = DateTime.now().day == day &&
                        DateTime.now().month == month &&
                        DateTime.now().year == year;
                    final isWeekend =
                        DateTime(year, month, day).weekday == 6 ||
                            DateTime(year, month, day).weekday == 7;

                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      decoration: BoxDecoration(
                        color: isLeave
                            ? const Color(0xFFDB2777)
                            : isToday
                            ? AppColors.primary.withOpacity(0.15)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                        border: isToday && !isLeave
                            ? Border.all(
                            color: AppColors.primary, width: 1.5)
                            : null,
                      ),
                      child: Center(
                        child: Text(
                          "$day",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: isLeave || isToday
                                ? FontWeight.w800
                                : FontWeight.w500,
                            color: isLeave
                                ? Colors.white
                                : isToday
                                ? AppColors.primary
                                : isWeekend
                                ? const Color(0xFFDB2777)
                                .withOpacity(0.5)
                                : AppColors.textSecondary,
                          ),
                        ),
                      ),
                    );
                  },
                ),

                // Legend
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _LegendDot(color: const Color(0xFFDB2777),
                        label: "Leave day"),
                    const SizedBox(width: 16),
                    _LegendDot(
                        color: AppColors.primary, label: "Today",
                        outlined: true),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  final bool outlined;

  const _LegendDot(
      {required this.color, required this.label, this.outlined = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: outlined ? Colors.transparent : color,
            borderRadius: BorderRadius.circular(3),
            border: outlined ? Border.all(color: color, width: 1.5) : null,
          ),
        ),
        const SizedBox(width: 5),
        Text(label,
            style: const TextStyle(
                fontSize: 10, color: AppColors.textSecondary)),
      ],
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  LEAVE DETAILS CARD
// ══════════════════════════════════════════════════════════════════════════════

class _LeaveDetailsCard extends StatelessWidget {
  final LeaveRecord record;
  const _LeaveDetailsCard({required this.record});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 13),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.04),
              borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(18)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: const Icon(Icons.info_outline_rounded,
                      color: AppColors.primary, size: 16),
                ),
                const SizedBox(width: 10),
                const Text(
                  "Leave Information",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _DetailRow(
                  label: "Reason",
                  value: record.reason.isEmpty ? "—" : record.reason,
                  icon: Icons.notes_rounded,
                  color: AppColors.primary,
                ),
                _DetailRow(
                  label: "Leave Type",
                  value: record.leaveType.toUpperCase(),
                  icon: Icons.label_rounded,
                  color: record.isPaid
                      ? const Color(0xFF059669)
                      : const Color(0xFFDB2777),
                  valueColor: record.isPaid
                      ? const Color(0xFF059669)
                      : const Color(0xFFDB2777),
                ),
                _DetailRow(
                  label: "Total Leaves",
                  value: "${record.leaveCount} day${record.leaveCount == 1 ? '' : 's'}",
                  icon: Icons.event_busy_rounded,
                  color: const Color(0xFFD97706),
                ),
                _DetailRow(
                  label: "Last Updated",
                  value: DateFormat('dd MMM yyyy, hh:mm a')
                      .format(record.updatedAt.toLocal()),
                  icon: Icons.update_rounded,
                  color: AppColors.textSecondary,
                ),

                // Leave dates list
                if (record.leaveDates.isNotEmpty) ...[
                  const Divider(height: 20, color: AppColors.border),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "LEAVE DATES",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textSecondary,
                        letterSpacing: 1.1,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: record.leaveDates.map((d) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDB2777).withOpacity(0.08),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                              color: const Color(0xFFDB2777)
                                  .withOpacity(0.25)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.event_busy_rounded,
                                size: 12,
                                color: Color(0xFFDB2777)),
                            const SizedBox(width: 5),
                            Text(
                              DateFormat('dd MMM').format(d.toLocal()),
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFFDB2777),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final Color? valueColor;

  const _DetailRow({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 13),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 90,
            child: Text(label,
                style: const TextStyle(
                    fontSize: 12, color: AppColors.textSecondary)),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: valueColor ?? AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  APP BAR BACKGROUND
// ══════════════════════════════════════════════════════════════════════════════

class _LeaveAppBarBg extends StatelessWidget {
  final Employee employee;
  const _LeaveAppBarBg({required this.employee});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF0D9488), Color(0xFF0F766E)],
            ),
          ),
        ),
        Positioned(
          right: -30, top: -20,
          child: Container(
            width: 160, height: 160,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.06)),
          ),
        ),
        Positioned(
          right: 20, bottom: 36,
          child: Container(
            width: 60, height: 60,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.12),
              borderRadius: BorderRadius.circular(18),
              image: employee.hasPhoto
                  ? DecorationImage(
                  image: NetworkImage(employee.photo),
                  fit: BoxFit.cover)
                  : null,
            ),
            child: employee.hasPhoto
                ? null
                : Center(
              child: Text(
                employee.initials,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ),
        Positioned(
          right: 16, bottom: 10,
          child: Icon(Icons.event_busy_rounded,
              size: 64, color: Colors.white.withOpacity(0.07)),
        ),
      ],
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  SMALL HELPERS
// ══════════════════════════════════════════════════════════════════════════════

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 3, height: 14,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 8),
        Text(title,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
              letterSpacing: 1.2,
            )),
      ],
    );
  }
}

class _SheetLabel extends StatelessWidget {
  final String text;
  const _SheetLabel(this.text);

  @override
  Widget build(BuildContext context) => Text(text,
      style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.textSecondary));
}

class _SheetErrorBanner extends StatelessWidget {
  final String message;
  final bool isNetwork;
  final VoidCallback onRetry;

  const _SheetErrorBanner({
    required this.message,
    required this.isNetwork,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.error.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.error.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(
            isNetwork
                ? Icons.wifi_off_rounded
                : Icons.error_outline_rounded,
            color: AppColors.error,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(message,
                style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.error,
                    fontWeight: FontWeight.w500)),
          ),
          TextButton(
            onPressed: onRetry,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.error,
              padding: const EdgeInsets.symmetric(horizontal: 6),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text("Retry",
                style: TextStyle(
                    fontSize: 11, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

class _LeaveLoader extends StatelessWidget {
  const _LeaveLoader();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 36, height: 36,
            child: CircularProgressIndicator(
                color: AppColors.primary, strokeWidth: 3),
          ),
          SizedBox(height: 14),
          Text("Loading leave data...",
              style: TextStyle(
                  color: AppColors.textSecondary, fontSize: 13)),
        ],
      ),
    );
  }
}

class _LeaveError extends StatelessWidget {
  final String message;
  final bool isNetwork;
  final VoidCallback onRetry;
  const _LeaveError(
      {required this.message,
        required this.isNetwork,
        required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                  color: AppColors.error.withOpacity(0.08),
                  shape: BoxShape.circle),
              child: Icon(
                isNetwork
                    ? Icons.wifi_off_rounded
                    : Icons.error_outline_rounded,
                size: 40,
                color: AppColors.error,
              ),
            ),
            const SizedBox(height: 16),
            const Text("Failed to load",
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary)),
            const SizedBox(height: 6),
            Text(message,
                style: const TextStyle(
                    fontSize: 12, color: AppColors.textSecondary),
                textAlign: TextAlign.center),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: onRetry,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text("Try Again",
                  style: TextStyle(fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      ),
    );
  }
}

class _NoLeaveView extends StatelessWidget {
  const _NoLeaveView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.success.withOpacity(0.08),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.event_available_rounded,
                size: 52, color: AppColors.success),
          ),
          const SizedBox(height: 20),
          const Text("No Leaves This Month",
              style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary)),
          const SizedBox(height: 6),
          const Text(
            "No leave records found.\nTap 'Enter Leave' to add one.",
            style: TextStyle(
                fontSize: 13, color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}