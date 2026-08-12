// ─── lib/features/auth/view/transaction_form_screen.dart ───

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sem_group_new/features/auth/RoleBasedPermission/SessionManager.dart';
import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
import 'package:sem_group_new/features/auth/model/labour_model.dart';
import 'package:sem_group_new/features/auth/model/labour_stall_model.dart';
import 'package:sem_group_new/features/auth/model/transporter_model.dart';
import 'package:sem_group_new/features/auth/model/vendor_model.dart';
import 'package:sem_group_new/features/auth/supervisor/supervisor_modal.dart';
import 'package:sem_group_new/features/auth/supervisor/supervisor_viewmodal.dart';
import 'package:sem_group_new/features/auth/transactions/receipt_screen.dart';
import 'package:sem_group_new/features/auth/transactions/transaction-modal.dart';
import 'package:sem_group_new/features/auth/transactions/transaction_form_provider.dart';
import 'package:sem_group_new/features/auth/viewmodel/exhibition_viewmodel.dart';
import 'package:sem_group_new/features/auth/viewmodel/transporter_viewmodel.dart';
import 'package:sem_group_new/features/auth/viewmodel/labour_viewmodel.dart';
import 'package:sem_group_new/features/auth/viewmodel/vendor_viewmodel.dart';
import 'package:sem_group_new/shared/widgets/app_dropdown.dart';
import 'package:sem_group_new/theme/app_colors.dart';

// ── Constants ──────────────────────────────────────────────────────────────

const _categories = ['labour', 'transporter', 'supervisor','vendor' ];

const _purposes = [
  'food', 'loading', 'unloading', 'transportation',
  'other', 'labour', 'travel', 'Stay', 'Misc', 'material',
];

const _paymentModes = ['cash', 'netbanking', 'other', 'upi'];

// ── Replace with your auth provider user id ────────────────────────────────

//const _loggedInUserId = "69ce5b3d86c9c8a2a8e0658c";

// ══════════════════════════════════════════════════════════════════════════════
//  SCREEN
// ══════════════════════════════════════════════════════════════════════════════

class TransactionFormScreen extends ConsumerWidget {
  const TransactionFormScreen({super.key});

  @override


  Widget build(BuildContext context, WidgetRef ref) {
    final form = ref.watch(transactionFormProvider);

    Future.microtask(() {
      ref.read(vendorProvider.notifier).loadVendors();
    });

    return PopScope(

      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          ref.read(transactionFormProvider.notifier).reset();
        }
      },

      child: Scaffold(
        backgroundColor: AppColors.background,
        body: CustomScrollView(
          slivers: [
            _buildAppBar(),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // EXHIBITION
                  const _SectionLabel(label: "Exhibition"),
                  const _ExhibitionDropdown(),
      
                  // CATEGORY
                  const _SectionLabel(label: "Category"),
                  const _CategorySelector(),
      
                  // PERSON (changes based on category)
                  const _SectionLabel(label: "Person"),
                  const _PersonSelector(),

                  // STALL — only for labour
                  if (form.category == 'labour' && form.labour != null) ...[
                    const _SectionLabel(label: "Stall"),
                    const _LabourStallDropdown(),
                  ],


                  // VEHICLE — only for transport
                  if (form.category == 'transporter') ...[
                    const _SectionLabel(label: "Vehicle Number"),
                    const _VehicleField(),
                  ],
      
                  // DATE + TIME
                  const _SectionLabel(label: "Transaction Date & Time"),
                  const _DateTimeSelector(),
      
                  // PAYMENT MODE
                  const _SectionLabel(label: "Payment Mode"),
                  const _PaymentModeSelector(),
      
                  // PURPOSES
                  const _SectionLabel(label: "Purposes & Amounts"),
                  const _PurposesSection(),
      
                  // REMARK
                  const _SectionLabel(label: "Remark"),
                  const _RemarkField(),
      
                  // ERROR
                  if (form.error != null) _ErrorBanner(error: form.error!),
      
                  const SizedBox(height: 12),
      
                  // TOTAL
                  _TotalSummaryCard(total: form.totalAmount),
                ]),
              ),
            ),
          ],
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: const _SubmitButton(),
      ),
    );
  }

  SliverAppBar _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 110,
      pinned: true,
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      elevation: 0,
      flexibleSpace: FlexibleSpaceBar(
        title: const Text(
          "New Transaction",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF0D9488), Color(0xFF0F766E)],
            ),
          ),
          child: Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.only(top: 40, right: 16),
              child: Icon(
                Icons.receipt_long_rounded,
                size: 56,
                color: Colors.white.withOpacity(0.12),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  SECTION LABEL
// ══════════════════════════════════════════════════════════════════════════════

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 6),
      child: Row(
        children: [
          Container(
            width: 3,
            height: 14,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  FORM CARD
// ══════════════════════════════════════════════════════════════════════════════

class _FormCard extends StatelessWidget {
  final Widget child;
  const _FormCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  EXHIBITION DROPDOWN
// ══════════════════════════════════════════════════════════════════════════════

class _ExhibitionDropdown extends ConsumerWidget {
  const _ExhibitionDropdown();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exhibitions = ref.watch(exhibitionProvider);
    final form = ref.watch(transactionFormProvider);

    return AppDropdown<Exhibition>(
      value: form.exhibition,
      label: "Select Exhibition",
      prefixIcon: Icons.event_available_outlined,
      searchHint: "Search exhibition...",
      items: exhibitions,
      itemLabel: (e) => e.name,
      onChanged: (e) {
        if (e != null) {
          ref.read(transactionFormProvider.notifier).setExhibition(e);
        }
      },
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  CATEGORY SELECTOR
// ══════════════════════════════════════════════════════════════════════════════

class _CategorySelector extends ConsumerWidget {
  const _CategorySelector();

  static const _icons = {
    'labour': Icons.engineering_rounded,
    'transporter': Icons.local_shipping_rounded,
    'supervisor': Icons.manage_accounts_rounded,
    'vendor': Icons.storefront_rounded,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(transactionFormProvider).category;

    return Row(
      children: _categories.map((cat) {
        final isSelected = cat == selected;
        final isLast = cat == _categories.last;
        return Expanded(
          child: GestureDetector(
            onTap: () =>
                ref.read(transactionFormProvider.notifier).setCategory(cat),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: EdgeInsets.only(right: isLast ? 0 : 8),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.border,
                ),
                boxShadow: isSelected
                    ? [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.25),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  )
                ]
                    : [],
              ),
              child: Column(
                children: [
                  Icon(
                    _icons[cat],
                    size: 22,
                    color: isSelected
                        ? Colors.white
                        : AppColors.textSecondary,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _capitalize(cat),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isSelected
                          ? Colors.white
                          : AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  static String _capitalize(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}

// ══════════════════════════════════════════════════════════════════════════════
//  PERSON SELECTOR
// ══════════════════════════════════════════════════════════════════════════════

class _PersonSelector extends ConsumerWidget {
  const _PersonSelector();

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final category =
        ref.watch(transactionFormProvider).category;

    if (category == "labour") {
      return const _LabourDropdown();
    }

    if (category == "transporter") {
      return const _TransporterDropdown();
    }

    if (category == "supervisor") {
      return const _SupervisorDropdown();
    }

    if (category == "vendor") {
      return const _VendorDropdown();
    }

    return const SizedBox();
  }
}

class _VendorDropdown extends ConsumerWidget {
  const _VendorDropdown({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vendors = ref.watch(vendorProvider);
    final form = ref.watch(transactionFormProvider);

    print("Vendor Listing: $vendors");

    /// Remove Finance Vendor
    final filtered = vendors.where(
          (v) => v.category != "Finance Vendor",
    ).toList();

    for (final v in vendors) {
      print("${v.vendorName} -> ${v.category}");
    }

    print("Filtered Count = ${filtered.length}");

    /// Selected vendor must exist in filtered list
    final Vendor? selectedVendor =
    filtered.any((v) => v.id == form.vendor?.id)
        ? filtered.firstWhere(
          (v) => v.id == form.vendor!.id,
    )
        : null;

    return AppDropdown<Vendor>(
      value: selectedVendor,
      label: "Select Vendor",
      prefixIcon: Icons.store,
      searchHint: "Search vendor...",
      items: filtered,
      itemLabel: (vendor) => vendor.vendorName,
      onChanged: (vendor) {
        if (vendor != null) {
          ref
              .read(transactionFormProvider.notifier)
              .setVendor(vendor);
        }
      },
    );
  }
}


// ── Labour ─────────────────────────────────────────────────────────────────

class _LabourDropdown extends ConsumerWidget {
  const _LabourDropdown();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final labours = ref.watch(labourListProvider);
    final form = ref.watch(transactionFormProvider);

    return labours.when(
      data: (list) => AppDropdown<Labour>(
        value: form.labour,
        label: "Select Labour",
        prefixIcon: Icons.engineering_rounded,
        searchHint: "Search labour...",
        items: list,
        itemLabel: (l) => l.name,
        onChanged: (l) {
          if (l != null) {
            ref.read(transactionFormProvider.notifier).setLabour(l);
          }
        },
      ),
      loading: () => const _FormCard(child: _LoadingRow()),
      error: (_, __) => _FormCard(
        child: const Text("Failed to load labours",
            style: TextStyle(color: AppColors.error)),
      ),
    );
  }
}

// ── Transporter ────────────────────────────────────────────────────────────

class _TransporterDropdown extends ConsumerWidget {
  const _TransporterDropdown();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transporters = ref.watch(transporterListProvider);
    final form = ref.watch(transactionFormProvider);

    return transporters.when(
      data: (list) => AppDropdown<TransporterModel>(
        value: form.transporter,
        label: "Select Transporter",
        prefixIcon: Icons.local_shipping_rounded,
        searchHint: "Search transporter...",
        items: list,
        itemLabel: (t) => t.name,
        onChanged: (t) {
          if (t != null) {
            ref.read(transactionFormProvider.notifier).setTransporter(t);
          }
        },
      ),
      loading: () => const _FormCard(child: _LoadingRow()),
      error: (_, __) => _FormCard(
        child: const Text("Failed to load transporters",
            style: TextStyle(color: AppColors.error)),
      ),
    );
  }
}

// ── Supervisor ─────────────────────────────────────────────────────────────

class _SupervisorDropdown extends ConsumerWidget {
  const _SupervisorDropdown();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final supervisors = ref.watch(supervisorListProvider);
    final form = ref.watch(transactionFormProvider);

    return supervisors.when(
      data: (list) => AppDropdown<SupervisorModel>(
        value: form.supervisor,
        label: "Select Supervisor",
        prefixIcon: Icons.manage_accounts_rounded,
        searchHint: "Search supervisor...",
        items: list,
        itemLabel: (s) => s.fullName,
        onChanged: (s) {
          if (s != null) {
            ref
                .read(transactionFormProvider.notifier)
                .setSupervisor(s);
          }
        },
      ),
      loading: () => const _FormCard(child: _LoadingRow()),
      error: (_, __) => _FormCard(
        child: const Text("Failed to load supervisors",
            style: TextStyle(color: AppColors.error)),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  VEHICLE FIELD
// ══════════════════════════════════════════════════════════════════════════════

class _VehicleField extends ConsumerWidget {
  const _VehicleField();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _FormCard(
      child: TextFormField(
        textCapitalization: TextCapitalization.characters,
        decoration: const InputDecoration(
          border: InputBorder.none,
          hintText: "e.g. PB10XE5R33",
          prefixIcon: Icon(Icons.directions_car_rounded,
              color: AppColors.primary, size: 20),
        ),
        onChanged: (v) => ref
            .read(transactionFormProvider.notifier)
            .setVehicleNumber(v),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  DATE + TIME SELECTOR
// ══════════════════════════════════════════════════════════════════════════════

class _DateTimeSelector extends ConsumerWidget {
  const _DateTimeSelector();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final date = ref.watch(transactionFormProvider).transactionDate;
    final formatted = DateFormat('dd MMM yyyy  •  hh:mm a').format(date);

    return GestureDetector(
      onTap: () async {
        // ── Step 1: Pick date ──────────────────────────────────────────
        final pickedDate = await showDatePicker(
          context: context,
          initialDate: date,
          firstDate: DateTime(2024),
          lastDate: DateTime(2030),
          builder: (ctx, child) => Theme(
            data: Theme.of(ctx).copyWith(
              colorScheme: const ColorScheme.light(
                primary: AppColors.primary,
                onSurface: AppColors.textPrimary,
              ),
            ),
            child: child!,
          ),
        );

        if (pickedDate == null || !context.mounted) return;

        // ── Step 2: Pick time ──────────────────────────────────────────
        final pickedTime = await showTimePicker(
          context: context,
          initialTime: TimeOfDay.fromDateTime(date),
          builder: (ctx, child) => Theme(
            data: Theme.of(ctx).copyWith(
              colorScheme: const ColorScheme.light(
                primary: AppColors.primary,
                onSurface: AppColors.textPrimary,
              ),
            ),
            child: child!,
          ),
        );

        // ── Step 3: Combine date + time ────────────────────────────────
        final combined = DateTime(
          pickedDate.year,
          pickedDate.month,
          pickedDate.day,
          pickedTime?.hour ?? date.hour,
          pickedTime?.minute ?? date.minute,
        );

        ref.read(transactionFormProvider.notifier).setDate(combined);
      },
      child: _FormCard(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Row(
            children: [
              const Icon(Icons.calendar_today_rounded,
                  color: AppColors.primary, size: 20),
              const SizedBox(width: 12),
              Text(
                formatted,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              const Icon(Icons.edit_outlined,
                  size: 16, color: AppColors.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  PAYMENT MODE
// ══════════════════════════════════════════════════════════════════════════════

class _PaymentModeSelector extends ConsumerWidget {
  const _PaymentModeSelector();

  static const _icons = {
    'cash': Icons.payments_rounded,
    'online': Icons.phone_android_rounded,
    'cheque': Icons.article_rounded,
    'upi': Icons.qr_code_rounded,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(transactionFormProvider).paymentMode;

    return Row(
      children: _paymentModes.asMap().entries.map((entry) {
        final mode = entry.value;
        final isLast = entry.key == _paymentModes.length - 1;
        final isSelected = mode == selected;

        return Expanded(
          child: GestureDetector(
            onTap: () => ref
                .read(transactionFormProvider.notifier)
                .setPaymentMode(mode),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              margin: EdgeInsets.only(right: isLast ? 0 : 8),
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary.withOpacity(0.1)
                    : AppColors.surface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.border,
                  width: isSelected ? 1.5 : 1,
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    _icons[mode] ?? Icons.payment,
                    size: 20,
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.textSecondary,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    mode.toUpperCase(),
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  PURPOSES SECTION
// ══════════════════════════════════════════════════════════════════════════════

class _PurposesSection extends ConsumerStatefulWidget {
  const _PurposesSection();

  @override
  ConsumerState<_PurposesSection> createState() => _PurposesSectionState();
}

class _PurposesSectionState extends ConsumerState<_PurposesSection> {
  String _selectedPurpose = _purposes.first;
  final _amountCtrl = TextEditingController();

  @override
  void dispose() {
    _amountCtrl.dispose();
    super.dispose();
  }

  void _addPurpose() {
    final amount = double.tryParse(_amountCtrl.text);
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        _snackBar("Enter a valid amount", isError: true),
      );
      return;
    }

    ref.read(transactionFormProvider.notifier).addPurpose(
      PurposeEntry(purpose: _selectedPurpose, amount: amount),
    );

    setState(() {
      _amountCtrl.clear();
      _selectedPurpose = _purposes.first;
    });
  }

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(transactionFormProvider).purposes;

    return Column(
      children: [
        // ── Add Row ──────────────────────────────────────────────────
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: [
              // Purpose dropdown
              AppDropdown<String>(
                value: _selectedPurpose,
                label: "Purpose",
                searchHint: "Search purpose...",
                items: _purposes,
                itemLabel: (p) => _capitalize(p),
                onChanged: (v) {
                  if (v != null) setState(() => _selectedPurpose = v);
                },
              ),

              const SizedBox(height: 10),

              // Amount + Add button
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _amountCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                          decimal: true),
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: "Amount (₹)",
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                        prefixIcon: Icon(Icons.currency_rupee,
                            size: 18, color: AppColors.primary),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: AppColors.primary, width: 1.5),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    height: 50,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14),
                      ),
                      onPressed: _addPurpose,
                      icon: const Icon(Icons.add, size: 18),
                      label: const Text("Add",
                          style:
                          TextStyle(fontWeight: FontWeight.w600)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 10),

        // ── Added Items ──────────────────────────────────────────────
        ...items.asMap().entries.map(
              (e) => _PurposeRow(entry: e.value, index: e.key),
        ),
      ],
    );
  }

  String _capitalize(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}

// ── Purpose Row ────────────────────────────────────────────────────────────

class _PurposeRow extends ConsumerWidget {
  final PurposeEntry entry;
  final int index;
  const _PurposeRow({required this.entry, required this.index});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.receipt_outlined,
                size: 16, color: AppColors.primary),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              _capitalize(entry.purpose),
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
                fontSize: 14,
              ),
            ),
          ),
          Text(
            "₹${entry.amount.toStringAsFixed(0)}",
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
              fontSize: 15,
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => ref
                .read(transactionFormProvider.notifier)
                .removePurpose(index),
            child: const Icon(Icons.close_rounded,
                size: 18, color: AppColors.error),
          ),
        ],
      ),
    );
  }

  String _capitalize(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}

// ══════════════════════════════════════════════════════════════════════════════
//  REMARK FIELD
// ══════════════════════════════════════════════════════════════════════════════

class _RemarkField extends ConsumerWidget {
  const _RemarkField();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _FormCard(
      child: TextFormField(
        maxLines: 3,
        decoration: const InputDecoration(
          border: InputBorder.none,
          hintText: "Add a remark ",
          prefixIcon: Padding(
            padding: EdgeInsets.only(bottom: 42),
            child: Icon(Icons.notes_rounded,
                color: AppColors.primary, size: 20),
          ),
        ),
        onChanged: (v) =>
            ref.read(transactionFormProvider.notifier).setRemark(v),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  TOTAL SUMMARY CARD
// ══════════════════════════════════════════════════════════════════════════════

class _TotalSummaryCard extends StatelessWidget {
  final double total;
  const _TotalSummaryCard({required this.total});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0D9488), Color(0xFF0F766E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.summarize_rounded,
              color: Colors.white, size: 24),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              "Total Amount",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            "₹ ${total.toStringAsFixed(2)}",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  ERROR BANNER
// ══════════════════════════════════════════════════════════════════════════════

class _ErrorBanner extends StatelessWidget {
  final String error;
  const _ErrorBanner({required this.error});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.error.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.error.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline_rounded,
              color: AppColors.error, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              error,
              style: const TextStyle(
                  color: AppColors.error, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  SUBMIT BUTTON
// ══════════════════════════════════════════════════════════════════════════════

class _SubmitButton extends ConsumerWidget {
  const _SubmitButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final form = ref.watch(transactionFormProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        width: double.infinity,
        height: 54,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: form.canSubmit
                ? AppColors.primary
                : AppColors.textSecondary.withOpacity(0.4),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            elevation: form.canSubmit ? 4 : 0,
            shadowColor: AppColors.primary.withOpacity(0.4),
          ),

          onPressed: form.canSubmit && !form.isLoading
              ? () async {
            final response = await ref
                .read(transactionFormProvider.notifier)
                .submit(SessionManager.userId);

            /// Read latest state AFTER submit()
            final latestForm = ref.read(transactionFormProvider);

            if (response == null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    latestForm.error ?? "Transaction failed",
                  ),
                  backgroundColor: Colors.red,
                  behavior: SnackBarBehavior.floating,
                ),
              );

              return;
            }

            ref.read(transactionFormProvider.notifier).reset();

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => ReceiptScreen(
                  receiptData: response,
                ),
              ),
            );
          }
              : null,

          // onPressed: form.canSubmit && !form.isLoading
          //     ? () async {
          //   // final response = await ref
          //   //     .read(transactionFormProvider.notifier)
          //   //     .submit(_loggedInUserId);
          //
          //   final response = await ref.read(transactionFormProvider.notifier).submit(SessionManager.userId);
          //
          //   // if(response != null){
          //   //
          //   //   Navigator.pushReplacement(
          //   //     context,
          //   //     MaterialPageRoute(
          //   //       builder: (_) => ReceiptScreen(
          //   //         receiptData: response,
          //   //       ),
          //   //     ),
          //   //   );
          //   // }
          //
          //
          //   if (response == null) {
          //     ScaffoldMessenger.of(context).showSnackBar(
          //       SnackBar(
          //         content: Text(form.error ?? "Transaction failed"),
          //         backgroundColor: Colors.red,
          //       ),
          //     );
          //     return;
          //   }
          //
          //   ref.read(transactionFormProvider.notifier).reset();
          //
          //   Navigator.pushReplacement(
          //     context,
          //     MaterialPageRoute(
          //       builder: (_) => ReceiptScreen(
          //         receiptData: response,
          //       ),
          //     ),
          //   );
          //
          //
          //   // if (response != null) {
          //   //
          //   //   ref.read(transactionFormProvider.notifier).reset();
          //   //
          //   //   Navigator.pushReplacement(
          //   //     context,
          //   //     MaterialPageRoute(
          //   //       builder: (_) => ReceiptScreen(
          //   //         receiptData: response,
          //   //       ),
          //   //     ),
          //   //   );
          //   // }
          // }
          //     : null,
          child: form.isLoading ? const SizedBox(
            height: 22,
            width: 22,
            child: CircularProgressIndicator(
              color: Colors.white,
              strokeWidth: 2.5,
            ),
          )
              : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.check_circle_outline_rounded, size: 20),
              SizedBox(width: 8),
              Text(
                "Submit Transaction",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  HELPERS
// ══════════════════════════════════════════════════════════════════════════════

class _LoadingRow extends StatelessWidget {
  const _LoadingRow();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(12),
      child: Center(
        child: SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}

SnackBar _snackBar(String msg, {bool isError = false}) => SnackBar(
  content: Text(msg,
      style: const TextStyle(fontWeight: FontWeight.w500)),
  backgroundColor: isError ? AppColors.error : AppColors.success,
  behavior: SnackBarBehavior.floating,
  shape:
  RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
  margin: const EdgeInsets.all(12),
);


class _LabourStallDropdown extends ConsumerStatefulWidget {
  const _LabourStallDropdown();

  @override
  ConsumerState<_LabourStallDropdown> createState() =>
      _LabourStallDropdownState();
}

class _LabourStallDropdownState
    extends ConsumerState<_LabourStallDropdown> {

  String? _lastLabourId;
  String? _lastExhibitionId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    Future.microtask(_loadStallsIfNeeded);
  }

  void _loadStallsIfNeeded() {
    if (!mounted) return;

    final form = ref.read(transactionFormProvider);

    final labourId = form.labour?.id;
    final exhibitionId = form.exhibition?.id;

    if (labourId == null || exhibitionId == null) {
      return;
    }

    // Prevent unnecessary repeated API calls
    if (_lastLabourId == labourId &&
        _lastExhibitionId == exhibitionId) {
      return;
    }

    _lastLabourId = labourId;
    _lastExhibitionId = exhibitionId;

    debugPrint("========== LOAD LABOUR STALLS ==========");
    debugPrint("LABOUR ID      : $labourId");
    debugPrint("EXHIBITION ID  : $exhibitionId");
    debugPrint("========================================");

    ref.read(labourStallProvider.notifier).load(labourId, exhibitionId,
    );
  }

  @override
  Widget build(BuildContext context) {
    final form = ref.watch(transactionFormProvider);

    final stallsAsync = ref.watch(labourStallProvider);

    // If labour/exhibition changed while this widget
    // is still mounted, load the new stalls.
    final labourId = form.labour?.id;
    final exhibitionId = form.exhibition?.id;

    if (labourId != null &&
        exhibitionId != null &&
        (_lastLabourId != labourId ||
            _lastExhibitionId != exhibitionId)) {

      Future.microtask(_loadStallsIfNeeded);
    }

    return stallsAsync.when(
      loading: () {
        return const Padding(
          padding: EdgeInsets.symmetric(
            vertical: 14,
          ),
          child: Row(
            children: [
              SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                ),
              ),

              SizedBox(width: 12),

              Text(
                "Loading stalls...",
              ),
            ],
          ),
        );
      },

      error: (error, stackTrace) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.red.withOpacity(0.06),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.red.withOpacity(0.20),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Unable to load stalls",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.red,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                error.toString(),
                style: const TextStyle(
                  fontSize: 12,
                ),
              ),

              const SizedBox(height: 8),

              TextButton.icon(
                onPressed: () {
                  final labourId = form.labour?.id;
                  final exhibitionId = form.exhibition?.id;

                  if (labourId == null ||
                      exhibitionId == null) {
                    return;
                  }

                  ref.read(labourStallProvider.notifier,).load(labourId, exhibitionId,);
                },
                icon: const Icon(
                  Icons.refresh_rounded,
                ),
                label: const Text(
                  "Retry",
                ),
              ),
            ],
          ),
        );
      },

      data: (stalls) {
        if (stalls.isEmpty) {
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.06),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.orange.withOpacity(0.20),
              ),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  color: Colors.orange,
                ),

                SizedBox(width: 10),

                Expanded(
                  child: Text(
                    "No stalls found for this labour in the selected exhibition.",
                  ),
                ),
              ],
            ),
          );
        }

        // Make sure selected stall still exists
        // in the currently loaded list.
        LabourStall? selectedStall;

        if (form.stall != null) {
          for (final stall in stalls) {
            if (stall.id == form.stall!.id) {
              selectedStall = stall;
              break;
            }
          }
        }

        return AppDropdown<LabourStall>(
          value: selectedStall,

          label: "Select Stall",
          prefixIcon: Icons.storefront_outlined,
          searchHint: "Search stall...",

          items: stalls,
          itemLabel: (stall) => "${stall.stallNo} — ${stall.stallName}",

          onChanged: (stall) {
            if (stall == null) return;

            debugPrint(
              "SELECTED STALL ID => ${stall.id}",
            );

            debugPrint(
              "SELECTED STALL => ${stall.stallNo} ${stall.stallName}",
            );

            ref
                .read(
              transactionFormProvider.notifier,
            )
                .setStall(stall);
          },
        );
      },
    );
  }
}