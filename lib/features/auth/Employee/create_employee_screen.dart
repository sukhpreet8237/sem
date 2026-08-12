// ─── lib/features/auth/view/create_employee_screen.dart ───

import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sem_group_new/features/auth/Employee/employee_model.dart';
import 'package:sem_group_new/features/auth/Employee/employee_provider.dart';
import 'package:sem_group_new/theme/app_colors.dart';

class CreateEmployeeScreen extends ConsumerStatefulWidget {
  const CreateEmployeeScreen({super.key});

  @override
  ConsumerState<CreateEmployeeScreen> createState() =>
      _CreateEmployeeScreenState();
}

class _CreateEmployeeScreenState extends ConsumerState<CreateEmployeeScreen>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _scrollController = ScrollController();

  // ── Page controller for step wizard ───────────────────────────────
  late final PageController _pageController;
  int _currentStep = 0;
  static const int _totalSteps = 4;

  // ── Controllers ───────────────────────────────────────────────────
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _companyCtrl = TextEditingController();
  final _salaryCtrl = TextEditingController();
  final _bankNameCtrl = TextEditingController();
  final _accountNoCtrl = TextEditingController();
  final _ifscCtrl = TextEditingController();
  final _upiCtrl = TextEditingController();

  // ── Selections ────────────────────────────────────────────────────
  String _gender = 'male';
  String _status = 'active';
  DateTime? _joiningDate;

  // ── File picks ────────────────────────────────────────────────────
  String? _photoPath;
  String? _panPath;
  String? _aadhaarPath;

  // ── Step form keys ────────────────────────────────────────────────
  final _step0Key = GlobalKey<FormState>();
  final _step1Key = GlobalKey<FormState>();
  final _step2Key = GlobalKey<FormState>();
  final _step3Key = GlobalKey<FormState>();

  // ── Animation ─────────────────────────────────────────────────────
  late final AnimationController _successAnimCtrl;
  late final Animation<double> _successAnim;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _successAnimCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _successAnim = CurvedAnimation(
      parent: _successAnimCtrl,
      curve: Curves.elasticOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _scrollController.dispose();
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _companyCtrl.dispose();
    _salaryCtrl.dispose();
    _bankNameCtrl.dispose();
    _accountNoCtrl.dispose();
    _ifscCtrl.dispose();
    _upiCtrl.dispose();
    _successAnimCtrl.dispose();
    super.dispose();
  }

  // ── Navigation ────────────────────────────────────────────────────

  GlobalKey<FormState> get _currentFormKey {
    switch (_currentStep) {
      case 0:
        return _step0Key;
      case 1:
        return _step1Key;
      case 2:
        return _step2Key;
      default:
        return _step3Key;
    }
  }

  void _nextStep() {
    if (!(_currentFormKey.currentState?.validate() ?? true)) return;
    if (_currentStep == 0 && _joiningDate == null) {
      _showDateError();
      return;
    }
    if (_currentStep < _totalSteps - 1) {
      setState(() => _currentStep++);
      _pageController.animateToPage(
        _currentStep,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      _submit();
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
      _pageController.animateToPage(
        _currentStep,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  void _showDateError() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.error,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
        content: const Row(
          children: [
            Icon(Icons.calendar_month_rounded, color: Colors.white, size: 18),
            SizedBox(width: 10),
            Text('Please select a joining date',
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  // ── File pickers ──────────────────────────────────────────────────

  Future<void> _pickImage(String type) async {
    final result = await FilePicker.pickFiles(
      type: FileType.image,
      allowMultiple: false,
    );
    if (result == null || result.files.single.path == null) return;
    setState(() {
      if (type == 'photo') _photoPath = result.files.single.path;
      if (type == 'pan') _panPath = result.files.single.path;
      if (type == 'aadhaar') _aadhaarPath = result.files.single.path;
    });
  }

  // ── Date picker ───────────────────────────────────────────────────

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _joiningDate ?? DateTime(2024, 1, 1),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(
            primary: AppColors.primary,
            onPrimary: Colors.white,
            surface: Colors.white,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _joiningDate = picked);
  }

  // ── Submit ────────────────────────────────────────────────────────

  Future<void> _submit() async {
    final accountDetails = AccountDetails(
      bankName: _bankNameCtrl.text.trim(),
      accountNumber: _accountNoCtrl.text.trim(),
      ifscCode: _ifscCtrl.text.trim().toUpperCase(),
      upiId: _upiCtrl.text.trim(),
    );

    final success = await ref
        .read(createEmployeeProvider.notifier)
        .createEmployee(
      name: _nameCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      gender: _gender,
      joiningDate: DateFormat('yyyy-MM-dd').format(_joiningDate!),
      company: _companyCtrl.text.trim(),
      currentSalary: int.tryParse(_salaryCtrl.text.trim()) ?? 0,
      status: _status,
      accountDetails: accountDetails,
      panCardPath: _panPath,
      aadhaarCardPath: _aadhaarPath,
      photoPath: _photoPath,
    );

    if (success && mounted) {
      _successAnimCtrl.forward();
    }
  }

  // ── Build ──────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(createEmployeeProvider);

    // Show success overlay
    if (state.isSuccess && state.createdEmployee != null) {
      return _SuccessScreen(
        employee: state.createdEmployee!,
        animation: _successAnim,
        onDone: () {
          ref.read(createEmployeeProvider.notifier).reset();
          Navigator.pop(context, state.createdEmployee);
        },
        onAddAnother: () {
          ref.read(createEmployeeProvider.notifier).reset();
          setState(() {
            _currentStep = 0;
            _pageController.jumpToPage(0);
            _nameCtrl.clear();
            _phoneCtrl.clear();
            _emailCtrl.clear();
            _companyCtrl.clear();
            _salaryCtrl.clear();
            _bankNameCtrl.clear();
            _accountNoCtrl.clear();
            _ifscCtrl.clear();
            _upiCtrl.clear();
            _joiningDate = null;
            _photoPath = null;
            _panPath = null;
            _aadhaarPath = null;
            _gender = 'male';
            _status = 'active';
          });
        },
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header ────────────────────────────────────────────
            _Header(
              currentStep: _currentStep,
              totalSteps: _totalSteps,
              onBack: _currentStep > 0 ? _prevStep : () => Navigator.pop(context),
            ),

            // ── Error Banner ──────────────────────────────────────
            if (state.isError)
              _GlobalErrorBanner(
                message: state.errorMessage ?? 'Something went wrong',
                isNetwork: state.isNetworkError,
                onRetry: _submit,
                onDismiss: () =>
                    ref.read(createEmployeeProvider.notifier).reset(),
              ),

            // ── Step Indicator ────────────────────────────────────
            _StepIndicator(
              currentStep: _currentStep,
              totalSteps: _totalSteps,
            ),

            // ── Page Content ──────────────────────────────────────
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _StepPersonal(
                    formKey: _step0Key,
                    nameCtrl: _nameCtrl,
                    phoneCtrl: _phoneCtrl,
                    emailCtrl: _emailCtrl,
                    gender: _gender,
                    onGenderChanged: (v) => setState(() => _gender = v),
                    joiningDate: _joiningDate,
                    onPickDate: _pickDate,
                    photoPath: _photoPath,
                    onPickPhoto: () => _pickImage('photo'),
                  ),
                  _StepEmployment(
                    formKey: _step1Key,
                    companyCtrl: _companyCtrl,
                    salaryCtrl: _salaryCtrl,
                    status: _status,
                    onStatusChanged: (v) => setState(() => _status = v),
                  ),
                  _StepDocuments(
                    formKey: _step2Key,
                    panPath: _panPath,
                    aadhaarPath: _aadhaarPath,
                    onPickPan: () => _pickImage('pan'),
                    onPickAadhaar: () => _pickImage('aadhaar'),
                  ),
                  _StepBanking(
                    formKey: _step3Key,
                    bankNameCtrl: _bankNameCtrl,
                    accountNoCtrl: _accountNoCtrl,
                    ifscCtrl: _ifscCtrl,
                    upiCtrl: _upiCtrl,
                  ),
                ],
              ),
            ),

            // ── Bottom Button ─────────────────────────────────────
            _BottomButton(
              currentStep: _currentStep,
              totalSteps: _totalSteps,
              isLoading: state.isLoading,
              onPressed: _nextStep,
            ),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  HEADER
// ══════════════════════════════════════════════════════════════════════════════

class _Header extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final VoidCallback onBack;

  const _Header({
    required this.currentStep,
    required this.totalSteps,
    required this.onBack,
  });

  static const _titles = [
    'Personal Info',
    'Employment',
    'Documents',
    'Bank Details',
  ];
  static const _subtitles = [
    'Basic personal details',
    'Job & company info',
    'KYC documents upload',
    'Payment account info',
  ];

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
                const Text(
                  "Add Employee",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.2,
                  ),
                ),
                Text(
                  _subtitles[currentStep],
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.75),
                    fontSize: 12,
                  ),
                ),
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
            child: Text(
              _titles[currentStep],
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  STEP INDICATOR
// ══════════════════════════════════════════════════════════════════════════════

class _StepIndicator extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const _StepIndicator(
      {required this.currentStep, required this.totalSteps});

  static const _labels = ['Personal', 'Employment', 'Documents', 'Banking'];
  static const _icons = [
    Icons.person_rounded,
    Icons.business_center_rounded,
    Icons.folder_rounded,
    Icons.account_balance_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      child: Row(
        children: List.generate(totalSteps, (i) {
          final isDone = i < currentStep;
          final isActive = i == currentStep;
          return Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: isDone
                              ? AppColors.success
                              : isActive
                              ? AppColors.primary
                              : AppColors.border.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: isActive
                              ? [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            )
                          ]
                              : [],
                        ),
                        child: Center(
                          child: isDone
                              ? const Icon(Icons.check_rounded,
                              color: Colors.white, size: 18)
                              : Icon(_icons[i],
                              color: isActive
                                  ? Colors.white
                                  : AppColors.textSecondary
                                  .withOpacity(0.5),
                              size: 16),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _labels[i],
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: isActive
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: isActive
                              ? AppColors.primary
                              : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                if (i < totalSteps - 1)
                  Expanded(
                    child: Container(
                      height: 2,
                      margin: const EdgeInsets.only(bottom: 18),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(1),
                        gradient: LinearGradient(
                          colors: isDone
                              ? [AppColors.success, AppColors.primary]
                              : [AppColors.border, AppColors.border],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  STEP 0 — PERSONAL INFO
// ══════════════════════════════════════════════════════════════════════════════

class _StepPersonal extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController nameCtrl;
  final TextEditingController phoneCtrl;
  final TextEditingController emailCtrl;
  final String gender;
  final void Function(String) onGenderChanged;
  final DateTime? joiningDate;
  final VoidCallback onPickDate;
  final String? photoPath;
  final VoidCallback onPickPhoto;

  const _StepPersonal({
    required this.formKey,
    required this.nameCtrl,
    required this.phoneCtrl,
    required this.emailCtrl,
    required this.gender,
    required this.onGenderChanged,
    required this.joiningDate,
    required this.onPickDate,
    required this.photoPath,
    required this.onPickPhoto,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Photo picker
            Center(
              child: GestureDetector(
                onTap: onPickPhoto,
                child: Stack(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: photoPath != null
                              ? AppColors.primary
                              : AppColors.border,
                          width: 2,
                        ),
                        image: photoPath != null
                            ? DecorationImage(
                          image: FileImage(File(photoPath!)),
                          fit: BoxFit.cover,
                        )
                            : null,
                      ),
                      child: photoPath == null
                          ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.person_add_alt_rounded,
                              color: AppColors.primary.withOpacity(0.6),
                              size: 32),
                          const SizedBox(height: 4),
                          Text(
                            "Photo",
                            style: TextStyle(
                              fontSize: 10,
                              color:
                              AppColors.primary.withOpacity(0.7),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      )
                          : null,
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Icon(Icons.camera_alt_rounded,
                            color: Colors.white, size: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            _ElegantField(
              controller: nameCtrl,
              label: "Full Name",
              hint: "e.g. Rajesh Kumar",
              icon: Icons.badge_rounded,
              validator: (v) =>
              v == null || v.trim().isEmpty ? 'Name is required' : null,
              textCapitalization: TextCapitalization.words,
            ),
            const SizedBox(height: 14),
            _ElegantField(
              controller: phoneCtrl,
              label: "Phone Number",
              hint: "10-digit mobile number",
              icon: Icons.phone_rounded,
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10),
              ],
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Phone is required';
                if (v.trim().length != 10) return 'Enter a valid 10-digit number';
                return null;
              },
            ),
            const SizedBox(height: 14),
            _ElegantField(
              controller: emailCtrl,
              label: "Email Address",
              hint: "name@company.com",
              icon: Icons.email_rounded,
              keyboardType: TextInputType.emailAddress,
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Email is required';
                if (!RegExp(r'^[\w.-]+@[\w.-]+\.\w+$').hasMatch(v.trim())) {
                  return 'Enter a valid email';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),

            // Gender
            const _FieldLabel(label: "Gender"),
            const SizedBox(height: 8),
            _SegmentChips(
              options: kGenderOptions,
              labels: {'male': '👨 Male', 'female': '👩 Female', 'other': '🧑 Other'},
              selected: gender,
              onChanged: onGenderChanged,
            ),

            const SizedBox(height: 20),

            // Joining date
            const _FieldLabel(label: "Joining Date"),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: onPickDate,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 14),
                decoration: BoxDecoration(
                  color: joiningDate != null
                      ? AppColors.primary.withOpacity(0.05)
                      : AppColors.background,
                  border: Border.all(
                    color: joiningDate != null
                        ? AppColors.primary
                        : AppColors.border,
                    width: joiningDate != null ? 1.5 : 1,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.calendar_month_rounded,
                      color: joiningDate != null
                          ? AppColors.primary
                          : AppColors.textSecondary,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      joiningDate != null
                          ? DateFormat('dd MMM yyyy').format(joiningDate!)
                          : 'Select joining date',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: joiningDate != null
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: joiningDate != null
                            ? AppColors.textPrimary
                            : AppColors.textSecondary,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: AppColors.textSecondary.withOpacity(0.5),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  STEP 1 — EMPLOYMENT
// ══════════════════════════════════════════════════════════════════════════════

class _StepEmployment extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController companyCtrl;
  final TextEditingController salaryCtrl;
  final String status;
  final void Function(String) onStatusChanged;

  const _StepEmployment({
    required this.formKey,
    required this.companyCtrl,
    required this.salaryCtrl,
    required this.status,
    required this.onStatusChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SectionCard(
              icon: Icons.business_center_rounded,
              title: "Company Details",
              children: [
                _ElegantField(
                  controller: companyCtrl,
                  label: "Company Name",
                  hint: "e.g. Acme Pvt Ltd",
                  icon: Icons.apartment_rounded,
                  textCapitalization: TextCapitalization.words,
                  validator: (v) => v == null || v.trim().isEmpty
                      ? 'Company is required'
                      : null,
                ),
              ],
            ),
            const SizedBox(height: 16),
            _SectionCard(
              icon: Icons.currency_rupee_rounded,
              title: "Compensation",
              children: [
                _ElegantField(
                  controller: salaryCtrl,
                  label: "Current Salary (₹)",
                  hint: "e.g. 45000",
                  icon: Icons.currency_rupee_rounded,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Salary is required';
                    }
                    final n = int.tryParse(v.trim());
                    if (n == null || n <= 0) return 'Enter a valid salary';
                    return null;
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            _SectionCard(
              icon: Icons.toggle_on_rounded,
              title: "Employment Status",
              children: [
                const SizedBox(height: 4),
                _SegmentChips(
                  options: kStatusOptions,
                  labels: {
                    'active': '✅ Active',
                    'inactive': '⛔ Inactive',
                  },
                  selected: status,
                  onChanged: onStatusChanged,
                ),
                const SizedBox(height: 4),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  STEP 2 — DOCUMENTS
// ══════════════════════════════════════════════════════════════════════════════

class _StepDocuments extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final String? panPath;
  final String? aadhaarPath;
  final VoidCallback onPickPan;
  final VoidCallback onPickAadhaar;

  const _StepDocuments({
    required this.formKey,
    required this.panPath,
    required this.aadhaarPath,
    required this.onPickPan,
    required this.onPickAadhaar,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            // Info notice
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF0891B2).withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                    color: const Color(0xFF0891B2).withOpacity(0.25)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline_rounded,
                      color: Color(0xFF0891B2), size: 18),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Documents are optional but recommended for compliance. Upload clear images of the documents.',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF0891B2),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _DocumentPicker(
              title: "PAN Card",
              subtitle: "Permanent Account Number",
              icon: Icons.credit_card_rounded,
              color: const Color(0xFF7C3AED),
              filePath: panPath,
              onPick: onPickPan,
            ),
            const SizedBox(height: 14),
            _DocumentPicker(
              title: "Aadhaar Card",
              subtitle: "UID Identity Document",
              icon: Icons.fingerprint_rounded,
              color: const Color(0xFFDB2777),
              filePath: aadhaarPath,
              onPick: onPickAadhaar,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _DocumentPicker extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String? filePath;
  final VoidCallback onPick;

  const _DocumentPicker({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.filePath,
    required this.onPick,
  });

  @override
  Widget build(BuildContext context) {
    final isPicked = filePath != null;

    return GestureDetector(
      onTap: onPick,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isPicked ? color.withOpacity(0.05) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isPicked ? color : AppColors.border,
            width: isPicked ? 1.5 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: isPicked ? color.withOpacity(0.08) : Colors.transparent,
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // Preview or icon
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: isPicked
                  ? Image.file(
                File(filePath!),
                width: 64,
                height: 64,
                fit: BoxFit.cover,
              )
                  : Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color:
                      isPicked ? color : AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    isPicked
                        ? filePath!.split('/').last
                        : subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: isPicked
                          ? color.withOpacity(0.7)
                          : AppColors.textSecondary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isPicked
                    ? color.withOpacity(0.1)
                    : AppColors.background,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                isPicked
                    ? Icons.check_circle_rounded
                    : Icons.upload_rounded,
                color: isPicked ? color : AppColors.textSecondary,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  STEP 3 — BANKING
// ══════════════════════════════════════════════════════════════════════════════

class _StepBanking extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController bankNameCtrl;
  final TextEditingController accountNoCtrl;
  final TextEditingController ifscCtrl;
  final TextEditingController upiCtrl;

  const _StepBanking({
    required this.formKey,
    required this.bankNameCtrl,
    required this.accountNoCtrl,
    required this.ifscCtrl,
    required this.upiCtrl,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            _SectionCard(
              icon: Icons.account_balance_rounded,
              title: "Bank Information",
              children: [
                _ElegantField(
                  controller: bankNameCtrl,
                  label: "Bank Name",
                  hint: "e.g. State Bank of India",
                  icon: Icons.account_balance_rounded,
                  textCapitalization: TextCapitalization.words,
                  validator: (v) => v == null || v.trim().isEmpty
                      ? 'Bank name is required'
                      : null,
                ),
                const SizedBox(height: 14),
                _ElegantField(
                  controller: accountNoCtrl,
                  label: "Account Number",
                  hint: "e.g. 12345678901",
                  icon: Icons.pin_rounded,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Account number is required';
                    }
                    if (v.trim().length < 9) {
                      return 'Enter a valid account number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                _ElegantField(
                  controller: ifscCtrl,
                  label: "IFSC Code",
                  hint: "e.g. SBIN0001234",
                  icon: Icons.code_rounded,
                  textCapitalization: TextCapitalization.characters,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
                    LengthLimitingTextInputFormatter(11),
                  ],
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'IFSC code is required';
                    }
                    if (!RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$')
                        .hasMatch(v.trim().toUpperCase())) {
                      return 'Enter a valid IFSC code';
                    }
                    return null;
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            _SectionCard(
              icon: Icons.qr_code_rounded,
              title: "UPI Details",
              children: [
                _ElegantField(
                  controller: upiCtrl,
                  label: "UPI ID (Optional)",
                  hint: "e.g. name@bank",
                  icon: Icons.qr_code_scanner_rounded,
                  keyboardType: TextInputType.emailAddress,
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  BOTTOM BUTTON
// ══════════════════════════════════════════════════════════════════════════════

class _BottomButton extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final bool isLoading;
  final VoidCallback onPressed;

  const _BottomButton({
    required this.currentStep,
    required this.totalSteps,
    required this.isLoading,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isLast = currentStep == totalSteps - 1;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        height: 54,
        child: ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            disabledBackgroundColor: AppColors.primary.withOpacity(0.6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 0,
          ),
          child: isLoading
              ? const SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
                strokeWidth: 2.5, color: Colors.white),
          )
              : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                isLast ? "Create Employee" : "Continue",
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                isLast
                    ? Icons.check_circle_rounded
                    : Icons.arrow_forward_rounded,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  SUCCESS SCREEN
// ══════════════════════════════════════════════════════════════════════════════

class _SuccessScreen extends StatelessWidget {
  final Employee employee;
  final Animation<double> animation;
  final VoidCallback onDone;
  final VoidCallback onAddAnother;

  const _SuccessScreen({
    required this.employee,
    required this.animation,
    required this.onDone,
    required this.onAddAnother,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 24),

              // ── Success icon ─────────────────────────────────────
              ScaleTransition(
                scale: animation,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF22C55E), Color(0xFF16A34A)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF22C55E).withOpacity(0.35),
                        blurRadius: 24,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.check_rounded,
                      color: Colors.white, size: 52),
                ),
              ),

              const SizedBox(height: 20),
              const Text(
                "Employee Added!",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "${employee.name} has been registered successfully.",
                style: const TextStyle(
                    fontSize: 14, color: AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 28),

              // ── Employee card ─────────────────────────────────────
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.border),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.06),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Header strip
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF0D9488), Color(0xFF0F766E)],
                        ),
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(20)),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: Colors.white.withOpacity(0.2),
                            backgroundImage: employee.photo.isNotEmpty
                                ? NetworkImage(employee.photo)
                                : null,
                            child: employee.photo.isEmpty
                                ? Text(
                              employee.name[0].toUpperCase(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              ),
                            )
                                : null,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  employee.name,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  employee.company,
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.8),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              employee.status.toUpperCase(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Details
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          _SuccessRow(
                            icon: Icons.phone_rounded,
                            label: "Phone",
                            value: employee.phone,
                            color: AppColors.primary,
                          ),
                          _SuccessRow(
                            icon: Icons.email_rounded,
                            label: "Email",
                            value: employee.email,
                            color: const Color(0xFF0891B2),
                          ),
                          _SuccessRow(
                            icon: Icons.currency_rupee_rounded,
                            label: "Salary",
                            value:
                            "₹${NumberFormat('#,##,###').format(employee.currentSalary)}/month",
                            color: const Color(0xFF059669),
                          ),
                          _SuccessRow(
                            icon: Icons.account_balance_rounded,
                            label: "Bank",
                            value: employee.accountDetails.bankName,
                            color: const Color(0xFF7C3AED),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // ── Actions ──────────────────────────────────────────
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
                  child: const Text(
                    "Done",
                    style: TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton(
                  onPressed: onAddAnother,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(
                        color: AppColors.primary, width: 1.5),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text(
                    "Add Another Employee",
                    style: TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SuccessRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _SuccessRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 14),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 60,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  REUSABLE WIDGETS
// ══════════════════════════════════════════════════════════════════════════════

class _ElegantField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final TextCapitalization textCapitalization;

  const _ElegantField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.keyboardType,
    this.inputFormatters,
    this.validator,
    this.textCapitalization = TextCapitalization.none,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _FieldLabel(label: label),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          validator: validator,
          textCapitalization: textCapitalization,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: AppColors.textSecondary.withOpacity(0.45),
              fontWeight: FontWeight.w400,
              fontSize: 13,
            ),
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: 14, right: 10),
              child: Icon(icon, color: AppColors.primary, size: 18),
            ),
            prefixIconConstraints: const BoxConstraints(minWidth: 0),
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
              borderSide:
              const BorderSide(color: AppColors.primary, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide:
              const BorderSide(color: AppColors.error, width: 1.5),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide:
              const BorderSide(color: AppColors.error, width: 2),
            ),
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ],
    );
  }
}

class _SegmentChips extends StatelessWidget {
  final List<String> options;
  final Map<String, String> labels;
  final String selected;
  final void Function(String) onChanged;

  const _SegmentChips({
    required this.options,
    required this.labels,
    required this.selected,
    required this.onChanged,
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
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary
                    : AppColors.background,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color:
                  isSelected ? AppColors.primary : AppColors.border,
                  width: isSelected ? 1.5 : 1,
                ),
              ),
              child: Text(
                labels[opt] ?? opt,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isSelected
                      ? Colors.white
                      : AppColors.textSecondary,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<Widget> children;

  const _SectionCard({
    required this.icon,
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(9),
                ),
                child:
                Icon(icon, color: AppColors.primary, size: 16),
              ),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }
}

class _GlobalErrorBanner extends StatelessWidget {
  final String message;
  final bool isNetwork;
  final VoidCallback onRetry;
  final VoidCallback onDismiss;

  const _GlobalErrorBanner({
    required this.message,
    required this.isNetwork,
    required this.onRetry,
    required this.onDismiss,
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
          Icon(
            isNetwork
                ? Icons.wifi_off_rounded
                : Icons.error_outline_rounded,
            color: AppColors.error,
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.error,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          TextButton(
            onPressed: onRetry,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.error,
              padding:
              const EdgeInsets.symmetric(horizontal: 6),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text("Retry",
                style: TextStyle(
                    fontSize: 11, fontWeight: FontWeight.w700)),
          ),
          IconButton(
            onPressed: onDismiss,
            icon: const Icon(Icons.close_rounded, size: 16),
            color: AppColors.error,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String label;
  const _FieldLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: AppColors.textSecondary,
      ),
    );
  }
}