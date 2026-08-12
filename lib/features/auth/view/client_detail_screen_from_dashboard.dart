import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/view/client_Exhibitions.dart';
import 'package:sem_group_new/features/auth/view/design_list_screen.dart';
import 'package:sem_group_new/features/auth/viewmodel/client_viemodel.dart';
import 'package:sem_group_new/shared/widgets/add_client_sheet.dart';
import 'package:sem_group_new/shared/widgets/add_design_sheet.dart';
import 'package:sem_group_new/shared/widgets/add_exhibition_sheet_withclient.dart';
import 'package:sem_group_new/theme/app_colors.dart';

class ClientDetailScreenFromDashboard extends ConsumerWidget {
  final String clientId;
  const ClientDetailScreenFromDashboard({super.key, required this.clientId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final clientAsync = ref.watch(clientDetailProvider(clientId));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text("Client Details")),
      body: clientAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => const Center(child: Text("Failed to load client")),
        data: (client) => SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + MediaQuery.of(context).padding.bottom),
          child: Column(
            children: [

              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.view_agenda),
                      label: const Text("View Exhibitions",style: TextStyle(fontSize: 14)),
                      onPressed: () {

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ClientExhibitionsScreen(
                              clientId: client.id,
                            ),
                          ),
                        );


                        // showModalBottomSheet(
                        //   context: context,
                        //   isScrollControlled: true,
                        //   builder: (_) => AddEditDesignSheet(clientId: clientId),
                        // );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.design_services),
                      label: const Text("Edit Client"),
                      onPressed: () async {
                        await showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          builder: (_) => ClientFormSheet(client: client),
                        );

                        ref.invalidate(clientDetailProvider(clientId));
                      },

                      // onPressed: () {
                      //   Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //       builder: (_) => DesignListScreen(clientId: clientId),
                      //     ),
                      //   );
                      // },
                    ),
                  ),
                ],
              ),

              /// HEADER
              Container(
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
                      client.clientName,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      client.companyName,
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              //_info("Email", client.email),
              _info("Phone Number",client.phone),
              _info("Address", client.address),
              _info("Company", client.companyName),

            //  _info("City", client.city),
            //  _info("Zip Code", client.zipCode),
          //    _info("Remarks", client.remarks),

              const SizedBox(height: 24),

              // ElevatedButton(
              //   child: const Text("Edit Client"),
              //   onPressed: () async {
              //     await showModalBottomSheet(
              //       context: context,
              //       isScrollControlled: true,
              //       builder: (_) => ClientFormSheet(client: client),
              //     );
              //
              //     ref.invalidate(clientDetailProvider(clientId));
              //   },
              // ),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.add_business),
                  label: const Text("Add Exhibition"),
                  onPressed: () {
                    _showAddExhibitionSheet(
                      context,
                      ref,
                      client.id,
                    );
                  },
                ),
              ),

              // IconButton(
              //   icon: const Icon(Icons.delete, color: Colors.red),
              //   onPressed: () async {
              //     final ok = await showDialog<bool>(
              //       context: context,
              //       builder: (_) => AlertDialog(
              //         title: const Text("Delete Exhibition"),
              //         content: const Text(
              //             "Are you sure you want to delete this exhibition?"),
              //         actions: [
              //           TextButton(
              //             onPressed: () =>
              //                 Navigator.pop(context, false),
              //             child: const Text("Cancel"),
              //           ),
              //           ElevatedButton(
              //             onPressed: () =>
              //                 Navigator.pop(context, true),
              //             child: const Text("Delete"),
              //           ),
              //         ],
              //       ),
              //     );
              //
              //     if (ok == true) {
              //       ref.read(clientProvider.notifier).delete(client.id);
              //
              //     }
              //   },
              // ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _info(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 90,
            child: Text(label,
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                )),
          ),
          Expanded(
            child: Text(value.isEmpty ? "-" : value),
          ),
        ],
      ),
    );
  }

  void _showAddExhibitionSheet(
      BuildContext context,
      WidgetRef ref,
      String clientId,
      ) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return AddExhibitionSheet(
          clientId: clientId,
        );
      },
    );

    ref.invalidate(clientDetailProvider(clientId));
  }
}



