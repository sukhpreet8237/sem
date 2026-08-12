// ─── lib/features/auth/view/employee_sales_screen.dart ───

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sem_group_new/features/auth/Employee/employee_model.dart';
import 'package:sem_group_new/features/auth/salestarget/sales_model.dart';
import 'package:sem_group_new/features/auth/salestarget/sales_provider.dart';
import 'package:sem_group_new/theme/app_colors.dart';

// ══════════════════════════════════════════════════════════════════════════════
//  MAIN SCREEN
// ══════════════════════════════════════════════════════════════════════════════

class EmployeeSalesScreen extends ConsumerStatefulWidget {
  final Employee employee;
  const EmployeeSalesScreen({super.key, required this.employee});

  @override
  ConsumerState<EmployeeSalesScreen> createState() =>
      _EmployeeSalesScreenState();
}

class _EmployeeSalesScreenState
    extends ConsumerState<EmployeeSalesScreen> {
  late int _selectedYear;

  @override
  void initState() {
    super.initState();
    _selectedYear = DateTime.now().year;
  }

  ReportKey get _key =>
      (employeeId: widget.employee.id, year: _selectedYear);

  void _changeYear(int delta) {
    setState(() => _selectedYear += delta);
    ref.read(yearlyReportProvider(_key).notifier).fetch();
  }

  void _openSetTarget({MonthlyBreakdown? existing}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _SetTargetSheet(
        employee: widget.employee,
        year: _selectedYear,
        existing: existing,
        onSuccess: (report) {
          final notifier = ref.read(yearlyReportProvider(_key).notifier);
          existing == null
              ? notifier.addMonth(report)
              : notifier.patchReport(report);
        },
      ),
    );
  }

  void _openAddAchieved(MonthlyBreakdown month) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _AddAchievedSheet(
        employee: widget.employee,
        month: month,
        onSuccess: (report) =>
            ref.read(yearlyReportProvider(_key).notifier).patchReport(report),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final reportState = ref.watch(yearlyReportProvider(_key));

    return Scaffold(
      backgroundColor: AppColors.background,
      body: RefreshIndicator(
        onRefresh: () => ref.read(yearlyReportProvider(_key).notifier).fetch(),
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
                icon: const Icon(Icons.refresh_rounded, color: Colors.white),
                onPressed: () =>
                    ref.read(yearlyReportProvider(_key).notifier).fetch(),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 20, bottom: 14),
              title: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.employee.name,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w800)),
                  Text("Sales Targets",
                      style: TextStyle(
                          color: Colors.white.withOpacity(0.75),
                          fontSize: 11)),
                ],
              ),
              background: _SalesAppBarBg(employee: widget.employee),
            ),
          ),

          // ── YEAR SELECTOR ─────────────────────────────────────────
          SliverToBoxAdapter(
            child: _YearSelector(
              year: _selectedYear,
              onPrev: () => _changeYear(-1),
              onNext: () => _changeYear(1),
            ),
          ),

          // ── CONTENT ──────────────────────────────────────────────
          reportState.when(
            loading: () => const SliverFillRemaining(
              child: _SalesLoader(),
            ),
            error: (e, _) => SliverFillRemaining(
              child: _SalesError(
                message: e.toString(),
                onRetry: () =>
                    ref.read(yearlyReportProvider(_key).notifier).fetch(),
              ),
            ),
            data: (report) => SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
                child: Column(
                  children: [
                    // Yearly summary card
                    _YearlySummaryCard(summary: report.yearlySummary),
                    const SizedBox(height: 16),

                    // Best / Worst row
                    if (report.yearlySummary.bestMonth != null ||
                        report.yearlySummary.worstMonth != null) ...[
                      _BestWorstRow(summary: report.yearlySummary),
                      const SizedBox(height: 16),
                    ],

                    // Section header
                    _SectionHeader(
                      title: "MONTHLY BREAKDOWN",
                      trailing: TextButton.icon(
                        onPressed: () => _openSetTarget(),
                        icon: const Icon(Icons.add_rounded, size: 16),
                        label: const Text("Set Target"),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.primary,
                          textStyle: const TextStyle(
                              fontSize: 13, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Monthly cards
                    if (report.monthlyBreakdown.isEmpty)
                      _EmptyMonths(
                          onSetTarget: () => _openSetTarget())
                    else
                      ...report.monthlyBreakdown.map(
                            (m) => _MonthCard(
                          breakdown: m,
                          index: report.monthlyBreakdown.indexOf(m),
                          onEdit: () => _openSetTarget(existing: m),
                          onAddAchieved: () => _openAddAchieved(m),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
        ),
      ),

        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

        floatingActionButton: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(
                bottom: 10,
              ),
              child: FloatingActionButton.extended(
        onPressed: () => _openSetTarget(),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.track_changes_rounded),
        label: const Text("Set Target",
            style: TextStyle(fontWeight: FontWeight.w700)),
      ),
            ),
        )
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  SET TARGET BOTTOM SHEET
// ══════════════════════════════════════════════════════════════════════════════

class _SetTargetSheet extends ConsumerStatefulWidget {
  final Employee employee;
  final int year;
  final MonthlyBreakdown? existing;
  final void Function(SalesReport) onSuccess;

  const _SetTargetSheet({
    required this.employee,
    required this.year,
    required this.existing,
    required this.onSuccess,
  });

  @override
  ConsumerState<_SetTargetSheet> createState() => _SetTargetSheetState();
}

class _SetTargetSheetState extends ConsumerState<_SetTargetSheet> {
  final _formKey = GlobalKey<FormState>();
  final _targetCtrl = TextEditingController();
  final _remarksCtrl = TextEditingController();
  late int _selectedMonth;

  @override
  void initState() {
    super.initState();
    _selectedMonth =
        widget.existing?.month ?? DateTime.now().month;
    if (widget.existing != null) {
      _targetCtrl.text = widget.existing!.target.toString();
      _remarksCtrl.text = widget.existing!.remarks;
    }
  }

  @override
  void dispose() {
    _targetCtrl.dispose();
    _remarksCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final success = await ref.read(upsertTargetProvider.notifier).upsert(
      employeeId: widget.employee.id,
      month: _selectedMonth,
      year: widget.year,
      target: int.tryParse(_targetCtrl.text.trim()) ?? 0,
      remarks: _remarksCtrl.text.trim(),
    );

    if (!mounted) return;
    if (success) {
      final report = ref.read(upsertTargetProvider).result!;
      widget.onSuccess(report);

      ref.invalidate(
        yearlyReportProvider(
          (
          employeeId:
          widget.employee.id,
          year: widget.year,
          ),
        ),
      );
      ref.read(upsertTargetProvider.notifier).reset();
      Navigator.pop(context);
      _showSnack("Target set for ${_monthName(_selectedMonth)} ${widget.year}");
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
        const Icon(Icons.check_circle_rounded, color: Colors.white, size: 18),
        const SizedBox(width: 10),
        Expanded(
            child: Text(msg,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.w600))),
      ]),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(upsertTargetProvider);
    final pad = MediaQuery.of(context).viewInsets.bottom +
        MediaQuery.of(context).padding.bottom;
    final isEdit = widget.existing != null;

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
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12)),
                child: Icon(
                  isEdit
                      ? Icons.edit_rounded
                      : Icons.track_changes_rounded,
                  color: AppColors.primary,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(isEdit ? "Update Target" : "Set Sales Target",
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textPrimary)),
                    Text(
                        "${widget.employee.name} · ${widget.year}",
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

            const SizedBox(height: 20),

            // Error banner
            if (state.isError) ...[
              _ErrorBanner(
                message: state.errorMessage ?? 'Failed',
                isNetwork: state.isNetworkError,
                onRetry: _submit,
              ),
              const SizedBox(height: 14),
            ],

            // Month selector (disabled in edit mode)
            _SheetLabel("Month"),
            const SizedBox(height: 8),
            _MonthChips(
              selected: _selectedMonth,
              enabled: !isEdit,
              onChanged: (m) => setState(() => _selectedMonth = m),
            ),

            const SizedBox(height: 16),

            // Target amount
            _SheetLabel("Sales Target (₹)"),
            const SizedBox(height: 8),
            TextFormField(
              controller: _targetCtrl,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary),
              decoration: _fieldDecor(
                  hint: "e.g. 300000",
                  icon: Icons.currency_rupee_rounded),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return "Target required";
                if ((int.tryParse(v) ?? 0) <= 0) {
                  return "Enter a valid amount";
                }
                return null;
              },
            ),

            const SizedBox(height: 16),

            // Remarks
            _SheetLabel("Remarks (Optional)"),
            const SizedBox(height: 8),
            TextFormField(
              controller: _remarksCtrl,
              maxLines: 2,
              textCapitalization: TextCapitalization.sentences,
              style: const TextStyle(
                  fontSize: 14, color: AppColors.textPrimary),
              decoration: _fieldDecor(
                  hint: "e.g. Q2 target for premium clients",
                  icon: Icons.notes_rounded,
                  multiline: true),
            ),

            const SizedBox(height: 24),

            // Submit
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: state.isLoading ? null : _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor:
                  AppColors.primary.withOpacity(0.6),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: state.isLoading
                    ? const SizedBox(
                    width: 22, height: 22,
                    child: CircularProgressIndicator(
                        strokeWidth: 2.5, color: Colors.white))
                    : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(isEdit
                        ? Icons.save_rounded
                        : Icons.check_circle_rounded, size: 20),
                    const SizedBox(width: 8),
                    Text(isEdit ? "Update Target" : "Set Target",
                        style: const TextStyle(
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
//  ADD ACHIEVED BOTTOM SHEET
// ══════════════════════════════════════════════════════════════════════════════

class _AddAchievedSheet extends ConsumerStatefulWidget {
  final Employee employee;
  final MonthlyBreakdown month;
  final void Function(SalesReport) onSuccess;

  const _AddAchievedSheet({
    required this.employee,
    required this.month,
    required this.onSuccess,
  });

  @override
  ConsumerState<_AddAchievedSheet> createState() =>
      _AddAchievedSheetState();
}

class _AddAchievedSheetState extends ConsumerState<_AddAchievedSheet> {
  final _formKey = GlobalKey<FormState>();
  final _amountCtrl = TextEditingController();
  AchievedSummary? _summary;

  @override
  void dispose() {
    _amountCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final success = await ref.read(addAchievedProvider.notifier).addAchieved(
      employeeId: widget.employee.id,
      month: widget.month.month,
      year: widget.month.year,
      achieved: int.tryParse(_amountCtrl.text.trim()) ?? 0,
    );

    if (!mounted) return;
    if (success) {
      final state = ref.read(addAchievedProvider);
      setState(() => _summary = state.summary);
      widget.onSuccess(state.report!);

      ref.invalidate(
        yearlyReportProvider(
          (
          employeeId:
          widget.employee.id,
          year:
          widget.month.year,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(addAchievedProvider);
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
                    color: const Color(0xFF059669).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.add_chart_rounded,
                    color: Color(0xFF059669), size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Add Achieved",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textPrimary)),
                    Text(
                        "${widget.month.monthName} ${widget.month.year} · ${widget.employee.name}",
                        style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary)),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {
                  ref.read(addAchievedProvider.notifier).reset();
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.close_rounded),
                color: AppColors.textSecondary,
              ),
            ]),

            const SizedBox(height: 16),

            // Current progress bar
            _MiniProgressBar(
              label:
              "Current: ₹${_fmt(widget.month.achieved)} / ₹${_fmt(widget.month.target)}",
              percent: widget.month.completionDouble / 100,
            ),

            const SizedBox(height: 16),

            // Error
            if (state.isError) ...[
              _ErrorBanner(
                message: state.errorMessage ?? 'Failed',
                isNetwork: state.isNetworkError,
                onRetry: _submit,
              ),
              const SizedBox(height: 14),
            ],

            // Success summary
            if (_summary != null) ...[
              _AchievedSummaryCard(summary: _summary!),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    ref.read(addAchievedProvider.notifier).reset();
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF059669),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                    elevation: 0,
                  ),
                  child: const Text("Done",
                      style: TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w700)),
                ),
              ),
            ] else ...[
              _SheetLabel("Amount Achieved (₹)"),
              const SizedBox(height: 8),
              TextFormField(
                controller: _amountCtrl,
                keyboardType: TextInputType.number,
                autofocus: true,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary),
                decoration: _fieldDecor(
                    hint: "e.g. 50000",
                    icon: Icons.currency_rupee_rounded),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return "Amount required";
                  }
                  if ((int.tryParse(v) ?? 0) <= 0) {
                    return "Enter a valid amount";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: state.isLoading ? null : _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF059669),
                    foregroundColor: Colors.white,
                    disabledBackgroundColor:
                    const Color(0xFF059669).withOpacity(0.6),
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
                      Icon(Icons.add_chart_rounded, size: 20),
                      SizedBox(width: 8),
                      Text("Add Achievement",
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  UI COMPONENTS
// ══════════════════════════════════════════════════════════════════════════════

class _YearSelector extends StatelessWidget {
  final int year;
  final VoidCallback onPrev, onNext;
  const _YearSelector(
      {required this.year, required this.onPrev, required this.onNext});

  @override
  Widget build(BuildContext context) {
    final isCurrent = year == DateTime.now().year;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
              color: AppColors.primary.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 3)),
        ],
      ),
      child: Row(
        children: [
          _NavBtn(icon: Icons.chevron_left_rounded, onTap: onPrev),
          Expanded(
            child: Column(
              children: [
                Text("$year",
                    style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary)),
                if (isCurrent)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6)),
                    child: const Text("Current Year",
                        style: TextStyle(
                            fontSize: 9,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700)),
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
        width: 40, height: 40,
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.border)),
        child: Icon(icon, color: AppColors.primary, size: 22),
      ),
    );
  }
}

class _YearlySummaryCard extends StatelessWidget {
  final YearlySummary summary;
  const _YearlySummaryCard({required this.summary});

  @override
  Widget build(BuildContext context) {
    final pct = summary.completionDouble.clamp(0, 100) / 100;

    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0D9488), Color(0xFF0F766E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: AppColors.primary.withOpacity(0.28),
              blurRadius: 16, offset: const Offset(0, 6)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Grade + percent
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Yearly Performance",
                          style: TextStyle(
                              color: Colors.white70, fontSize: 11)),
                      const SizedBox(height: 4),
                      Text(
                        summary.overallCompletionPercent,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 2),
                      Text(summary.overallGrade,
                          style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                              fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _WhiteChip(
                        label:
                        "${summary.monthsTargetAchieved} Achieved"),
                    const SizedBox(height: 6),
                    _WhiteChip(
                        label:
                        "${summary.monthsTargetMissed} Missed",
                        isRed: true),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Progress bar
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: pct,
                minHeight: 8,
                backgroundColor: Colors.white.withOpacity(0.2),
                valueColor: AlwaysStoppedAnimation(
                    pct >= 1 ? const Color(0xFF6EE7B7) : Colors.white),
              ),
            ),

            const SizedBox(height: 16),

            // Stats row
            Row(children: [
              _SumStat(label: "Target",
                  value: "₹${_fmt(summary.totalTarget)}"),
              _SumDivider(),
              _SumStat(label: "Achieved",
                  value: "₹${_fmt(summary.totalAchieved)}"),
              _SumDivider(),
              _SumStat(label: "Remaining",
                  value: "₹${_fmt(summary.totalRemaining)}"),
              _SumDivider(),
              _SumStat(label: "Months",
                  value: "${summary.totalMonthsReported}"),
            ]),
          ],
        ),
      ),
    );
  }
}

class _WhiteChip extends StatelessWidget {
  final String label;
  final bool isRed;
  const _WhiteChip({required this.label, this.isRed = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isRed
            ? const Color(0xFFFCA5A5).withOpacity(0.25)
            : Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(label,
          style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: isRed
                  ? const Color(0xFFFCA5A5)
                  : Colors.white)),
    );
  }
}

class _SumStat extends StatelessWidget {
  final String label, value;
  const _SumStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(children: [
        Text(value,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w800)),
        Text(label,
            style:
            const TextStyle(color: Colors.white70, fontSize: 9)),
      ]),
    );
  }
}

class _SumDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    width: 1, height: 28,
    color: Colors.white.withOpacity(0.2),
    margin: const EdgeInsets.symmetric(horizontal: 4),
  );
}

class _BestWorstRow extends StatelessWidget {
  final YearlySummary summary;
  const _BestWorstRow({required this.summary});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      if (summary.bestMonth != null)
        Expanded(
          child: _HighlightCard(
            icon: Icons.emoji_events_rounded,
            label: "Best Month",
            month: summary.bestMonth!.month,
            pct: summary.bestMonth!.completionPercent,
            color: const Color(0xFF059669),
          ),
        ),
      if (summary.bestMonth != null && summary.worstMonth != null)
        const SizedBox(width: 10),
      if (summary.worstMonth != null)
        Expanded(
          child: _HighlightCard(
            icon: Icons.trending_down_rounded,
            label: "Worst Month",
            month: summary.worstMonth!.month,
            pct: summary.worstMonth!.completionPercent,
            color: const Color(0xFFDB2777),
          ),
        ),
    ]);
  }
}

class _HighlightCard extends StatelessWidget {
  final IconData icon;
  final String label, month, pct;
  final Color color;

  const _HighlightCard({
    required this.icon, required this.label,
    required this.month, required this.pct, required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.06),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.25)),
      ),
      child: Row(children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: color, size: 18),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label,
                style: TextStyle(
                    fontSize: 10,
                    color: color.withOpacity(0.8),
                    fontWeight: FontWeight.w600)),
            Text(month,
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: color)),
            Text(pct,
                style: TextStyle(fontSize: 11, color: color.withOpacity(0.7))),
          ]),
        ),
      ]),
    );
  }
}

class _MonthCard extends StatelessWidget {
  final MonthlyBreakdown breakdown;
  final int index;
  final VoidCallback onEdit;
  final VoidCallback onAddAchieved;

  const _MonthCard({
    required this.breakdown, required this.index,
    required this.onEdit, required this.onAddAchieved,
  });

  static const _accents = [
    Color(0xFF0D9488), Color(0xFF0891B2), Color(0xFF7C3AED),
    Color(0xFFDB2777), Color(0xFFD97706), Color(0xFF059669),
  ];

  Color get _accent => _accents[index % _accents.length];

  @override
  Widget build(BuildContext context) {
    final pct =
    (breakdown.completionDouble / 100).clamp(0.0, 1.0).toDouble();
    final isOver = breakdown.achieved > breakdown.target;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
              color: _accent.withOpacity(0.07),
              blurRadius: 12, offset: const Offset(0, 3)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                  color: _accent.withOpacity(0.05)),
              child: Row(children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                      color: _accent.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(10)),
                  child: Text(breakdown.monthName,
                      style: TextStyle(
                          color: _accent,
                          fontSize: 12,
                          fontWeight: FontWeight.w800)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(breakdown.performanceStatus,
                      style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondary)),
                ),
                // Action menu
                PopupMenuButton<String>(
                  icon: Icon(Icons.more_vert,
                      color: AppColors.textSecondary, size: 20),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  onSelected: (v) {
                    if (v == 'edit') onEdit();
                    if (v == 'achieved') onAddAchieved();
                  },
                  itemBuilder: (_) => [
                    _menuItem('edit', Icons.edit_rounded,
                        'Edit Target', AppColors.primary),
                    _menuItem('achieved', Icons.add_chart_rounded,
                        'Add Achieved', const Color(0xFF059669)),
                  ],
                ),
              ]),
            ),

            // Body
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  // Amounts row
                  Row(children: [
                    _AmtCell(
                        label: "Target",
                        value: "₹${_fmt(breakdown.target)}",
                        color: _accent),
                    _AmtCell(
                        label: "Achieved",
                        value: "₹${_fmt(breakdown.achieved)}",
                        color: breakdown.isAchieved
                            ? const Color(0xFF059669)
                            : const Color(0xFFDB2777)),
                    _AmtCell(
                        label: isOver ? "Over" : "Remaining",
                        value: isOver
                            ? "+₹${_fmt(breakdown.overAchieved)}"
                            : "₹${_fmt(breakdown.remaining)}",
                        color: isOver
                            ? const Color(0xFF059669)
                            : const Color(0xFFD97706)),
                  ]),

                  const SizedBox(height: 12),

                  // Progress bar
                  Row(children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: LinearProgressIndicator(
                          value: pct,
                          minHeight: 7,
                          backgroundColor: AppColors.border,
                          valueColor: AlwaysStoppedAnimation(
                            isOver
                                ? const Color(0xFF059669)
                                : pct >= 0.75
                                ? AppColors.primary
                                : pct >= 0.4
                                ? const Color(0xFFD97706)
                                : const Color(0xFFDB2777),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(breakdown.completionPercent,
                        style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: _accent)),
                  ]),

                  // Remarks
                  if (breakdown.remarks.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.notes_rounded,
                            size: 12, color: AppColors.textSecondary),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(breakdown.remarks,
                              style: const TextStyle(
                                  fontSize: 11,
                                  color: AppColors.textSecondary)),
                        ),
                      ],
                    ),
                  ],

                  const SizedBox(height: 10),

                  // Add achieved button
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: onAddAchieved,
                      icon: const Icon(Icons.add_chart_rounded, size: 16),
                      label: const Text("Add Achieved"),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF059669),
                        side: const BorderSide(
                            color: Color(0xFF059669), width: 1.5),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        textStyle: const TextStyle(
                            fontSize: 12, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  PopupMenuItem<String> _menuItem(
      String value, IconData icon, String label, Color color) {
    return PopupMenuItem(
      value: value,
      child: Row(children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 8),
        Text(label, style: TextStyle(color: color)),
      ]),
    );
  }
}

class _AmtCell extends StatelessWidget {
  final String label, value;
  final Color color;
  const _AmtCell(
      {required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(children: [
        Text(value,
            style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: color)),
        Text(label,
            style: const TextStyle(
                fontSize: 9, color: AppColors.textSecondary)),
      ]),
    );
  }
}

class _AchievedSummaryCard extends StatelessWidget {
  final AchievedSummary summary;
  const _AchievedSummaryCard({required this.summary});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF059669).withOpacity(0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: const Color(0xFF059669).withOpacity(0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Icon(Icons.check_circle_rounded,
                color: Color(0xFF059669), size: 18),
            const SizedBox(width: 8),
            const Text("Achievement Added!",
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF059669))),
          ]),
          const SizedBox(height: 12),
          _SumRow("Added", "₹${_fmt(summary.addedAmount)}"),
          _SumRow("New Total",
              "₹${_fmt(summary.newAchieved)} / ₹${_fmt(summary.target)}"),
          _SumRow("Remaining", "₹${_fmt(summary.remainingTarget)}"),
          _SumRow("Completion", summary.completionPercent),
        ],
      ),
    );
  }
}

class _SumRow extends StatelessWidget {
  final String label, value;
  const _SumRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(children: [
        SizedBox(
          width: 90,
          child: Text(label,
              style: const TextStyle(
                  fontSize: 12, color: AppColors.textSecondary)),
        ),
        Text(value,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary)),
      ]),
    );
  }
}

class _MiniProgressBar extends StatelessWidget {
  final String label;
  final double percent;
  const _MiniProgressBar({required this.label, required this.percent});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 12, color: AppColors.textSecondary)),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: percent.clamp(0, 1),
              minHeight: 6,
              backgroundColor: AppColors.border,
              valueColor: AlwaysStoppedAnimation(
                percent >= 1
                    ? const Color(0xFF059669)
                    : percent >= 0.75
                    ? AppColors.primary
                    : percent >= 0.4
                    ? const Color(0xFFD97706)
                    : const Color(0xFFDB2777),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthChips extends StatelessWidget {
  final int selected;
  final bool enabled;
  final void Function(int) onChanged;
  const _MonthChips(
      {required this.selected,
        required this.enabled,
        required this.onChanged});

  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8, runSpacing: 8,
      children: List.generate(12, (i) {
        final m = i + 1;
        final isSel = m == selected;
        return GestureDetector(
          onTap: enabled ? () => onChanged(m) : null,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: isSel ? AppColors.primary : AppColors.background,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                  color: isSel ? AppColors.primary : AppColors.border,
                  width: isSel ? 1.5 : 1),
            ),
            child: Text(_months[i],
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isSel
                        ? Colors.white
                        : enabled
                        ? AppColors.textSecondary
                        : AppColors.textSecondary.withOpacity(0.4))),
          ),
        );
      }),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final Widget? trailing;
  const _SectionHeader({required this.title, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Container(
          width: 3, height: 14,
          decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(4))),
      const SizedBox(width: 8),
      Text(title,
          style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
              letterSpacing: 1.2)),
      if (trailing != null) ...[const Spacer(), trailing!],
    ]);
  }
}


class _SheetLabel extends StatelessWidget {
  final String text;

  const _SheetLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  final String message;
  final bool isNetwork;
  final VoidCallback onRetry;
  const _ErrorBanner(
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
              style: TextStyle(
                  fontSize: 11, fontWeight: FontWeight.w700)),
        ),
      ]),
    );
  }
}

class _EmptyMonths extends StatelessWidget {
  final VoidCallback onSetTarget;
  const _EmptyMonths({required this.onSetTarget});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.07),
              shape: BoxShape.circle),
          child: const Icon(Icons.track_changes_rounded,
              size: 52, color: AppColors.primary),
        ),
        const SizedBox(height: 16),
        const Text("No Targets Set",
            style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary)),
        const SizedBox(height: 6),
        const Text("Set monthly sales targets\nto track performance",
            style: TextStyle(
                fontSize: 13, color: AppColors.textSecondary),
            textAlign: TextAlign.center),
        const SizedBox(height: 20),
        ElevatedButton.icon(
          onPressed: onSetTarget,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
          ),
          icon: const Icon(Icons.add_rounded, size: 18),
          label: const Text("Set First Target",
              style: TextStyle(fontWeight: FontWeight.w700)),
        ),
      ]),
    );
  }
}

class _SalesLoader extends StatelessWidget {
  const _SalesLoader();
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        SizedBox(
            width: 36, height: 36,
            child: CircularProgressIndicator(
                color: AppColors.primary, strokeWidth: 3)),
        SizedBox(height: 14),
        Text("Loading report...",
            style: TextStyle(
                color: AppColors.textSecondary, fontSize: 13)),
      ]),
    );
  }
}

class _SalesError extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _SalesError({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
                color: AppColors.error.withOpacity(0.08),
                shape: BoxShape.circle),
            child: const Icon(Icons.wifi_off_rounded,
                size: 40, color: AppColors.error),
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
                style: TextStyle(fontWeight: FontWeight.w700)),
          ),
        ]),
      ),
    );
  }
}

class _SalesAppBarBg extends StatelessWidget {
  final Employee employee;
  const _SalesAppBarBg({required this.employee});

  @override
  Widget build(BuildContext context) {
    return Stack(fit: StackFit.expand, children: [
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
          width: 56, height: 56,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            borderRadius: BorderRadius.circular(16),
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
                      fontSize: 20,
                      fontWeight: FontWeight.w800))),
        ),
      ),
      Positioned(
        right: 16, bottom: 10,
        child: Icon(Icons.track_changes_rounded,
            size: 64, color: Colors.white.withOpacity(0.07)),
      ),
    ]);
  }
}

// ── Helpers ───────────────────────────────────────────────────────────────

String _fmt(int v) => NumberFormat('#,##,###').format(v);
String _monthName(int m) {
  const n = [
    '', 'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];
  return m >= 1 && m <= 12 ? n[m] : '';
}

InputDecoration _fieldDecor({
  required String hint,
  required IconData icon,
  bool multiline = false,
}) {
  return InputDecoration(
    hintText: hint,
    hintStyle: TextStyle(
        color: AppColors.textSecondary.withOpacity(0.45),
        fontWeight: FontWeight.w400, fontSize: 13),
    prefixIcon: multiline
        ? null
        : Padding(
      padding: const EdgeInsets.only(left: 14, right: 10),
      child: Icon(icon, color: AppColors.primary, size: 18),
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
        borderSide: const BorderSide(color: AppColors.primary, width: 2)),
    errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.error, width: 1.5)),
    focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.error, width: 2)),
    contentPadding:
    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
  );
}