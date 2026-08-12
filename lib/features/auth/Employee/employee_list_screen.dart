// ─── lib/features/auth/view/employee_list_screen.dart ───

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sem_group_new/features/auth/Employee/create_employee_screen.dart';
import 'package:sem_group_new/features/auth/Employee/employee_detail_screen.dart';
import 'package:sem_group_new/features/auth/Employee/employee_model.dart';
import 'package:sem_group_new/features/auth/Employee/employee_provider.dart';
import 'package:sem_group_new/theme/app_colors.dart';

// class EmployeeListScreen extends ConsumerWidget {

class EmployeeListScreen extends ConsumerStatefulWidget {
  const EmployeeListScreen({super.key});

  @override
  ConsumerState<EmployeeListScreen> createState() =>
      _EmployeeListScreenState();
}

class _EmployeeListScreenState
    extends ConsumerState<EmployeeListScreen> {

//  const EmployeeListScreen({super.key});

  @override
  Widget build(BuildContext context,) {
    final state = ref.watch(employeeListProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: RefreshIndicator(
        onRefresh: () => ref.read(employeeListProvider.notifier).load(),
        child: CustomScrollView(
        slivers: [
          // ── APP BAR ──────────────────────────────────────────────
          SliverAppBar(
            expandedHeight: 140,
            pinned: true,
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            elevation: 0,
            actions: [
              IconButton(
                onPressed: () =>
                    ref.read(employeeListProvider.notifier).load(),
                icon: const Icon(Icons.refresh_rounded, color: Colors.white),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 20, bottom: 14),
              title: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Employees",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.2,
                    ),
                  ),
                  state.whenOrNull(
                    data: (list) => Text(
                      "${list.length} registered",
                      style: TextStyle(
                          color: Colors.white.withOpacity(0.75),
                          fontSize: 11),
                    ),
                  ) ??
                      const SizedBox.shrink(),
                ],
              ),
              background: _AppBarBg(),
            ),
          ),

          // ── BODY ─────────────────────────────────────────────────
          state.when(
            loading: () => const SliverFillRemaining(
              child: _Loader(message: "Fetching employees..."),
            ),
            error: (e, _) => SliverFillRemaining(
              child: _ErrorView(
                message: e.toString(),
                onRetry: () =>
                    ref.read(employeeListProvider.notifier).load(),
              ),
            ),
            data: (list) {
              if (list.isEmpty) {
                return const SliverFillRemaining(child: _EmptyView());
              }
              return SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                        (ctx, i) => _EmployeeCard(
                      employee: list[i],
                      index: i,
                      onTap: () => Navigator.push(
                        ctx,
                        MaterialPageRoute(
                          builder: (_) =>
                              EmployeeDetailScreen(employee: list[i]),
                        ),
                      ).then((updated) {
                        if (updated is Employee) {
                          ref
                              .read(employeeListProvider.notifier)
                              .updateEmployee(updated);
                        }
                      }),
                    ),
                    childCount: list.length,
                  ),
                ),
              );
            },
          ),
        ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
              builder: (_) => const CreateEmployeeScreen()),
        ).then((emp) {
          if (emp is Employee) {
            ref.read(employeeListProvider.notifier).addEmployee(emp);
          }
        }),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.person_add_rounded),
        label: const Text("Add Employee",
            style: TextStyle(fontWeight: FontWeight.w700)),
      ),
    );
  }
}

// ── Employee Card ──────────────────────────────────────────────────────────

class _EmployeeCard extends StatelessWidget {
  final Employee employee;
  final int index;
  final VoidCallback onTap;

  const _EmployeeCard({
    required this.employee,
    required this.index,
    required this.onTap,
  });

  static const _accents = [
    Color(0xFF0D9488), Color(0xFF0891B2), Color(0xFF7C3AED),
    Color(0xFFDB2777), Color(0xFFD97706), Color(0xFF059669),
  ];

  Color get _accent => _accents[index % _accents.length];

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: _accent.withOpacity(0.07),
              blurRadius: 14,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: IntrinsicHeight(
            child: Row(
              children: [
                // Accent bar
                Container(width: 4, color: _accent),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        // Avatar
                        _Avatar(employee: employee, accent: _accent),
                        const SizedBox(width: 14),

                        // Info
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      employee.name,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                  ),
                                  _StatusBadge(isActive: employee.isActive),
                                ],
                              ),
                              const SizedBox(height: 3),
                              _InfoRow(
                                  icon: Icons.business_rounded,
                                  text: employee.company),
                              const SizedBox(height: 2),
                              _InfoRow(
                                  icon: Icons.phone_rounded,
                                  text: employee.phone),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  _Chip(
                                    label: employee.gender.capitalize(),
                                    color: _accent,
                                  ),
                                  const SizedBox(width: 6),
                                  _Chip(
                                    label: DateFormat('MMM yyyy')
                                        .format(employee.joiningDate),
                                    color: const Color(0xFF0891B2),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // Salary
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "₹${NumberFormat('#,##,###').format(employee.currentSalary)}",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: _accent,
                              ),
                            ),
                            Text(
                              "/month",
                              style: TextStyle(
                                fontSize: 9,
                                color: _accent.withOpacity(0.7),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Icon(Icons.chevron_right_rounded,
                                color: _accent.withOpacity(0.4), size: 20),
                          ],
                        ),
                      ],
                    ),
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

class _Avatar extends StatelessWidget {
  final Employee employee;
  final Color accent;
  const _Avatar({required this.employee, required this.accent});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 54,
      height: 54,
      decoration: BoxDecoration(
        color: accent.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        image: employee.hasPhoto
            ? DecorationImage(
            image: NetworkImage(employee.photo), fit: BoxFit.cover)
            : null,
      ),
      child: employee.hasPhoto
          ? null
          : Center(
        child: Text(
          employee.initials,
          style: TextStyle(
            color: accent,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final bool isActive;
  const _StatusBadge({required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.success.withOpacity(0.1)
            : AppColors.error.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 5,
            height: 5,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isActive ? AppColors.success : AppColors.error,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            isActive ? "Active" : "Inactive",
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: isActive ? AppColors.success : AppColors.error,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 11, color: AppColors.textSecondary),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
                fontSize: 12, color: AppColors.textSecondary),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final Color color;
  const _Chip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
            fontSize: 10, fontWeight: FontWeight.w600, color: color),
      ),
    );
  }
}

// ── App Bar Background ─────────────────────────────────────────────────────

class _AppBarBg extends StatelessWidget {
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
          right: 16, bottom: 10,
          child: Icon(Icons.people_rounded,
              size: 64, color: Colors.white.withOpacity(0.10)),
        ),
      ],
    );
  }
}

// ── Empty / Error / Loader ─────────────────────────────────────────────────

class _Loader extends StatelessWidget {
  final String message;
  const _Loader({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            width: 38, height: 38,
            child: CircularProgressIndicator(
                color: AppColors.primary, strokeWidth: 3),
          ),
          const SizedBox(height: 14),
          Text(message,
              style: const TextStyle(
                  color: AppColors.textSecondary, fontSize: 13)),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorView({required this.message, required this.onRetry});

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
              child: const Icon(Icons.wifi_off_rounded,
                  size: 40, color: AppColors.error),
            ),
            const SizedBox(height: 16),
            const Text("Something went wrong",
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

class _EmptyView extends StatelessWidget {
  const _EmptyView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.07),
                shape: BoxShape.circle),
            child: const Icon(Icons.people_outline_rounded,
                size: 52, color: AppColors.primary),
          ),
          const SizedBox(height: 20),
          const Text("No employees yet",
              style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary)),
          const SizedBox(height: 6),
          const Text("Tap + to add your first employee",
              style: TextStyle(
                  fontSize: 13, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

extension on String {
  String capitalize() =>
      isEmpty ? this : this[0].toUpperCase() + substring(1);
}