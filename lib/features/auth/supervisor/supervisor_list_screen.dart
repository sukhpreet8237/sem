import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/RoleBasedPermission/SessionManager.dart';
import 'package:sem_group_new/features/auth/supervisor/supervisor_exhibition_screen.dart';
import 'package:sem_group_new/features/auth/supervisor/supervisor_modal.dart';
import 'package:sem_group_new/features/auth/supervisor/supervisor_viewmodal.dart';
import 'package:sem_group_new/features/auth/supervisor/create_supervisor_screen.dart';
import 'package:sem_group_new/features/auth/supervisor/supervisordetailscreen.dart';
import 'package:sem_group_new/theme/app_colors.dart';

class SupervisorListScreen extends ConsumerWidget {
  const SupervisorListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final supervisorsAsync = ref.watch(supervisorListProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: RefreshIndicator(
        onRefresh: () => ref.read(supervisorListProvider.notifier).load(),
        child: CustomScrollView(
        slivers: [
          // ── APP BAR ───────────────────────────────────────────────
          SliverAppBar(
            expandedHeight: 130,
            pinned: true,
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 20, bottom: 14),
              title: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Supervisors",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.2,
                    ),
                  ),
                  supervisorsAsync.when(
                    data: (list) => Text(
                      "${list.length} registered",
                      style: TextStyle(
                          color: Colors.white.withOpacity(0.75),
                          fontSize: 11,
                          fontWeight: FontWeight.w400),
                    ),
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                  ),
                ],
              ),
              background: Stack(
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
                        color: Colors.white.withOpacity(0.06),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 40, top: 30,
                    child: Container(
                      width: 80, height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.06),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 20, bottom: 10,
                    child: Icon(Icons.manage_accounts_rounded,
                        size: 64, color: Colors.white.withOpacity(0.10)),
                  ),
                ],
              ),
            ),
            actions: [
              IconButton(
                onPressed: () =>
                    ref.read(supervisorListProvider.notifier).load(),
                icon: const Icon(Icons.refresh_rounded, color: Colors.white),
                tooltip: "Refresh",
              ),
            ],
          ),

          // ── BODY ──────────────────────────────────────────────────
          supervisorsAsync.when(
            loading: () =>
            const SliverFillRemaining(child: _LoadingView()),

            error: (e, _) => SliverFillRemaining(
              child: _ErrorView(
                message: e.toString(),
                onRetry: () =>
                    ref.read(supervisorListProvider.notifier).load(),
              ),
            ),

            // data: (list) {
            //   if (list.isEmpty) {
            //     return const SliverFillRemaining(
            //       child: _EmptyView(),
            //     );
            //   }
            //
            //   return SliverPadding(
            //     padding: const EdgeInsets.fromLTRB(
            //       16,
            //       16,
            //       16,
            //       100,
            //     ),
            //     sliver: SliverList(
            //       delegate: SliverChildBuilderDelegate(
            //             (ctx, i) => _SupervisorCard(
            //           supervisor: list[i],
            //           index: i,
            //           onTap: () {
            //             Navigator.push(
            //               ctx,
            //               MaterialPageRoute(
            //                 builder: (_) =>SupervisorDetailScreen(
            //                   supervisor: list[i],
            //                 ),
            //               ),
            //             );
            //           },
            //         ),
            //         childCount: list.length,
            //       ),
            //     ),
            //   );
            // },

              data: (list) {
                final role = SessionManager.role;
                final userId = SessionManager.userId;

                final visibleList = role == "admin"
                    ? list
                    : list.where((e) => e.id == userId).toList();

                if (visibleList.isEmpty) {
                  return const SliverFillRemaining(
                    child: _EmptyView(),
                  );
                }

                return SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                          (ctx, i) => _SupervisorCard(
                        supervisor: visibleList[i],
                        index: i,
                        onTap: () {
                          Navigator.push(
                            ctx,
                            MaterialPageRoute(
                              builder: (_) => SupervisorDetailScreen(
                                supervisor: visibleList[i],
                              ),
                            ),
                          );
                        },
                      ),
                      childCount: visibleList.length,
                    ),
                  ),
                );
              }

          ),
        ],
        ),
      ),
      // floatingActionButton: FloatingActionButton.extended(
      //   onPressed: () => Navigator.push(
      //     context,
      //     MaterialPageRoute(
      //         builder: (_) => const CreateSupervisorScreen()),
      //   ),
      //   backgroundColor: AppColors.primary,
      //   foregroundColor: Colors.white,
      //   elevation: 6,
      //   icon: const Icon(Icons.person_add_rounded),
      //   label: const Text("Add Supervisor",
      //       style: TextStyle(fontWeight: FontWeight.w700)),
      // ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  SUPERVISOR CARD
// ══════════════════════════════════════════════════════════════════════════════

class _SupervisorCard extends StatelessWidget {
  final SupervisorModel supervisor;
  final int index;
  final VoidCallback onTap;

  const _SupervisorCard({
    required this.supervisor,
    required this.index,
    required this.onTap,
  });

  static const colors = [
    Color(0xFF0D9488),
    Color(0xFF0891B2),
    Color(0xFF7C3AED),
  ];

  Color get accent => colors[index % colors.length];

  String get initials {
    final parts = supervisor.fullName.split(" ");

    if (parts.length > 1) {
      return "${parts.first[0]}${parts.last[0]}"
          .toUpperCase();
    }

    return supervisor.fullName[0].toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor:
                  accent.withOpacity(.12),
                  child: Text(
                    initials,
                    style: TextStyle(
                      color: accent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        supervisor.fullName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        supervisor.mobileNumber,
                        style: const TextStyle(
                          color:
                          AppColors.textSecondary,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        "${supervisor.city}, ${supervisor.state}",
                        style: const TextStyle(
                          color:
                          AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: supervisor.isApproved
                        ? Colors.green
                        .withOpacity(.1)
                        : Colors.orange
                        .withOpacity(.1),
                    borderRadius:
                    BorderRadius.circular(20),
                  ),
                  child: Text(
                    supervisor.isApproved
                        ? "Approved"
                        : "Pending",
                    style: TextStyle(
                      color: supervisor.isApproved
                          ? Colors.green
                          : Colors.orange,
                      fontWeight:
                      FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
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
        Icon(icon, size: 12, color: AppColors.textSecondary),
        const SizedBox(width: 4),
        Expanded(
          child: Text(text,
              style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w400),
              overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final Color color;

  const _Badge({
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            width: 40, height: 40,
            child: CircularProgressIndicator(
                color: AppColors.primary, strokeWidth: 3),
          ),
          const SizedBox(height: 16),
          const Text("Loading supervisors...",
              style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500)),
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
                shape: BoxShape.circle,
              ),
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
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.manage_accounts_outlined,
                size: 52, color: AppColors.primary),
          ),
          const SizedBox(height: 20),
          const Text("No supervisors yet",
              style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary)),
          const SizedBox(height: 6),
          const Text(
            "Tap the button below to add\nyour first supervisor",
            style: TextStyle(
                fontSize: 13, color: AppColors.textSecondary, height: 1.5),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}









// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/supervisor/supervisor_exhibition_screen.dart';
// import 'package:sem_group_new/features/auth/supervisor/supervisor_modal.dart';
// import 'package:sem_group_new/features/auth/supervisor/supervisor_viewmodal.dart';
// import 'package:sem_group_new/features/auth/supervisor/create_supervisor_screen.dart';
// import 'package:sem_group_new/theme/app_colors.dart';
//
// class SupervisorListScreen extends ConsumerWidget {
//   const SupervisorListScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final supervisorsAsync = ref.watch(supervisorListProvider);
//
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       body: CustomScrollView(
//         slivers: [
//           // ── APP BAR ───────────────────────────────────────────────
//           SliverAppBar(
//             expandedHeight: 130,
//             pinned: true,
//             backgroundColor: AppColors.primary,
//             foregroundColor: Colors.white,
//             elevation: 0,
//             flexibleSpace: FlexibleSpaceBar(
//               titlePadding: const EdgeInsets.only(left: 20, bottom: 14),
//               title: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     "Supervisors",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.w800,
//                       letterSpacing: 0.2,
//                     ),
//                   ),
//                   supervisorsAsync.when(
//                     data: (list) => Text(
//                       "${list.length} registered",
//                       style: TextStyle(
//                           color: Colors.white.withOpacity(0.75),
//                           fontSize: 11,
//                           fontWeight: FontWeight.w400),
//                     ),
//                     loading: () => const SizedBox.shrink(),
//                     error: (_, __) => const SizedBox.shrink(),
//                   ),
//                 ],
//               ),
//               background: Stack(
//                 fit: StackFit.expand,
//                 children: [
//                   Container(
//                     decoration: const BoxDecoration(
//                       gradient: LinearGradient(
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                         colors: [Color(0xFF0D9488), Color(0xFF0F766E)],
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     right: -30, top: -20,
//                     child: Container(
//                       width: 160, height: 160,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.white.withOpacity(0.06),
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     right: 40, top: 30,
//                     child: Container(
//                       width: 80, height: 80,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.white.withOpacity(0.06),
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     right: 20, bottom: 10,
//                     child: Icon(Icons.manage_accounts_rounded,
//                         size: 64, color: Colors.white.withOpacity(0.10)),
//                   ),
//                 ],
//               ),
//             ),
//             actions: [
//               IconButton(
//                 onPressed: () =>
//                     ref.read(supervisorListProvider.notifier).load(),
//                 icon: const Icon(Icons.refresh_rounded, color: Colors.white),
//                 tooltip: "Refresh",
//               ),
//             ],
//           ),
//
//           // ── BODY ──────────────────────────────────────────────────
//           supervisorsAsync.when(
//             loading: () =>
//             const SliverFillRemaining(child: _LoadingView()),
//             error: (e, _) => SliverFillRemaining(
//               child: _ErrorView(
//                 message: e.toString(),
//                 onRetry: () =>
//                     ref.read(supervisorListProvider.notifier).load(),
//               ),
//             ),
//             data: (list) {
//               if (list.isEmpty) {
//                 return const SliverFillRemaining(child: _EmptyView());
//               }
//               return SliverPadding(
//                 padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
//                 sliver: SliverList(
//                   delegate: SliverChildBuilderDelegate(
//                         (ctx, i) => _SupervisorCard(
//                       supervisor: list[i],
//                       index: i,
//                       onTap: () => Navigator.push(
//                         ctx,
//                         MaterialPageRoute(
//                           builder: (_) => SupervisorExhibitionsScreen(
//                             supervisor: list[i],
//                           ),
//                         ),
//                       ),
//                     ),
//                     childCount: list.length,
//                   ),
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () => Navigator.push(
//           context,
//           MaterialPageRoute(
//               builder: (_) => const CreateSupervisorScreen()),
//         ),
//         backgroundColor: AppColors.primary,
//         foregroundColor: Colors.white,
//         elevation: 6,
//         icon: const Icon(Icons.person_add_rounded),
//         label: const Text("Add Supervisor",
//             style: TextStyle(fontWeight: FontWeight.w700)),
//       ),
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  SUPERVISOR CARD
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _SupervisorCard extends StatelessWidget {
//   final SupervisorModel supervisor;
//   final int index;
//   final VoidCallback onTap;
//
//   const _SupervisorCard({
//     required this.supervisor,
//     required this.index,
//     required this.onTap,
//   });
//
//   static const _accentColors = [
//     Color(0xFF0D9488), Color(0xFF0891B2), Color(0xFF7C3AED),
//     Color(0xFFDB2777), Color(0xFFD97706), Color(0xFF059669),
//   ];
//
//   Color get _accent => _accentColors[index % _accentColors.length];
//
//   String get _initials {
//     final parts = supervisor.name.trim().split(' ');
//     if (parts.length >= 2) {
//       return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
//     }
//     return supervisor.name.isNotEmpty
//         ? supervisor.name[0].toUpperCase()
//         : 'S';
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 12),
//         decoration: BoxDecoration(
//           color: AppColors.surface,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: AppColors.border, width: 1),
//           boxShadow: [
//             BoxShadow(
//               color: _accent.withOpacity(0.06),
//               blurRadius: 12,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(16),
//           child: IntrinsicHeight(
//             child: Row(
//               children: [
//                 // Accent bar
//                 Container(width: 4, color: _accent),
//
//                 Expanded(
//                   child: Padding(
//                     padding: const EdgeInsets.all(14),
//                     child: Row(
//                       children: [
//                         // Avatar
//                         Container(
//                           width: 52, height: 52,
//                           decoration: BoxDecoration(
//                             color: _accent.withOpacity(0.1),
//                             borderRadius: BorderRadius.circular(14),
//                           ),
//                           child: Center(
//                             child: Text(
//                               _initials,
//                               style: TextStyle(
//                                 color: _accent,
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.w800,
//                               ),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 14),
//
//                         // Info
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 supervisor.name,
//                                 style: const TextStyle(
//                                   fontSize: 15,
//                                   fontWeight: FontWeight.w700,
//                                   color: AppColors.textPrimary,
//                                 ),
//                               ),
//                               const SizedBox(height: 4),
//                               _InfoRow(icon: Icons.phone_outlined,
//                                   text: supervisor.phone),
//                               const SizedBox(height: 2),
//                               _InfoRow(icon: Icons.email_outlined,
//                                   text: supervisor.email),
//                               const SizedBox(height: 2),
//                               _InfoRow(icon: Icons.location_on_outlined,
//                                   text: supervisor.address),
//                               const SizedBox(height: 6),
//                               Row(
//                                 children: [
//                                   _Badge(
//                                     label: "${supervisor.exhibitions.length} Exhibitions",
//                                     color: AppColors.primary,
//                                   ),
//                                   const SizedBox(width: 6),
//                                   _Badge(
//                                     label: "${supervisor.transactions.length} Txns",
//                                     color: const Color(0xFF0891B2),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//
//                         // Total + chevron
//                         Column(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           crossAxisAlignment: CrossAxisAlignment.end,
//                           children: [
//                             Icon(Icons.chevron_right_rounded,
//                                 color: _accent.withOpacity(0.5), size: 20),
//                             Container(
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 8, vertical: 5),
//                               decoration: BoxDecoration(
//                                 color: supervisor.overallTotal > 0
//                                     ? AppColors.primary.withOpacity(0.1)
//                                     : Colors.grey.withOpacity(0.08),
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               child: Column(
//                                 children: [
//                                   Text(
//                                     "₹${supervisor.overallTotal}",
//                                     style: TextStyle(
//                                       fontSize: 13,
//                                       fontWeight: FontWeight.w800,
//                                       color: supervisor.overallTotal > 0
//                                           ? AppColors.primary
//                                           : AppColors.textSecondary,
//                                     ),
//                                   ),
//                                   Text(
//                                     "total",
//                                     style: TextStyle(
//                                       fontSize: 9,
//                                       fontWeight: FontWeight.w500,
//                                       color: supervisor.overallTotal > 0
//                                           ? AppColors.primary
//                                           : AppColors.textSecondary,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class _InfoRow extends StatelessWidget {
//   final IconData icon;
//   final String text;
//   const _InfoRow({required this.icon, required this.text});
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Icon(icon, size: 12, color: AppColors.textSecondary),
//         const SizedBox(width: 4),
//         Expanded(
//           child: Text(text,
//               style: const TextStyle(
//                   fontSize: 12,
//                   color: AppColors.textSecondary,
//                   fontWeight: FontWeight.w400),
//               overflow: TextOverflow.ellipsis),
//         ),
//       ],
//     );
//   }
// }
//
// class _Badge extends StatelessWidget {
//   final String label;
//   final Color color;
//   const _Badge({required this.label, required this.color});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(6),
//       ),
//       child: Text(label,
//           style: TextStyle(
//               fontSize: 10, fontWeight: FontWeight.w600, color: color)),
//     );
//   }
// }
//
// class _LoadingView extends StatelessWidget {
//   const _LoadingView();
//
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const SizedBox(
//             width: 40, height: 40,
//             child: CircularProgressIndicator(
//                 color: AppColors.primary, strokeWidth: 3),
//           ),
//           const SizedBox(height: 16),
//           const Text("Loading supervisors...",
//               style: TextStyle(
//                   color: AppColors.textSecondary,
//                   fontSize: 14,
//                   fontWeight: FontWeight.w500)),
//         ],
//       ),
//     );
//   }
// }
//
// class _ErrorView extends StatelessWidget {
//   final String message;
//   final VoidCallback onRetry;
//   const _ErrorView({required this.message, required this.onRetry});
//
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(32),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: AppColors.error.withOpacity(0.08),
//                 shape: BoxShape.circle,
//               ),
//               child: const Icon(Icons.wifi_off_rounded,
//                   size: 40, color: AppColors.error),
//             ),
//             const SizedBox(height: 16),
//             const Text("Something went wrong",
//                 style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w700,
//                     color: AppColors.textPrimary)),
//             const SizedBox(height: 6),
//             Text(message,
//                 style: const TextStyle(
//                     fontSize: 12, color: AppColors.textSecondary),
//                 textAlign: TextAlign.center),
//             const SizedBox(height: 20),
//             ElevatedButton.icon(
//               onPressed: onRetry,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: AppColors.primary,
//                 foregroundColor: Colors.white,
//                 shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12)),
//               ),
//               icon: const Icon(Icons.refresh_rounded, size: 18),
//               label: const Text("Try Again",
//                   style: TextStyle(fontWeight: FontWeight.w600)),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class _EmptyView extends StatelessWidget {
//   const _EmptyView();
//
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(24),
//             decoration: BoxDecoration(
//               color: AppColors.primary.withOpacity(0.07),
//               shape: BoxShape.circle,
//             ),
//             child: const Icon(Icons.manage_accounts_outlined,
//                 size: 52, color: AppColors.primary),
//           ),
//           const SizedBox(height: 20),
//           const Text("No supervisors yet",
//               style: TextStyle(
//                   fontSize: 17,
//                   fontWeight: FontWeight.w700,
//                   color: AppColors.textPrimary)),
//           const SizedBox(height: 6),
//           const Text(
//             "Tap the button below to add\nyour first supervisor",
//             style: TextStyle(
//                 fontSize: 13, color: AppColors.textSecondary, height: 1.5),
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     );
//   }
// }