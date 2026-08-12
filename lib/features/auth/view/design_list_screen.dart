  import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/view/design_detail_screen.dart';
import 'package:sem_group_new/features/auth/viewmodel/design_viewmodel.dart';
import 'package:sem_group_new/shared/widgets/design_card.dart';

class DesignListScreen extends ConsumerWidget{
  final String clientId;
  const DesignListScreen({super.key, required this.clientId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final designs = ref.watch(clientDesignProvider(clientId));

    return Scaffold(
      appBar: AppBar(title: const Text('Designs')),
      body: designs.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_,__) => const Center(child: Text("Error loading design")),
        data: (list) => RefreshIndicator(
          onRefresh: () async => ref.invalidate(clientDesignProvider(clientId)),
          child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: list.length,
          itemBuilder: (_, i) => DesignCard(
            design: list[i],
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DesignDetailScreen(designId: list[i].id),
                )
              );
            }
          ),
          ),
        )
      ),
    );
  }
}



  // class DesignCard extends StatelessWidget {
  //   final DesignModel design;
  //   final VoidCallback onTap;
  //
  //   const DesignCard({super.key, required this.design, required this.onTap});
  //
  //   @override
  //   Widget build(BuildContext context) {
  //     return Card(
  //       margin: const EdgeInsets.only(bottom: 12),
  //       child: ListTile(
  //         title: Text("Option ${design.optionNo}"),
  //         subtitle: Text(design.remarks),
  //         trailing: design.isFinal
  //             ? const Icon(Icons.star, color: Colors.amber)
  //             : null,
  //         onTap: onTap,
  //       ),
  //     );
  //   }
  // }
