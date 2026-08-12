// ─── lib/features/auth/view/edit_employee_screen.dart ───

import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sem_group_new/features/auth/Employee/employee_model.dart';
import 'package:sem_group_new/features/auth/Employee/employee_provider.dart';
import 'package:sem_group_new/theme/app_colors.dart';

class EditEmployeeScreen extends ConsumerStatefulWidget {
  final Employee employee;
  const EditEmployeeScreen({super.key, required this.employee});

  @override
  ConsumerState<EditEmployeeScreen> createState() =>
      _EditEmployeeScreenState();
}

class _EditEmployeeScreenState extends ConsumerState<EditEmployeeScreen>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _companyCtrl;
  late final TextEditingController _salaryCtrl;
  late final TextEditingController _bankNameCtrl;
  late final TextEditingController _accountNoCtrl;
  late final TextEditingController _ifscCtrl;
  late final TextEditingController _upiCtrl;

  late String _gender;
  late String _status;
  late DateTime _joiningDate;

  String? _photoPath;
  String? _panPath;
  String? _aadhaarPath;

  late AnimationController _successAnimCtrl;
  late Animation<double> _successAnim;

  @override
  void initState() {
    super.initState();
    final e = widget.employee;
    _nameCtrl = TextEditingController(text: e.name);
    _phoneCtrl = TextEditingController(text: e.phone);
    _emailCtrl = TextEditingController(text: e.email);
    _companyCtrl = TextEditingController(text: e.company);
    _salaryCtrl = TextEditingController(text: e.currentSalary.toString());
    _bankNameCtrl = TextEditingController(text: e.accountDetails.bankName);
    _accountNoCtrl =
        TextEditingController(text: e.accountDetails.accountNumber);
    _ifscCtrl = TextEditingController(text: e.accountDetails.ifscCode);
    _upiCtrl = TextEditingController(text: e.accountDetails.upiId);
    _gender = e.gender;
    _status = e.status;
    _joiningDate = e.joiningDate;

    _successAnimCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _successAnim = CurvedAnimation(
        parent: _successAnimCtrl, curve: Curves.elasticOut);
  }

  @override
  void dispose() {
    _nameCtrl.dispose(); _phoneCtrl.dispose(); _emailCtrl.dispose();
    _companyCtrl.dispose(); _salaryCtrl.dispose(); _bankNameCtrl.dispose();
    _accountNoCtrl.dispose(); _ifscCtrl.dispose(); _upiCtrl.dispose();
    _successAnimCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickImage(String type) async {
    final result = await FilePicker.pickFiles(
        type: FileType.image, allowMultiple: false);
    if (result == null || result.files.single.path == null) return;
    setState(() {
      if (type == 'photo') _photoPath = result.files.single.path;
      if (type == 'pan') _panPath = result.files.single.path;
      if (type == 'aadhaar') _aadhaarPath = result.files.single.path;
    });
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _joiningDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(
              primary: AppColors.primary, onPrimary: Colors.white),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _joiningDate = picked);
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final accountDetails = AccountDetails(
      bankName: _bankNameCtrl.text.trim(),
      accountNumber: _accountNoCtrl.text.trim(),
      ifscCode: _ifscCtrl.text.trim().toUpperCase(),
      upiId: _upiCtrl.text.trim(),
    );

    final success = await ref.read(updateEmployeeProvider.notifier).update(
      id: widget.employee.id,
      name: _nameCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      gender: _gender,
      joiningDate: DateFormat('yyyy-MM-dd').format(_joiningDate),
      company: _companyCtrl.text.trim(),
      currentSalary: int.tryParse(_salaryCtrl.text.trim()) ?? 0,
      status: _status,
      accountDetails: accountDetails,
      panCardPath: _panPath,
      aadhaarCardPath: _aadhaarPath,
      photoPath: _photoPath,
    );

    if (success && mounted) _successAnimCtrl.forward();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(updateEmployeeProvider);

    if (state.isSuccess && state.result != null) {
      return _SuccessOverlay(
        employee: state.result!,
        animation: _successAnim,
        onDone: () {
          ref.read(updateEmployeeProvider.notifier).reset();
          Navigator.pop(context, state.result);
        },
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header ──────────────────────────────────────────────
            _EditHeader(
              employee: widget.employee,
              onBack: () => Navigator.pop(context),
            ),

            // ── Error Banner ─────────────────────────────────────────
            if (state.isError)
              _ErrorBanner(
                message: state.errorMessage ?? 'Update failed',
                isNetwork: state.isNetworkError,
                onRetry: _submit,
                onDismiss: () =>
                    ref.read(updateEmployeeProvider.notifier).reset(),
              ),

            // ── Form ─────────────────────────────────────────────────
            Expanded(
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Photo
                      _PhotoPicker(
                        existingUrl: widget.employee.hasPhoto
                            ? widget.employee.photo
                            : null,
                        localPath: _photoPath,
                        onPick: () => _pickImage('photo'),
                        initials: widget.employee.initials,
                      ),
                      const SizedBox(height: 20),

                      // Personal
                      _Section(
                        icon: Icons.person_rounded,
                        title: "Personal Information",
                        color: AppColors.primary,
                        children: [
                          _Field(ctrl: _nameCtrl, label: "Full Name",
                              hint: "Full name", icon: Icons.badge_rounded,
                              cap: TextCapitalization.words,
                              validator: _req("Name")),
                          const SizedBox(height: 12),
                          _Field(ctrl: _phoneCtrl, label: "Phone",
                              hint: "10-digit phone", icon: Icons.phone_rounded,
                              type: TextInputType.phone,
                              formatters: [FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(10)],
                              validator: (v) {
                                if (v == null || v.isEmpty) return "Phone required";
                                if (v.length != 10) return "Enter valid 10-digit number";
                                return null;
                              }),
                          const SizedBox(height: 12),
                          _Field(ctrl: _emailCtrl, label: "Email",
                              hint: "name@email.com", icon: Icons.email_rounded,
                              type: TextInputType.emailAddress,
                              validator: (v) {
                                if (v == null || v.isEmpty) return "Email required";
                                if (!RegExp(r'^[\w.-]+@[\w.-]+\.\w+$').hasMatch(v)) {
                                  return "Enter valid email";
                                }
                                return null;
                              }),
                          const SizedBox(height: 12),
                          _Label("Gender"),
                          const SizedBox(height: 8),
                          _Chips(
                            options: kGenderOptions,
                            labels: {'male': '👨 Male', 'female': '👩 Female', 'other': '🧑 Other'},
                            selected: _gender,
                            onChanged: (v) => setState(() => _gender = v),
                          ),
                          const SizedBox(height: 12),
                          _Label("Joining Date"),
                          const SizedBox(height: 8),
                          _DateTile(date: _joiningDate, onTap: _pickDate),
                        ],
                      ),
                      const SizedBox(height: 14),

                      // Employment
                      _Section(
                        icon: Icons.business_center_rounded,
                        title: "Employment",
                        color: const Color(0xFF0891B2),
                        children: [
                          _Field(ctrl: _companyCtrl, label: "Company",
                              hint: "Company name", icon: Icons.apartment_rounded,
                              cap: TextCapitalization.words,
                              validator: _req("Company")),
                          const SizedBox(height: 12),
                          _Field(ctrl: _salaryCtrl, label: "Salary (₹)",
                              hint: "e.g. 45000",
                              icon: Icons.currency_rupee_rounded,
                              type: TextInputType.number,
                              formatters: [FilteringTextInputFormatter.digitsOnly],
                              validator: (v) {
                                if (v == null || v.isEmpty) return "Salary required";
                                if ((int.tryParse(v) ?? 0) <= 0) return "Enter valid salary";
                                return null;
                              }),
                          const SizedBox(height: 12),
                          _Label("Status"),
                          const SizedBox(height: 8),
                          _Chips(
                            options: kStatusOptions,
                            labels: {'active': '✅ Active', 'inactive': '⛔ Inactive'},
                            selected: _status,
                            onChanged: (v) => setState(() => _status = v),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      // Documents
                      _Section(
                        icon: Icons.folder_rounded,
                        title: "Documents (optional)",
                        color: const Color(0xFFDB2777),
                        children: [
                          _DocPicker(
                            label: "PAN Card",
                            icon: Icons.credit_card_rounded,
                            color: const Color(0xFF7C3AED),
                            existingUrl: widget.employee.hasPan
                                ? widget.employee.panCard : null,
                            localPath: _panPath,
                            onPick: () => _pickImage('pan'),
                          ),
                          const SizedBox(height: 10),
                          _DocPicker(
                            label: "Aadhaar Card",
                            icon: Icons.fingerprint_rounded,
                            color: const Color(0xFFDB2777),
                            existingUrl: widget.employee.hasAadhaar
                                ? widget.employee.aadhaarCard : null,
                            localPath: _aadhaarPath,
                            onPick: () => _pickImage('aadhaar'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      // Banking
                      _Section(
                        icon: Icons.account_balance_rounded,
                        title: "Bank Details",
                        color: const Color(0xFF7C3AED),
                        children: [
                          _Field(ctrl: _bankNameCtrl, label: "Bank Name",
                              hint: "e.g. State Bank of India",
                              icon: Icons.account_balance_rounded,
                              cap: TextCapitalization.words,
                              validator: _req("Bank name")),
                          const SizedBox(height: 12),
                          _Field(ctrl: _accountNoCtrl, label: "Account Number",
                              hint: "Account number",
                              icon: Icons.pin_rounded,
                              type: TextInputType.number,
                              formatters: [FilteringTextInputFormatter.digitsOnly],
                              validator: (v) {
                                if (v == null || v.isEmpty) return "Account number required";
                                if (v.length < 9) return "Enter valid account number";
                                return null;
                              }),
                          const SizedBox(height: 12),
                          _Field(ctrl: _ifscCtrl, label: "IFSC Code",
                              hint: "e.g. SBIN0001234",
                              icon: Icons.code_rounded,
                              cap: TextCapitalization.characters,
                              formatters: [
                                FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
                                LengthLimitingTextInputFormatter(11),
                              ],
                              validator: (v) {
                                if (v == null || v.isEmpty) return "IFSC required";
                                if (!RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$')
                                    .hasMatch(v.toUpperCase())) {
                                  return "Enter valid IFSC code";
                                }
                                return null;
                              }),
                          const SizedBox(height: 12),
                          _Field(ctrl: _upiCtrl, label: "UPI ID (Optional)",
                              hint: "name@bank", icon: Icons.qr_code_rounded,
                              type: TextInputType.emailAddress),
                        ],
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),

            // ── Bottom Button ────────────────────────────────────────
            _BottomBtn(isLoading: state.isLoading, onPressed: _submit),
          ],
        ),
      ),
    );
  }

  String? Function(String?) _req(String field) =>
          (v) => (v == null || v.trim().isEmpty) ? '$field is required' : null;
}

// ══════════════════════════════════════════════════════════════════════════════
//  SUCCESS OVERLAY
// ══════════════════════════════════════════════════════════════════════════════

class _SuccessOverlay extends StatelessWidget {
  final Employee employee;
  final Animation<double> animation;
  final VoidCallback onDone;

  const _SuccessOverlay(
      {required this.employee, required this.animation, required this.onDone});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ScaleTransition(
                  scale: animation,
                  child: Container(
                    width: 100, height: 100,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                          colors: [Color(0xFF22C55E), Color(0xFF16A34A)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                            color: const Color(0xFF22C55E).withOpacity(0.35),
                            blurRadius: 24, offset: const Offset(0, 8)),
                      ],
                    ),
                    child: const Icon(Icons.check_rounded,
                        color: Colors.white, size: 52),
                  ),
                ),
                const SizedBox(height: 24),
                const Text("Updated Successfully!",
                    style: TextStyle(
                        fontSize: 24, fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary)),
                const SizedBox(height: 8),
                Text("${employee.name}'s profile has been updated.",
                    style: const TextStyle(
                        fontSize: 14, color: AppColors.textSecondary),
                    textAlign: TextAlign.center),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: onDone,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                    child: const Text("Done",
                        style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w700)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  SMALL REUSABLES
// ══════════════════════════════════════════════════════════════════════════════

class _EditHeader extends StatelessWidget {
  final Employee employee;
  final VoidCallback onBack;
  const _EditHeader({required this.employee, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 12, 20, 16),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0D9488), Color(0xFF0F766E)],
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back_ios_rounded,
                color: Colors.white, size: 20),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Edit Employee",
                    style: TextStyle(
                        color: Colors.white, fontSize: 20,
                        fontWeight: FontWeight.w800)),
                Text(employee.name,
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.75), fontSize: 12)),
              ],
            ),
          ),
          Container(
            padding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text("Editing",
                style: TextStyle(
                    color: Colors.white, fontSize: 11,
                    fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

class _PhotoPicker extends StatelessWidget {
  final String? existingUrl;
  final String? localPath;
  final VoidCallback onPick;
  final String initials;

  const _PhotoPicker({
    required this.existingUrl,
    required this.localPath,
    required this.onPick,
    required this.initials,
  });

  @override
  Widget build(BuildContext context) {
    final hasLocal = localPath != null;
    final hasNetwork = existingUrl != null;

    return Center(
      child: GestureDetector(
        onTap: onPick,
        child: Stack(
          children: [
            Container(
              width: 90, height: 90,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                color: AppColors.primary.withOpacity(0.08),
                border: Border.all(
                    color: hasLocal || hasNetwork
                        ? AppColors.primary : AppColors.border,
                    width: 2),
                image: hasLocal
                    ? DecorationImage(
                    image: FileImage(File(localPath!)),
                    fit: BoxFit.cover)
                    : hasNetwork
                    ? DecorationImage(
                    image: NetworkImage(existingUrl!),
                    fit: BoxFit.cover)
                    : null,
              ),
              child: (hasLocal || hasNetwork)
                  ? null
                  : Center(
                child: Text(initials,
                    style: TextStyle(
                        color: AppColors.primary.withOpacity(0.7),
                        fontSize: 28,
                        fontWeight: FontWeight.w800)),
              ),
            ),
            Positioned(
              right: 0, bottom: 0,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2)),
                child: const Icon(Icons.camera_alt_rounded,
                    color: Colors.white, size: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final List<Widget> children;

  const _Section({
    required this.icon, required this.title,
    required this.color, required this.children,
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
              blurRadius: 10, offset: const Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
            decoration: BoxDecoration(
              color: color.withOpacity(0.05),
              borderRadius:
              const BorderRadius.vertical(top: Radius.circular(18)),
            ),
            child: Row(
              children: [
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
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final TextEditingController ctrl;
  final String label, hint;
  final IconData icon;
  final TextInputType? type;
  final List<TextInputFormatter>? formatters;
  final String? Function(String?)? validator;
  final TextCapitalization cap;

  const _Field({
    required this.ctrl, required this.label, required this.hint,
    required this.icon, this.type, this.formatters,
    this.validator, this.cap = TextCapitalization.none,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Label(label),
        const SizedBox(height: 6),
        TextFormField(
          controller: ctrl,
          keyboardType: type,
          inputFormatters: formatters,
          validator: validator,
          textCapitalization: cap,
          style: const TextStyle(
              fontSize: 14, fontWeight: FontWeight.w600,
              color: AppColors.textPrimary),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
                color: AppColors.textSecondary.withOpacity(0.45),
                fontWeight: FontWeight.w400, fontSize: 13),
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: 14, right: 10),
              child: Icon(icon, color: AppColors.primary, size: 18),
            ),
            prefixIconConstraints: const BoxConstraints(minWidth: 0),
            filled: true,
            fillColor: AppColors.background,
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.border)),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.border)),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide:
                const BorderSide(color: AppColors.primary, width: 2)),
            errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide:
                const BorderSide(color: AppColors.error, width: 1.5)),
            focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide:
                const BorderSide(color: AppColors.error, width: 2)),
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          ),
        ),
      ],
    );
  }
}

class _Chips extends StatelessWidget {
  final List<String> options;
  final Map<String, String> labels;
  final String selected;
  final void Function(String) onChanged;

  const _Chips({
    required this.options, required this.labels,
    required this.selected, required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: options.map((opt) {
        final isSelected = opt == selected;
        return Expanded(
          child: GestureDetector(
            onTap: () => onChanged(opt),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              margin: EdgeInsets.only(
                  right: opt == options.last ? 0 : 8),
              padding: const EdgeInsets.symmetric(vertical: 11),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.background,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.border,
                    width: isSelected ? 1.5 : 1),
              ),
              child: Text(labels[opt] ?? opt,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w600,
                      color: isSelected
                          ? Colors.white : AppColors.textSecondary)),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _DateTile extends StatelessWidget {
  final DateTime date;
  final VoidCallback onTap;
  const _DateTile({required this.date, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding:
        const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.04),
          border: Border.all(color: AppColors.primary, width: 1.5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const Icon(Icons.calendar_month_rounded,
                color: AppColors.primary, size: 18),
            const SizedBox(width: 10),
            Text(DateFormat('dd MMM yyyy').format(date),
                style: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary)),
            const Spacer(),
            Icon(Icons.edit_calendar_rounded,
                color: AppColors.primary.withOpacity(0.5), size: 16),
          ],
        ),
      ),
    );
  }
}

class _DocPicker extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final String? existingUrl;
  final String? localPath;
  final VoidCallback onPick;

  const _DocPicker({
    required this.label, required this.icon, required this.color,
    required this.existingUrl, required this.localPath, required this.onPick,
  });

  @override
  Widget build(BuildContext context) {
    final hasLocal = localPath != null;
    final hasNetwork = existingUrl != null && !hasLocal;

    return GestureDetector(
      onTap: onPick,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: (hasLocal || hasNetwork)
              ? color.withOpacity(0.05) : AppColors.background,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
              color: (hasLocal || hasNetwork) ? color : AppColors.border,
              width: (hasLocal || hasNetwork) ? 1.5 : 1),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: hasLocal
                  ? Image.file(File(localPath!),
                  width: 52, height: 52, fit: BoxFit.cover)
                  : hasNetwork
                  ? Image.network(existingUrl!,
                  width: 52, height: 52, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _icon())
                  : _icon(),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w700,
                          color: (hasLocal || hasNetwork)
                              ? color : AppColors.textPrimary)),
                  Text(
                    hasLocal
                        ? localPath!.split('/').last
                        : hasNetwork
                        ? "Uploaded ✓"
                        : "Tap to upload",
                    style: TextStyle(
                        fontSize: 11,
                        color: (hasLocal || hasNetwork)
                            ? color.withOpacity(0.7) : AppColors.textSecondary),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Icon(
              (hasLocal || hasNetwork)
                  ? Icons.check_circle_rounded : Icons.upload_rounded,
              color: (hasLocal || hasNetwork) ? color : AppColors.textSecondary,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _icon() => Container(
    width: 52, height: 52,
    decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10)),
    child: Icon(icon, color: color, size: 24),
  );
}

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) => Text(text,
      style: const TextStyle(
          fontSize: 12, fontWeight: FontWeight.w600,
          color: AppColors.textSecondary));
}

class _ErrorBanner extends StatelessWidget {
  final String message;
  final bool isNetwork;
  final VoidCallback onRetry, onDismiss;

  const _ErrorBanner({
    required this.message, required this.isNetwork,
    required this.onRetry, required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.error.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.error.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(isNetwork ? Icons.wifi_off_rounded : Icons.error_outline_rounded,
              color: AppColors.error, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(message,
                style: const TextStyle(
                    fontSize: 12, color: AppColors.error,
                    fontWeight: FontWeight.w500)),
          ),
          TextButton(
            onPressed: onRetry,
            style: TextButton.styleFrom(
                foregroundColor: AppColors.error,
                padding: const EdgeInsets.symmetric(horizontal: 6),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap),
            child: const Text("Retry",
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
          ),
          GestureDetector(
            onTap: onDismiss,
            child: const Icon(Icons.close_rounded,
                size: 16, color: AppColors.error),
          ),
        ],
      ),
    );
  }
}

class _BottomBtn extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onPressed;
  const _BottomBtn({required this.isLoading, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10, offset: const Offset(0, -3)),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            disabledBackgroundColor: AppColors.primary.withOpacity(0.6),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16)),
            elevation: 0,
          ),
          child: isLoading
              ? const SizedBox(
              width: 22, height: 22,
              child: CircularProgressIndicator(
                  strokeWidth: 2.5, color: Colors.white))
              : const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.save_rounded, size: 20),
              SizedBox(width: 8),
              Text("Save Changes",
                  style: TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w700)),
            ],
          ),
        ),
      ),
    );
  }
}