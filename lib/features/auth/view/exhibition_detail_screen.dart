import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
import 'package:sem_group_new/features/auth/repository/exhibition__repository.dart';
import 'package:sem_group_new/features/auth/view/client_Exhibitions.dart';
import 'package:sem_group_new/features/auth/view/client_detail_screen.dart';
import 'package:sem_group_new/features/auth/viewmodel/client_viemodel.dart';
import 'package:sem_group_new/theme/app_colors.dart';
import 'package:sem_group_new/utils/app_toast.dart';

final exhibitionDetailProvider = FutureProvider.family<Exhibition, String>((ref, id) async {
  return ExhibitionRepository().getSingle(id);
});

final exhibitionClientsProvider = FutureProvider.family<List<ExhibitionClient>, String>((ref, id) async {
  return ExhibitionRepository().getExhibitionClients(id);
});

class ExhibitionDetailScreen extends ConsumerStatefulWidget {
  final String id;
  const ExhibitionDetailScreen({super.key, required this.id});

  @override
  ConsumerState<ExhibitionDetailScreen> createState() =>
      _ExhibitionDetailScreenState();
}

class _ExhibitionDetailScreenState
    extends ConsumerState<ExhibitionDetailScreen> {
  bool _uploading = false;

  // Future<void> _pickAndUploadExcel() async {
  //   // ✅ FilePicker.pickFiles() — compatible with file_picker v4 and below
  //   final result = await FilePicker.pickFiles(
  //     type: FileType.custom,
  //     allowedExtensions: ['xlsx'],
  //   );
  //
  //   if (result == null || result.files.single.path == null) return;
  //
  //   setState(() => _uploading = true);
  //
  //   try {
  //     await ExhibitionRepository().uploadExcelClients(result.files.single.path!);
  //     AppToast.success("Excel uploaded successfully");
  //     ref.refresh(exhibitionClientsProvider(widget.id));
  //   } catch (e) {
  //     AppToast.error("Upload failed: $e");
  //   } finally {
  //     if (mounted) setState(() => _uploading = false);
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final asyncExhibition = ref.watch(exhibitionDetailProvider(widget.id));
    final asyncClients = ref.watch(exhibitionClientsProvider(widget.id));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        title: const Text("Exhibition Details"),
        // actions: [
        //   _uploading
        //       ? const Padding(
        //     padding: EdgeInsets.all(14),
        //     child: SizedBox(
        //       width: 20,
        //       height: 20,
        //       child: CircularProgressIndicator(
        //         strokeWidth: 2,
        //         color: Colors.white,
        //       ),
        //     ),
        //   )
        //   //     : IconButton(
        //   //   icon: const Icon(Icons.upload_file),
        //   //   tooltip: "Upload Excel",
        //   //   onPressed: _pickAndUploadExcel,
        //   // ),
        // ],
      ),
      body: asyncExhibition.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => Center(
          child: Text(
            "Failed to load exhibition",
            style: TextStyle(color: AppColors.error),
          ),
        ),
        data: (exhibition) {
          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(exhibitionDetailProvider(widget.id));
              ref.invalidate(exhibitionClientsProvider(widget.id));
            },
            child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + MediaQuery.of(context).padding.bottom),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _header(exhibition),
                const SizedBox(height: 24),
                _section("Basic Information", [
                  _row("Venue", exhibition.venue),
                  _row("Organiser", exhibition.organiser),
                  _row("Email", exhibition.email),
                  _row("Phone", exhibition.phone),
                ]),
                _section("Schedule", [
                  _row("Start Date", _formatDate(exhibition.startDate)),
                  _row("End Date", _formatDate(exhibition.endDate)),
                ]),
                _section("Location", [
                  _row("Country", exhibition.country),
                  _row("State", exhibition.state),
                  _row("City", exhibition.city),
                  _row("Zip Code", exhibition.zipCode),
                ]),
                _section("Remarks", [
                  Text(
                    exhibition.remarks.isEmpty
                        ? "No remarks"
                        : exhibition.remarks,
                    style: const TextStyle(fontSize: 14),
                  ),
                ]),
                _clientsSection(asyncClients, context),

              ],
            ),


          ),
          );
        },
      ),
    );
  }

  // ─── Clients Section ───────────────────────────────────────────────────────

  Widget _clientsSection(
      AsyncValue<List<ExhibitionClient>> asyncClients,
      BuildContext context,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              const Text(
                "Clients",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              asyncClients.maybeWhen(
                data: (clients) => clients.length > 4
                    ? TextButton(
                  onPressed: () => _showAllClients(context, clients),
                  child: Text(
                    "View All (${clients.length})",
                    style: TextStyle(color: AppColors.primary),
                  ),
                ) : const SizedBox(), orElse: () => const SizedBox(),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: asyncClients.when(
              loading: () => const Center(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: CircularProgressIndicator(),
                ),
              ),
              error: (_, __) => const Text("Failed to load clients"),
              data: (clients) {
                if (clients.isEmpty) {
                  return const Text(
                    "No clients added",
                    style: TextStyle(fontSize: 14),
                  );
                }
                final preview = clients.take(4).toList();
                return Column(
                  children: preview
                      .map((c) => _clientTile(context, c))
                      .toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _clientTile(BuildContext context, ExhibitionClient client) {
    print("12345566788");
    print(client.id);
    print(client.clientName);

    return InkWell(
      onTap: (
          ) => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ClientExhibitionsScreen(
            clientId: client.id,
            exhibitionId: widget.id,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            const Icon(Icons.person, color: AppColors.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    client.clientName,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    client.companyName,
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }

  // ─── Bottom Sheet ──────────────────────────────────────────────────────────

  void _showAllClients(BuildContext context, List<ExhibitionClient> clients) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.85,
        maxChildSize: 0.95,
        builder: (_, scrollCtrl) => Column(
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Text(
                    "All Clients",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "${clients.length}",
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView.separated(
                controller: scrollCtrl,
                padding: const EdgeInsets.all(16),
                itemCount: clients.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (_, i) {
                  final client = clients[i];
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      backgroundColor: AppColors.primary.withOpacity(0.1),
                      child: Text(
                        client.clientName[0].toUpperCase(),
                        style: TextStyle(color: AppColors.primary),
                      ),
                    ),
                    title: Text(
                      client.clientName,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(client.companyName),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ClientDetailScreen(clientId: client.id),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Reusable UI Widgets ───────────────────────────────────────────────────

  Widget _header(Exhibition exhibition) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.secondary],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            exhibition.name,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            exhibition.city,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _section(String title, List<Widget> children) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(value, style: const TextStyle(fontSize: 14)),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) =>
      "${date.day.toString().padLeft(2, '0')}-"
          "${date.month.toString().padLeft(2, '0')}-"
          "${date.year}";

  void _showLinkClientSheet(BuildContext context) {
    final searchController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return Consumer(
          builder: (context, ref, child) {

            final clientsAsync =
            ref.watch(clientProvider);

            return StatefulBuilder(
              builder: (context, setModalState) {

                return Container(
                  height:
                  MediaQuery.of(context).size.height * 0.85,

                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(28),
                    ),
                  ),

                  child: Column(
                    children: [

                      const SizedBox(height: 12),

                      Container(
                        width: 50,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius:
                          BorderRadius.circular(10),
                        ),
                      ),

                      const SizedBox(height: 16),

                      const Text(
                        "Link Client",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 16),

                      Padding(
                        padding:
                        const EdgeInsets.symmetric(
                          horizontal: 16,
                        ),
                        child: TextField(
                          controller:
                          searchController,
                          decoration:
                          InputDecoration(
                            hintText:
                            "Search client...",
                            prefixIcon:
                            const Icon(Icons.search),
                            filled: true,
                            fillColor:
                            Colors.grey.shade100,
                            border:
                            OutlineInputBorder(
                              borderRadius:
                              BorderRadius.circular(
                                16,
                              ),
                              borderSide:
                              BorderSide.none,
                            ),
                          ),
                          onChanged: (_) {
                            setModalState(() {});
                          },
                        ),
                      ),

                      const SizedBox(height: 16),

                      Expanded(
                        child: clientsAsync.when(
                          loading: () =>
                          const Center(
                            child:
                            CircularProgressIndicator(),
                          ),

                          error: (_, __) =>
                          const Center(
                            child: Text(
                              "Failed to load clients",
                            ),
                          ),

                          data: (clients) {

                            final filtered =
                            clients.where((e) {

                              final query =
                              searchController.text
                                  .toLowerCase();

                              return e.clientName
                                  .toLowerCase()
                                  .contains(query) ||
                                  e.companyName
                                      .toLowerCase()
                                      .contains(query);

                            }).toList();

                            return ListView.builder(
                              itemCount:
                              filtered.length,

                              itemBuilder:
                                  (_, index) {

                                final client =
                                filtered[index];

                                return Card(
                                  margin:
                                  const EdgeInsets
                                      .symmetric(
                                    horizontal: 16,
                                    vertical: 6,
                                  ),

                                  elevation: 0,

                                  shape:
                                  RoundedRectangleBorder(
                                    borderRadius:
                                    BorderRadius
                                        .circular(
                                      16,
                                    ),
                                  ),

                                  child: ListTile(
                                    leading:
                                    CircleAvatar(
                                      backgroundColor:
                                      AppColors.primary.withOpacity(.1),

                                      child: Text(
                                        client.clientName[0].toUpperCase(),
                                        style: TextStyle(
                                          color: AppColors.primary,
                                        ),
                                      ),
                                    ),

                                    title: Text(
                                      client.clientName,
                                    ),

                                    subtitle: Text(
                                      client.companyName,
                                    ),

                                    trailing:
                                    ElevatedButton(
                                      onPressed:
                                          () async {
                                            await ExhibitionRepository().addClientToExhibition(widget.id, client.id,);

                                            AppToast.success("Client linked successfully",);

                                            ref.refresh(
                                              exhibitionClientsProvider(
                                                widget.id,
                                              ),
                                            );

                                            Navigator.pop(context);

                                        // await ExhibitionRepository()
                                        //     .addClientToExhibition(
                                        //   widget.id,
                                        //   client.id,
                                        // );

                                        ref.refresh(
                                          exhibitionClientsProvider(
                                            widget.id,
                                          ),
                                        );

                                        Navigator.pop(context);

                                        AppToast.success("Client linked successfully",);
                                      },

                                      child: const Text("Link",),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

}




// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
// import 'package:sem_group_new/features/auth/repository/exhibition__repository.dart';
// import 'package:sem_group_new/features/auth/view/client_detail_screen.dart';
// import 'package:sem_group_new/shared/widgets/add_client_sheet.dart';
// import 'package:sem_group_new/theme/app_colors.dart';
//
// final exhibitionDetailProvider =
// FutureProvider.family<Exhibition, String>((ref, id) async {
//   final repo = ExhibitionRepository();
//   return repo.getSingle(id);
// });
//
// class ExhibitionDetailScreen extends ConsumerWidget {
//   final String id;
//   const ExhibitionDetailScreen({super.key, required this.id});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final asyncExhibition = ref.watch(exhibitionDetailProvider(id));
//
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(
//         elevation: 0,
//         title: const Text("Exhibition Details"),
//       ),
//
//       /// ➕ ADD CLIENT
//       // floatingActionButton: FloatingActionButton(
//       //   child: const Icon(Icons.person_add),
//       //   onPressed: () async {
//       //     final clientId = await showModalBottomSheet<String>(
//       //       context: context,
//       //       isScrollControlled: true,
//       //       builder: (_) => const ClientFormSheet(),
//       //     );
//       //
//       //     if (clientId != null) {
//       //       await ExhibitionRepository()
//       //           .addClientToExhibition(id, clientId);
//       //
//       //       ref.refresh(exhibitionDetailProvider(id));
//       //     }
//       //   },
//       // ),
//       // floatingActionButton: FloatingActionButton(
//       //   child: const Icon(Icons.person_add),
//       //   onPressed: () {
//       //     showModalBottomSheet(
//       //       context: context,
//       //       isScrollControlled: true,
//       //       builder: (_) => ClientFormSheet(
//       //         // onCreated: (clientId) async {
//       //         //   await ExhibitionRepository()
//       //         //       .addClientToExhibition(id, clientId);
//       //         //
//       //         //   ref.refresh(exhibitionDetailProvider(id));
//       //         // },
//       //       ),
//       //     );
//       //   },
//       // ),
//
//
//
//
//
//       body: asyncExhibition.when(
//         loading: () =>
//         const Center(child: CircularProgressIndicator()),
//
//         error: (_, __) => Center(
//           child: Text(
//             "Failed to load exhibition",
//             style: TextStyle(color: AppColors.error),
//           ),
//         ),
//
//         data: (exhibition) {
//           return SingleChildScrollView(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//
//                 /// HEADER (UNCHANGED)
//                 _header(exhibition),
//                 const SizedBox(height: 24),
//
//                 /// BASIC INFO
//                 _section("Basic Information", [
//                   _row("Venue", exhibition.venue),
//                   _row("Organiser", exhibition.organiser),
//                   _row("Email", exhibition.email),
//                   _row("Phone", exhibition.phone),
//                 ]),
//
//                 /// SCHEDULE
//                 _section("Schedule", [
//                   _row("Start Date", _formatDate(exhibition.startDate)),
//                   _row("End Date", _formatDate(exhibition.endDate)),
//                 ]),
//
//                 /// LOCATION
//                 _section("Location", [
//                   _row("Country", exhibition.country),
//                   _row("State", exhibition.state),
//                   _row("City", exhibition.city),
//                   _row("Zip Code", exhibition.zipCode),
//                 ]),
//
//                 /// REMARKS
//                 _section("Remarks", [
//                   Text(
//                     exhibition.remarks.isEmpty
//                         ? "No remarks"
//                         : exhibition.remarks,
//                     style: const TextStyle(fontSize: 14),
//                   ),
//                 ]),
//
//                 /// 🔹 CLIENTS SECTION (NEW – SAME DESIGN)
//                 _section(
//                   "Clients",
//                   exhibition.clients.isEmpty
//                       ? [
//                     const Text(
//                       "No clients added",
//                       style: TextStyle(fontSize: 14),
//                     )
//                   ]
//                       : exhibition.clients.map((client) {
//                     return InkWell(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => ClientDetailScreen(
//                               clientId: client.id,
//                             ),
//                           ),
//                         );
//                       },
//                       child: Padding(
//                         padding:
//                         const EdgeInsets.symmetric(vertical: 8),
//                         child: Row(
//                           children: [
//                             const Icon(Icons.person,
//                                 color: AppColors.primary),
//                             const SizedBox(width: 12),
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment:
//                                 CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     client.clientName,
//                                     style: const TextStyle(
//                                       fontSize: 15,
//                                       fontWeight: FontWeight.w600,
//                                     ),
//                                   ),
//                                   Text(
//                                     client.companyName,
//                                     style: TextStyle(
//                                       fontSize: 13,
//                                       color:
//                                       AppColors.textSecondary,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             const Icon(Icons.chevron_right),
//                           ],
//                         ),
//                       ),
//                     );
//                   }).toList(),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   /// ================= UI HELPERS (UNCHANGED) =================
//
//   Widget _header(Exhibition exhibition) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [AppColors.primary, AppColors.secondary],
//         ),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             exhibition.name,
//             style: const TextStyle(
//               fontSize: 22,
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//             ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             exhibition.city,
//             style: const TextStyle(
//               color: Colors.white70,
//               fontSize: 14,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _section(String title, List<Widget> children) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             title,
//             style: const TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           const SizedBox(height: 12),
//           Container(
//             width: double.infinity,
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(14),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: children,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _row(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 10),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           SizedBox(
//             width: 110,
//             child: Text(
//               label,
//               style: TextStyle(
//                 color: AppColors.textSecondary,
//                 fontSize: 13,
//               ),
//             ),
//           ),
//           Expanded(
//             child: Text(
//               value,
//               style: const TextStyle(fontSize: 14),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   String _formatDate(DateTime date) {
//     return "${date.day}-${date.month}-${date.year}";
//   }
// }




