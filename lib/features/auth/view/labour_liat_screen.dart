// ─── lib/features/auth/labour/labour_list_screen.dart ───

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/labour_model.dart';
import 'package:sem_group_new/features/auth/view/labor_exhibition_screen.dart';
import 'package:sem_group_new/features/auth/viewmodel/labour_viewmodel.dart';
import 'package:sem_group_new/features/auth/viewmodel/search_viewmodel.dart';
import 'package:sem_group_new/network/api_endpoints.dart';
import 'package:sem_group_new/shared/widgets/labour_form_sheet.dart';
import 'package:sem_group_new/theme/app_colors.dart';

class LabourListScreen extends ConsumerStatefulWidget {
  const LabourListScreen({super.key});

  @override
  ConsumerState<LabourListScreen> createState() =>
      _LabourListScreenState();
}

class _LabourListScreenState
    extends ConsumerState<LabourListScreen> {

  final searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
 // const LabourListScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final state = ref.watch(labourListProvider);

    final searchState = ref.watch(searchProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: RefreshIndicator(
        onRefresh: () => ref.read(labourListProvider.notifier).loadLabours(),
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
                    "Labour",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.2,
                    ),
                  ),
                  state.when(
                    data: (list) => Text(
                      "${list.length} workers registered",
                      style: TextStyle(
                          color: Colors.white.withOpacity(0.75),
                          fontSize: 11),
                    ),
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                  ),
                ],
              ),
              background: const _AppBarBackground(
                  icon: Icons.engineering_rounded),
            ),
            actions: [
              IconButton(
                onPressed: () =>
                    ref.read(labourListProvider.notifier).loadLabours(),
                icon: const Icon(Icons.refresh_rounded, color: Colors.white),
              ),
            ],
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: searchController,

                decoration: InputDecoration(
                  hintText: "Search Labour",
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),

                onChanged: (value) {

                  if (value.trim().isEmpty) {

                    ref.read(searchProvider.notifier).clear();

                    setState(() {});

                    return;
                  }

                  setState(() {});

                  ref.read(searchProvider.notifier).search(

                    endpoint: ApiEndpoints.searchLabour,

                    keyword: value,

                  );

                },
              ),
            ),
          ),

          // ── BODY ──────────────────────────────────────────────────
          searchController.text.trim().isEmpty

              ? state.when(

            loading: () => const SliverFillRemaining(
              child: _CenteredLoader(
                message: "Loading labour list...",
              ),
            ),

            error: (e, _) => SliverFillRemaining(
              child: _ErrorView(
                message: e.toString(),
                onRetry: () {
                  ref.read(labourListProvider.notifier).loadLabours();
                },
              ),
            ),

            data: (list) {

              if (list.isEmpty) {
                return const SliverFillRemaining(
                  child: _EmptyView(
                    icon: Icons.engineering_outlined,
                    title: "No workers yet",
                    subtitle: "Tap + to add your first labour",
                  ),
                );
              }

              return SliverPadding(
                padding: const EdgeInsets.fromLTRB(16,16,16,100),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(

                        (ctx,i)=>_LabourCard(

                      labour: list[i],

                      index: i,

                      onTap: (){
                        Navigator.push(
                          ctx,
                          MaterialPageRoute(
                            builder: (_) => LabourExhibitionsScreen(
                              labour: list[i],
                            ),
                          ),
                        );
                      },

                      onEdit: ()=>_openEditSheet(ctx,ref,list[i]),

                      onDelete: ()=>_showDeleteDialog(ctx,ref,list[i]),

                    ),

                    childCount: list.length,

                  ),
                ),
              );

            },

          )

              : searchState.when(

            loading: ()=>const SliverFillRemaining(
              child: Center(
                child: CircularProgressIndicator(),
              ),
            ),

            error:(e,_)=>SliverFillRemaining(
              child: Center(
                child: Text(e.toString()),
              ),
            ),

            data:(results){

              if(results.isEmpty){

                return const SliverFillRemaining(
                  child: Center(
                    child: Text("No Labour Found"),
                  ),
                );

              }

              return SliverPadding(

                padding: const EdgeInsets.fromLTRB(16,16,16,100),

                sliver: SliverList(

                  delegate: SliverChildBuilderDelegate(

                        (ctx,i){

                      final labour = Labour.fromJson(results[i]);

                      return _LabourCard(

                        labour: labour,

                        index: i,

                        onTap: (){
                          Navigator.push(
                            ctx,
                            MaterialPageRoute(
                              builder: (_) => LabourExhibitionsScreen(
                                labour: labour,
                              ),
                            ),
                          );
                        },

                        onEdit: ()=>_openEditSheet(ctx,ref,labour),

                        onDelete: ()=>_showDeleteDialog(ctx,ref,labour),

                      );

                    },

                    childCount: results.length,

                  ),

                ),

              );

            },

          ),



        ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openAddSheet(context, ref),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.person_add_rounded),
        label: const Text("Add Labour",
            style: TextStyle(fontWeight: FontWeight.w700)),
      ),
    );
  }

  // ── ADD sheet ─────────────────────────────────────────────────────────────

  void _openAddSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => LabourFormSheet(
        onSubmit: (name, phone, address, labourType,) async {
          await ref.read(labourListProvider.notifier).addLabour(
            name, phone, address, labourType,
          );
        },
      ),
    );
  }


  // void _openAddSheet(BuildContext context, WidgetRef ref) {
  //   showModalBottomSheet(
  //     context: context,
  //     isScrollControlled: true,
  //     backgroundColor: Colors.transparent,
  //     builder: (_) => LabourFormSheet(
  //       onSubmit: (name, phone, address) async {
  //         await ref
  //             .read(labourListProvider.notifier)
  //             .addLabour(name, phone, address);
  //       },
  //     ),
  //   );
  // }

  // ── EDIT sheet ────────────────────────────────────────────────────────────


  void _openEditSheet(BuildContext context, WidgetRef ref, Labour labour,) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => LabourFormSheet(
        labour: labour,
        onSubmit: (name, phone, address, labourType,) async {
          await ref.read(labourListProvider.notifier).updateLabour(
            labour.id, name, phone, address, labourType,
          );
        },
      ),
    );
  }

  // void _openEditSheet(
  //     BuildContext context, WidgetRef ref, Labour labour) {
  //   showModalBottomSheet(
  //     context: context,
  //     isScrollControlled: true,
  //     backgroundColor: Colors.transparent,
  //     builder: (_) => LabourFormSheet(
  //       labour: labour, // pre-fills name/phone/address
  //       onSubmit: (name, phone, address) async {
  //         await ref.read(labourListProvider.notifier).updateLabour(labour.id, name, phone, address);
  //       },
  //     ),
  //   );
  // }

  // ── DELETE confirmation dialog ────────────────────────────────────────────

  void _showDeleteDialog(
      BuildContext context, WidgetRef ref, Labour labour) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20)),
        contentPadding: EdgeInsets.zero,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Red header ──────────────────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 24),
              decoration: const BoxDecoration(
                color: Color(0xFFFEF2F2),
                borderRadius:
                BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.error.withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.delete_outline_rounded,
                        color: AppColors.error, size: 32),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Delete Labour",
                    style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary),
                  ),
                ],
              ),
            ),

            // ── Message ─────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                      height: 1.5),
                  children: [
                    const TextSpan(
                        text: 'Are you sure you want to delete '),
                    TextSpan(
                      text: labour.name,
                      style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary),
                    ),
                    const TextSpan(
                        text:
                        '?\n\nAll associated data will be permanently removed.'),
                  ],
                ),
              ),
            ),

            // ── Buttons ─────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
              child: Row(
                children: [
                  // Cancel
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(ctx),
                      style: OutlinedButton.styleFrom(
                        padding:
                        const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                      child: const Text("Cancel",
                          style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: AppColors.textSecondary)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Delete
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        Navigator.pop(ctx); // close dialog first
                        await ref
                            .read(labourListProvider.notifier)
                            .deleteLabour(labour.id);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              behavior: SnackBarBehavior.floating,
                              backgroundColor: AppColors.error,
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(12)),
                              margin: const EdgeInsets.fromLTRB(
                                  16, 0, 16, 16),
                              content: Row(
                                children: [
                                  const Icon(
                                      Icons.delete_rounded,
                                      color: Colors.white,
                                      size: 18),
                                  const SizedBox(width: 8),
                                  Text(
                                    '${labour.name} deleted',
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight:
                                        FontWeight.w600),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.error,
                        foregroundColor: Colors.white,
                        padding:
                        const EdgeInsets.symmetric(vertical: 13),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text("Delete",
                          style:
                          TextStyle(fontWeight: FontWeight.w700)),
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
}

// ══════════════════════════════════════════════════════════════════════════════
//  LABOUR CARD
// ══════════════════════════════════════════════════════════════════════════════

class _LabourCard extends StatelessWidget {
  final Labour labour;
  final int index;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _LabourCard({
    required this.labour,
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
    final parts = labour.name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return labour.name.isNotEmpty ? labour.name[0].toUpperCase() : 'L';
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
                                  fontWeight: FontWeight.w800),
                            ),
                          ),
                        ),

                        const SizedBox(width: 14),

                        // Info
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                labour.name,
                                style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary),
                              ),
                              const SizedBox(height: 4),
                              _InfoChip(
                                  icon: Icons.phone_outlined,
                                  text: labour.phoneNumber),
                              const SizedBox(height: 2),
                              _InfoChip(
                                  icon: Icons.location_on_outlined,
                                  text: labour.address),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  _Badge(
                                    label:
                                    "${labour.exhibitions.length} Exhibitions",
                                    color: AppColors.primary,
                                  ),
                                  const SizedBox(width: 6),
                                  _Badge(
                                    label:
                                    "${labour.transactions.length} Txns",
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
                            // Popup menu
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
                                PopupMenuItem(
                                  value: 'edit',
                                  child: Row(children: [
                                    Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                          color: AppColors.primary
                                              .withOpacity(0.1),
                                          borderRadius:
                                          BorderRadius.circular(8)),
                                      child: const Icon(
                                          Icons.edit_outlined,
                                          size: 15,
                                          color: AppColors.primary),
                                    ),
                                    const SizedBox(width: 10),
                                    const Text("Edit",
                                        style: TextStyle(
                                            fontWeight:
                                            FontWeight.w600)),
                                  ]),
                                ),
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Row(children: [
                                    Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                          color: AppColors.error
                                              .withOpacity(0.1),
                                          borderRadius:
                                          BorderRadius.circular(8)),
                                      child: const Icon(
                                          Icons.delete_outline_rounded,
                                          size: 15,
                                          color: AppColors.error),
                                    ),
                                    const SizedBox(width: 10),
                                    const Text("Delete",
                                        style: TextStyle(
                                            color: AppColors.error,
                                            fontWeight:
                                            FontWeight.w600)),
                                  ]),
                                ),
                              ],
                            ),

                            // Total badge
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 5),
                              decoration: BoxDecoration(
                                color: labour.overallTotal > 0
                                    ? AppColors.primary.withOpacity(0.1)
                                    : Colors.grey.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    "₹${labour.overallTotal}",
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w800,
                                      color: labour.overallTotal > 0
                                          ? AppColors.primary
                                          : AppColors.textSecondary,
                                    ),
                                  ),
                                  Text(
                                    "total",
                                    style: TextStyle(
                                      fontSize: 9,
                                      color: labour.overallTotal > 0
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
//  SHARED SMALL WIDGETS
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
          child: Text(text,
              style: const TextStyle(
                  fontSize: 12, color: AppColors.textSecondary),
              overflow: TextOverflow.ellipsis),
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
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(6)),
      child: Text(label,
          style: TextStyle(
              fontSize: 10, fontWeight: FontWeight.w600, color: color)),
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
          child: Icon(icon, size: 64, color: Colors.white.withOpacity(0.10)),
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
  final IconData icon;
  final String title;
  final String subtitle;
  const _EmptyView(
      {required this.icon, required this.title, required this.subtitle});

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









// // ─── lib/features/auth/labour/labour_list_screen.dart ───
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/model/labour_model.dart';
// import 'package:sem_group_new/features/auth/view/labor_exhibition_screen.dart';
// import 'package:sem_group_new/features/auth/viewmodel/labour_viewmodel.dart';
// import 'package:sem_group_new/shared/widgets/labour_form_sheet.dart';
// import 'package:sem_group_new/theme/app_colors.dart';
//
// class LabourListScreen extends ConsumerWidget {
//   const LabourListScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final state = ref.watch(labourListProvider);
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
//                     "Labour",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.w800,
//                       letterSpacing: 0.2,
//                     ),
//                   ),
//                   state.when(
//                     data: (list) => Text(
//                       "${list.length} workers registered",
//                       style: TextStyle(
//                           color: Colors.white.withOpacity(0.75),
//                           fontSize: 11),
//                     ),
//                     loading: () => const SizedBox.shrink(),
//                     error: (_, __) => const SizedBox.shrink(),
//                   ),
//                 ],
//               ),
//               background: _AppBarBackground(
//                 icon: Icons.engineering_rounded,
//               ),
//             ),
//             actions: [
//               IconButton(
//                 onPressed: () =>
//                     ref.read(labourListProvider.notifier).loadLabours(),
//                 icon: const Icon(Icons.refresh_rounded, color: Colors.white),
//               ),
//             ],
//           ),
//
//           // ── BODY ──────────────────────────────────────────────────
//           state.when(
//             loading: () => const SliverFillRemaining(
//               child: _CenteredLoader(message: "Loading labour list..."),
//             ),
//             error: (e, _) => SliverFillRemaining(
//               child: _ErrorView(
//                 message: e.toString(),
//                 onRetry: () =>
//                     ref.read(labourListProvider.notifier).loadLabours(),
//               ),
//             ),
//             data: (list) {
//               if (list.isEmpty) {
//                 return const SliverFillRemaining(
//                   child: _EmptyView(
//                     icon: Icons.engineering_outlined,
//                     title: "No workers yet",
//                     subtitle: "Tap + to add your first labour",
//                   ),
//                 );
//               }
//               return SliverPadding(
//                 padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
//                 sliver: SliverList(
//                   delegate: SliverChildBuilderDelegate(
//                         (ctx, i) => _LabourCard(
//                       labour: list[i],
//                       index: i,
//                       onTap: () => Navigator.push(
//                         ctx,
//                         MaterialPageRoute(
//                           builder: (_) => LabourExhibitionsScreen(
//                             labour: list[i],
//                           ),
//                         ),
//                       ),
//                       onEdit: () => _openForm(ctx, list[i]),
//                       onDelete: () => ref
//                           .read(labourListProvider.notifier)
//                           .deleteLabour(list[i].id),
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
//         onPressed: () => _openForm(context),
//         backgroundColor: AppColors.primary,
//         foregroundColor: Colors.white,
//         icon: const Icon(Icons.person_add_rounded),
//         label: const Text("Add Labour",
//             style: TextStyle(fontWeight: FontWeight.w700)),
//       ),
//     );
//   }
//
//   void _openForm(BuildContext context, [Labour? labour]) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (_) => LabourFormSheet(labour: labour),
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  LABOUR CARD
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _LabourCard extends StatelessWidget {
//   final Labour labour;
//   final int index;
//   final VoidCallback onTap;
//   final VoidCallback onEdit;
//   final VoidCallback onDelete;
//
//   const _LabourCard({
//     required this.labour,
//     required this.index,
//     required this.onTap,
//     required this.onEdit,
//     required this.onDelete,
//   });
//
//   static const _accentColors = [
//     Color(0xFF0D9488),
//     Color(0xFF0891B2),
//     Color(0xFF7C3AED),
//     Color(0xFFDB2777),
//     Color(0xFFD97706),
//     Color(0xFF059669),
//   ];
//
//   Color get _accent => _accentColors[index % _accentColors.length];
//
//   String get _initials {
//     final parts = labour.name.trim().split(' ');
//     if (parts.length >= 2) {
//       return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
//     }
//     return labour.name.isNotEmpty ? labour.name[0].toUpperCase() : 'L';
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
//           border: Border.all(color: AppColors.border),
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
//                           width: 52,
//                           height: 52,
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
//
//                         const SizedBox(width: 14),
//
//                         // Info
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     child: Text(
//                                       labour.name,
//                                       style: const TextStyle(
//                                         fontSize: 15,
//                                         fontWeight: FontWeight.w700,
//                                         color: AppColors.textPrimary,
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 4),
//                               _InfoChip(
//                                 icon: Icons.phone_outlined,
//                                 text: labour.phoneNumber,
//                               ),
//                               const SizedBox(height: 2),
//                               _InfoChip(
//                                 icon: Icons.location_on_outlined,
//                                 text: labour.address,
//                               ),
//                               const SizedBox(height: 6),
//                               // Exhibition + transaction count badges
//                               Row(
//                                 children: [
//                                   _Badge(
//                                     label:
//                                     "${labour.exhibitions.length} Exhibitions",
//                                     color: AppColors.primary,
//                                   ),
//                                   const SizedBox(width: 6),
//                                   _Badge(
//                                     label:
//                                     "${labour.transactions.length} Txns",
//                                     color: const Color(0xFF0891B2),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//
//                         // Right side: total + menu
//                         Column(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           crossAxisAlignment: CrossAxisAlignment.end,
//                           children: [
//                             PopupMenuButton<String>(
//                               icon: Icon(Icons.more_vert,
//                                   color: AppColors.textSecondary, size: 20),
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(12)),
//                               onSelected: (v) {
//                                 if (v == 'edit') onEdit();
//                                 if (v == 'delete') onDelete();
//                               },
//                               itemBuilder: (_) => [
//                                 const PopupMenuItem(
//                                   value: 'edit',
//                                   child: Row(children: [
//                                     Icon(Icons.edit_outlined,
//                                         size: 16,
//                                         color: AppColors.primary),
//                                     SizedBox(width: 8),
//                                     Text("Edit"),
//                                   ]),
//                                 ),
//                                 const PopupMenuItem(
//                                   value: 'delete',
//                                   child: Row(children: [
//                                     Icon(Icons.delete_outline,
//                                         size: 16, color: AppColors.error),
//                                     SizedBox(width: 8),
//                                     Text("Delete",
//                                         style: TextStyle(
//                                             color: AppColors.error)),
//                                   ]),
//                                 ),
//                               ],
//                             ),
//                             Container(
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 8, vertical: 5),
//                               decoration: BoxDecoration(
//                                 color: labour.overallTotal > 0
//                                     ? AppColors.primary.withOpacity(0.1)
//                                     : Colors.grey.withOpacity(0.08),
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               child: Column(
//                                 children: [
//                                   Text(
//                                     "₹${labour.overallTotal}",
//                                     style: TextStyle(
//                                       fontSize: 13,
//                                       fontWeight: FontWeight.w800,
//                                       color: labour.overallTotal > 0
//                                           ? AppColors.primary
//                                           : AppColors.textSecondary,
//                                     ),
//                                   ),
//                                   Text(
//                                     "total",
//                                     style: TextStyle(
//                                       fontSize: 9,
//                                       color: labour.overallTotal > 0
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
//
//                 // Chevron
//                 Padding(
//                   padding: const EdgeInsets.only(right: 10),
//                   child: Icon(Icons.chevron_right_rounded,
//                       color: _accent.withOpacity(0.5), size: 22),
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
// // ══════════════════════════════════════════════════════════════════════════════
// //  SHARED SMALL WIDGETS
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _InfoChip extends StatelessWidget {
//   final IconData icon;
//   final String text;
//   const _InfoChip({required this.icon, required this.text});
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Icon(icon, size: 12, color: AppColors.textSecondary),
//         const SizedBox(width: 4),
//         Expanded(
//           child: Text(
//             text,
//             style: const TextStyle(
//               fontSize: 12,
//               color: AppColors.textSecondary,
//             ),
//             overflow: TextOverflow.ellipsis,
//           ),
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
//       child: Text(
//         label,
//         style: TextStyle(
//           fontSize: 10,
//           fontWeight: FontWeight.w600,
//           color: color,
//         ),
//       ),
//     );
//   }
// }
//
// class _AppBarBackground extends StatelessWidget {
//   final IconData icon;
//   const _AppBarBackground({required this.icon});
//
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       fit: StackFit.expand,
//       children: [
//         Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//               colors: [Color(0xFF0D9488), Color(0xFF0F766E)],
//             ),
//           ),
//         ),
//         Positioned(
//           right: -30,
//           top: -20,
//           child: Container(
//             width: 160,
//             height: 160,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: Colors.white.withOpacity(0.06),
//             ),
//           ),
//         ),
//         Positioned(
//           right: 40,
//           top: 30,
//           child: Container(
//             width: 80,
//             height: 80,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: Colors.white.withOpacity(0.05),
//             ),
//           ),
//         ),
//         Positioned(
//           right: 16,
//           bottom: 10,
//           child: Icon(icon, size: 64, color: Colors.white.withOpacity(0.10)),
//         ),
//       ],
//     );
//   }
// }
//
// class _CenteredLoader extends StatelessWidget {
//   final String message;
//   const _CenteredLoader({required this.message});
//
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const SizedBox(
//             width: 38,
//             height: 38,
//             child: CircularProgressIndicator(
//                 color: AppColors.primary, strokeWidth: 3),
//           ),
//           const SizedBox(height: 14),
//           Text(message,
//               style: const TextStyle(
//                   color: AppColors.textSecondary, fontSize: 13)),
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
//   final IconData icon;
//   final String title;
//   final String subtitle;
//   const _EmptyView(
//       {required this.icon, required this.title, required this.subtitle});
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
//             child: Icon(icon, size: 52, color: AppColors.primary),
//           ),
//           const SizedBox(height: 20),
//           Text(title,
//               style: const TextStyle(
//                   fontSize: 17,
//                   fontWeight: FontWeight.w700,
//                   color: AppColors.textPrimary)),
//           const SizedBox(height: 6),
//           Text(subtitle,
//               style: const TextStyle(
//                   fontSize: 13, color: AppColors.textSecondary),
//               textAlign: TextAlign.center),
//         ],
//       ),
//     );
//   }
// }