import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/client_model.dart';
import 'package:sem_group_new/features/auth/repository/exhibition__repository.dart';
import 'package:sem_group_new/features/auth/view/client_detail_screen_from_dashboard.dart';
import 'package:sem_group_new/features/auth/viewmodel/client_viemodel.dart';
import 'package:sem_group_new/shared/widgets/add_client_sheet.dart';
import 'package:sem_group_new/shared/widgets/list_screen_kit.dart';
import 'package:sem_group_new/theme/app_colors.dart';
import 'package:sem_group_new/utils/app_toast.dart';

class ClientListScreen extends ConsumerStatefulWidget {
  const ClientListScreen({super.key});

  @override
  ConsumerState<ClientListScreen> createState() =>
      _ClientListScreenState();
}

class _ClientListScreenState extends ConsumerState<ClientListScreen> {

  bool _uploading = false;
  String _search = '';
  final _searchCtrl = TextEditingController();

  Future<void> _refresh() async {
    await ref.read(clientProvider.notifier).load();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickAndUploadExcel() async {
    try {
      setState(() {
        _uploading = true;
      });

      final result = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['xlsx'],
        withData: true,
      );

      if (result == null) {
        setState(() => _uploading = false);
        return;
      }

      final file = result.files.single;

      if (file.path != null) {
        await ExhibitionRepository().uploadExcelClients(file.path!);
        await _refresh();
      } else {
        AppToast.error("Unable to get file path");
      }
    } catch (e) {
      AppToast.error(e.toString());
    } finally {
      setState(() {
        _uploading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final clients = ref.watch(clientProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => const ClientFormSheet(),
          );

          await _refresh();
        },
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text("Add Client",
            style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: CustomScrollView(
          slivers: [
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
                      "Clients",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2,
                      ),
                    ),
                    clients.when(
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
                background: const ListHeaderBackground(
                  icon: Icons.person_rounded,
                ),
              ),
              actions: [
                _uploading
                    ? const Padding(
                  padding: EdgeInsets.all(14),
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  ),
                )
                    : IconButton(
                  icon: const Icon(Icons.upload_file, color: Colors.white),
                  tooltip: "Upload Excel",
                  onPressed: _pickAndUploadExcel,
                ),
              ],
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                child: ListSearchBar(
                  controller: _searchCtrl,
                  hintText: "Search by name or company...",
                  onChanged: (v) => setState(() => _search = v),
                ),
              ),
            ),

            clients.when(
              loading: () => const SliverFillRemaining(
                child: ListCenteredLoader(message: "Loading clients..."),
              ),
              error: (e, _) => SliverFillRemaining(
                child: ListErrorView(
                  message: e.toString(),
                  onRetry: () => ref.read(clientProvider.notifier).load(),
                ),
              ),
              data: (list) {
                final filtered = _search.isEmpty
                    ? list
                    : list
                    .where((c) =>
                c.clientName
                    .toLowerCase()
                    .contains(_search.toLowerCase()) ||
                    c.companyName
                        .toLowerCase()
                        .contains(_search.toLowerCase()))
                    .toList();

                if (filtered.isEmpty) {
                  return SliverFillRemaining(
                    child: ListEmptyView(
                      icon: Icons.person_outline_rounded,
                      title: _search.isEmpty
                          ? "No clients yet"
                          : "No results for '$_search'",
                      subtitle: _search.isEmpty
                          ? "Tap + to add your first client"
                          : "Try a different search term",
                    ),
                  );
                }

                return SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, i) => _ClientCard(
                        client: filtered[i],
                        index: i,
                        onTap: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ClientDetailScreenFromDashboard(
                                    clientId: filtered[i].id,
                                  ),
                            ),
                          );

                          await _refresh();
                        },
                        onDelete: () async {
                          final ok = await showDialog<bool>(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: const Text("Delete Client"),
                              content: const Text(
                                "Are you sure you want to delete this client?",
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, false),
                                  child: const Text("Cancel"),
                                ),
                                ElevatedButton(
                                  onPressed: () =>
                                      Navigator.pop(context, true),
                                  child: const Text("Delete"),
                                ),
                              ],
                            ),
                          );

                          if (ok == true) {
                            await ref
                                .read(clientProvider.notifier)
                                .delete(filtered[i].id);
                            await _refresh();
                          }
                        },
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
    );
  }
}

class _ClientCard extends StatelessWidget {
  final Client client;
  final int index;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _ClientCard({
    required this.client,
    required this.index,
    required this.onTap,
    required this.onDelete,
  });

  Color get _accent => listCardAccents[index % listCardAccents.length];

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
                Container(width: 4, color: _accent),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: _accent.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Center(
                            child: Text(
                              initialsFor(client.clientName),
                              style: TextStyle(
                                color: _accent,
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                client.clientName,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              if (client.phone.isNotEmpty)
                                ListInfoChip(
                                  icon: Icons.phone_outlined,
                                  text: client.phone,
                                ),
                              const SizedBox(height: 2),
                              ListInfoChip(
                                icon: Icons.location_on_outlined,
                                text: "${client.city}, ${client.state}",
                              ),
                              const SizedBox(height: 6),
                              if (client.companyName.isNotEmpty)
                                ListBadge(
                                  label: client.companyName,
                                  color: _accent,
                                ),
                            ],
                          ),
                        ),
                        PopupMenuButton<String>(
                          icon: Icon(Icons.more_vert,
                              color: AppColors.textSecondary, size: 20),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          onSelected: (v) {
                            if (v == 'delete') onDelete();
                          },
                          itemBuilder: (_) => [
                            const PopupMenuItem(
                              value: 'delete',
                              child: Row(children: [
                                Icon(Icons.delete_outline,
                                    size: 16, color: AppColors.error),
                                SizedBox(width: 8),
                                Text("Delete",
                                    style:
                                    TextStyle(color: AppColors.error)),
                              ]),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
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
