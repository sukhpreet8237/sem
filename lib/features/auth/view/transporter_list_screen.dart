// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/viewmodel/transporter_viewmodel.dart';
// import 'package:sem_group_new/shared/widgets/addEdittransportform.dart';
// import 'transporter_detail_screen.dart';
//
// class TransporterListScreen extends ConsumerStatefulWidget {
//   const TransporterListScreen({super.key});
//
//   @override
//   ConsumerState createState() => _TransporterListScreenState();
// }
//
// class _TransporterListScreenState
//     extends ConsumerState<TransporterListScreen> {
//
//   String search = '';
//
//   @override
//   Widget build(BuildContext context) {
//     final state = ref.watch(transporterListProvider);
//
//     return Scaffold(
//       appBar: AppBar(title: const Text('Transporters')),
//       floatingActionButton: FloatingActionButton(
//         child: const Icon(Icons.add),
//         onPressed: () {
//           Navigator.push(context,
//               MaterialPageRoute(builder: (_) => const TransporterFormScreen()));
//         },
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(8),
//             child: TextField(
//               decoration: const InputDecoration(
//                 prefixIcon: Icon(Icons.search),
//                 hintText: 'Search transporter...',
//                 border: OutlineInputBorder(),
//               ),
//               onChanged: (v) => setState(() => search = v),
//             ),
//           ),
//           Expanded(
//             child: state.when(
//               loading: () =>
//               const Center(child: CircularProgressIndicator()),
//               error: (e, _) => Center(child: Text(e.toString())),
//               data: (list) {
//                 final filtered = list.where((e) =>
//                 e.name.toLowerCase().contains(search.toLowerCase()) ||
//                     e.phone.contains(search)).toList();
//
//                 return ListView.builder(
//                   itemCount: filtered.length,
//                   itemBuilder: (_, i) {
//                     final t = filtered[i];
//                     return ListTile(
//                       title: Text(t.name),
//                       subtitle: Text(t.phone),
//                       trailing: const Icon(Icons.arrow_forward_ios),
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) =>
//                                 TransporterDetailScreen(transporter: t),
//                           ),
//                         );
//                       },
//                     );
//                   },
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }







// ─── lib/features/auth/transporter/transporter_list_screen.dart ───

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/transporter_model.dart';
import 'package:sem_group_new/features/auth/view/transporter_exhibition_screen.dart';
import 'package:sem_group_new/features/auth/viewmodel/transporter_viewmodel.dart';
import 'package:sem_group_new/shared/widgets/addEdittransportform.dart';
import 'package:sem_group_new/theme/app_colors.dart';

class TransporterListScreen extends ConsumerStatefulWidget {
  const TransporterListScreen({super.key});

  @override
  ConsumerState<TransporterListScreen> createState() =>
      _TransporterListScreenState();
}

class _TransporterListScreenState extends ConsumerState<TransporterListScreen> {
  String _search = '';
  final _searchCtrl = TextEditingController();

  Future<void> _refresh() async {
    await ref.read(transporterListProvider.notifier).load();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(transporterListProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: RefreshIndicator(
        onRefresh: _refresh,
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
                      "Transporters",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2,
                      ),
                    ),
                    state.when(
                      data: (list) => Text(
                        "${list.length} registered",
                        style: TextStyle(
                            color: Colors.white.withOpacity(0.75),
                            fontSize: 11),
                      ),
                      loading: () => const SizedBox.shrink(),
                      error: (_, __) => const SizedBox.shrink(),
                    ),
                  ],
                ),
                background: _AppBarBackground(
                  icon: Icons.local_shipping_rounded,
                ),
              ),
              actions: [
                IconButton(
                  onPressed: () =>
                      ref.read(transporterListProvider.notifier).load(),
                  icon:
                  const Icon(Icons.refresh_rounded, color: Colors.white),
                ),
              ],
            ),

            // ── SEARCH BAR ────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                child: _SearchBar(
                  controller: _searchCtrl,
                  onChanged: (v) => setState(() => _search = v),
                ),
              ),
            ),

            // ── BODY ──────────────────────────────────────────────────
            state.when(
              loading: () => const SliverFillRemaining(
                child: _CenteredLoader(message: "Loading transporters..."),
              ),
              error: (e, _) => SliverFillRemaining(
                child: _ErrorView(
                  message: e.toString(),
                  onRetry: () =>
                      ref.read(transporterListProvider.notifier).load(),
                ),
              ),
              data: (list) {
                final filtered = _search.isEmpty
                    ? list
                    : list
                    .where((t) =>
                t.name
                    .toLowerCase()
                    .contains(_search.toLowerCase()) ||
                    t.phone.contains(_search) ||
                    t.city
                        .toLowerCase()
                        .contains(_search.toLowerCase()))
                    .toList();

                if (filtered.isEmpty) {
                  return SliverFillRemaining(
                    child: _EmptyView(
                      icon: Icons.local_shipping_outlined,
                      title: _search.isEmpty
                          ? "No transporters yet"
                          : "No results for '$_search'",
                      subtitle: _search.isEmpty
                          ? "Tap + to add your first transporter"
                          : "Try a different search term",
                    ),
                  );
                }

                return SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                          (ctx, i) => _TransporterCard(
                        transporter: filtered[i],
                        index: i,
                            onTap: () async {
                              await Navigator.push(
                                ctx,
                                MaterialPageRoute(
                                  builder: (_) => TransporterExhibitionsScreen(
                                    transporter: filtered[i],
                                  ),
                                ),
                              );

                              await _refresh();
                            },

                        // onTap: () => Navigator.push(
                        //   ctx,
                        //   MaterialPageRoute(
                        //     builder: (_) => TransporterExhibitionsScreen(
                        //       transporter: filtered[i],
                        //     ),
                        //   ),
                        // ),

                            onEdit: () async {
                              await Navigator.push(
                                ctx,
                                MaterialPageRoute(
                                  builder: (_) => TransporterFormScreen(
                                    transporter: filtered[i],
                                  ),
                                ),
                              );

                              await _refresh();
                            },

                        // onEdit: () => Navigator.push(
                        //   ctx,
                        //   MaterialPageRoute(
                        //     builder: (_) => TransporterFormScreen(
                        //         transporter: filtered[i]),
                        //   ),
                        // ),
                        onDelete: () => ref
                            .read(transporterListProvider.notifier)
                            .delete(filtered[i].id),
                      ),
                      childCount: filtered.length,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(

        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const TransporterFormScreen(),
            ),
          );

          await _refresh();
        },

        // onPressed: () => Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //       builder: (_) => const TransporterFormScreen()),
        // ),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text("Add Transporter",
            style: TextStyle(fontWeight: FontWeight.w700)),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  SEARCH BAR
// ══════════════════════════════════════════════════════════════════════════════

class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const _SearchBar(
      {required this.controller, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        onChanged: onChanged,
        style: const TextStyle(
            fontSize: 14, color: AppColors.textPrimary),
        decoration: InputDecoration(
          hintText: "Search by name, phone or city...",
          hintStyle: TextStyle(
              color: AppColors.textSecondary.withOpacity(0.6),
              fontSize: 13),
          prefixIcon: const Icon(Icons.search_rounded,
              color: AppColors.primary, size: 20),
          suffixIcon: controller.text.isNotEmpty
              ? GestureDetector(
            onTap: () {
              controller.clear();
              onChanged('');
            },
            child: const Icon(Icons.close_rounded,
                color: AppColors.textSecondary, size: 18),
          )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
              horizontal: 16, vertical: 14),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  TRANSPORTER CARD
// ══════════════════════════════════════════════════════════════════════════════

class _TransporterCard extends StatelessWidget {
  final TransporterModel transporter;
  final int index;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _TransporterCard({
    required this.transporter,
    required this.index,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  static const _accentColors = [
    Color(0xFF0D9488),
    Color(0xFF0891B2),
    Color(0xFF7C3AED),
    Color(0xFFDB2777),
    Color(0xFFD97706),
    Color(0xFF059669),
  ];

  Color get _accent => _accentColors[index % _accentColors.length];

  String get _initials {
    final parts = transporter.name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return transporter.name.isNotEmpty
        ? transporter.name[0].toUpperCase()
        : 'T';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: _accent.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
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
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: _accent.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Center(
                            child: Text(
                              _initials,
                              style: TextStyle(
                                color: _accent,
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 14),

                        // Info
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                transporter.name,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              _InfoChip(
                                icon: Icons.phone_outlined,
                                text: transporter.phone,
                              ),
                              const SizedBox(height: 2),
                              _InfoChip(
                                icon: Icons.location_on_outlined,
                                text:
                                "${transporter.city}, ${transporter.state}",
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  _Badge(
                                    label:
                                    "${transporter.exhibitions.length} Exhibitions",
                                    color: AppColors.primary,
                                  ),
                                  const SizedBox(width: 6),
                                  _Badge(
                                    label:
                                    "${transporter.transactions.length} Txns",
                                    color: const Color(0xFF0891B2),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // Right: total + menu
                        Column(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            PopupMenuButton<String>(
                              icon: Icon(Icons.more_vert,
                                  color: AppColors.textSecondary,
                                  size: 20),
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(12)),
                              onSelected: (v) {
                                if (v == 'edit') onEdit();
                                if (v == 'delete') onDelete();
                              },
                              itemBuilder: (_) => [
                                const PopupMenuItem(
                                  value: 'edit',
                                  child: Row(children: [
                                    Icon(Icons.edit_outlined,
                                        size: 16,
                                        color: AppColors.primary),
                                    SizedBox(width: 8),
                                    Text("Edit"),
                                  ]),
                                ),
                                const PopupMenuItem(
                                  value: 'delete',
                                  child: Row(children: [
                                    Icon(Icons.delete_outline,
                                        size: 16,
                                        color: AppColors.error),
                                    SizedBox(width: 8),
                                    Text("Delete",
                                        style: TextStyle(
                                            color: AppColors.error)),
                                  ]),
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 5),
                              decoration: BoxDecoration(
                                color: transporter.overallTotal > 0
                                    ? AppColors.primary
                                    .withOpacity(0.1)
                                    : Colors.grey.withOpacity(0.08),
                                borderRadius:
                                BorderRadius.circular(8),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    "₹${transporter.overallTotal}",
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w800,
                                      color: transporter.overallTotal >
                                          0
                                          ? AppColors.primary
                                          : AppColors.textSecondary,
                                    ),
                                  ),
                                  Text(
                                    "total",
                                    style: TextStyle(
                                      fontSize: 9,
                                      color: transporter.overallTotal >
                                          0
                                          ? AppColors.primary
                                          : AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // Chevron
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Icon(Icons.chevron_right_rounded,
                      color: _accent.withOpacity(0.5), size: 22),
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
//  SHARED WIDGETS
// ══════════════════════════════════════════════════════════════════════════════

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoChip({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 12, color: AppColors.textSecondary),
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

class _Badge extends StatelessWidget {
  final String label;
  final Color color;
  const _Badge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
      const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: color),
      ),
    );
  }
}

class _AppBarBackground extends StatelessWidget {
  final IconData icon;
  const _AppBarBackground({required this.icon});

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
          right: -30,
          top: -20,
          child: Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.06),
            ),
          ),
        ),
        Positioned(
          right: 40,
          top: 30,
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.05),
            ),
          ),
        ),
        Positioned(
          right: 16,
          bottom: 10,
          child: Icon(icon,
              size: 64, color: Colors.white.withOpacity(0.10)),
        ),
      ],
    );
  }
}

class _CenteredLoader extends StatelessWidget {
  final String message;
  const _CenteredLoader({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            width: 38,
            height: 38,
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
  final IconData icon;
  final String title;
  final String subtitle;
  const _EmptyView(
      {required this.icon,
        required this.title,
        required this.subtitle});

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
            child: Icon(icon, size: 52, color: AppColors.primary),
          ),
          const SizedBox(height: 20),
          Text(title,
              style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary)),
          const SizedBox(height: 6),
          Text(subtitle,
              style: const TextStyle(
                  fontSize: 13, color: AppColors.textSecondary),
              textAlign: TextAlign.center),
        ],
      ),
    );
  }
}