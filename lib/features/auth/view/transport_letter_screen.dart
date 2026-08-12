import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/transport_letter_model.dart';
import 'package:sem_group_new/features/auth/transportdocuments/A4Page.dart';
import 'package:sem_group_new/features/auth/transportdocuments/Letterpage.dart';
import 'package:sem_group_new/features/auth/transportdocuments/item_page.dart';
import 'package:sem_group_new/features/auth/view/dashboard_screen.dart';
import 'package:sem_group_new/features/auth/viewmodel/transport_letter_viewmodel.dart';
import 'package:sem_group_new/shared/widgets/pdf_action_buttons.dart';

class TransportLetterScreen extends ConsumerWidget {

  final bool isIncoming;

  const TransportLetterScreen({super.key, this.isIncoming = false,});

  @override
  Widget build(BuildContext context, WidgetRef ref,) {

    final data = ref.watch(transportLetterProvider,);

    if (data == null) {

      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    final itemChunks = _splitItems(
      data.items, 15,
    );

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {

        if (didPop) return;

        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const DashboardScreen(),),
              (route) => false,
        );
      },

      child: Scaffold(backgroundColor: Colors.grey.shade300,
        appBar: AppBar(elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back,),

            onPressed: () {
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const DashboardScreen(),), (route) => false,
              );
            },
          ),

          title: const Text("Transport Letter Preview",),

          actions: [PdfActionButtons(isIncoming: isIncoming,),
          ],
        ),

        body: InteractiveViewer(
          minScale: 0.5,
          maxScale: 3.0,

          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 30,),

            child: Column(children: [

                /// LETTER PAGE
                A4page(child: Letterpage(data: data, isIncoming: isIncoming,),),

                /// ITEM PAGES
                ...itemChunks.asMap().entries.map((entry) {

                  return A4page(
                    child: ItemPage(

                      data: data,

                      items: entry.value,

                      pageIndex: entry.key,

                      isIncoming: isIncoming,
                    ),
                  );
                }).toList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

List<List<TransportItem>> _splitItems(List<TransportItem> items, int size,) {

  final List<List<TransportItem>>chunks = [];

  for (int i = 0; i < items.length; i += size) {

    chunks.add(items.sublist(i, i + size > items.length ? items.length : i + size,),
    );
  }

  return chunks;
}





// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/model/transport_letter_model.dart';
// import 'package:sem_group_new/features/auth/transportdocuments/A4Page.dart';
// import 'package:sem_group_new/features/auth/transportdocuments/Letterpage.dart';
// import 'package:sem_group_new/features/auth/transportdocuments/item_page.dart';
// import 'package:sem_group_new/features/auth/viewmodel/transport_letter_viewmodel.dart';
// import 'package:sem_group_new/shared/widgets/pdf_action_buttons.dart';
//
// class TransportLetterScreen extends ConsumerWidget {
//   const TransportLetterScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final data = ref.watch(transportLetterProvider);
//
//     if (data == null) {
//       return const Scaffold(
//         body: Center(child: CircularProgressIndicator()),
//       );
//     }
//
//     final itemChunks = _splitItems(data.items, 15);
//
//     return Scaffold(
//       backgroundColor: Colors.grey.shade300,
//       appBar: AppBar(
//         title: const Text("Transport Letter Preview"),
//         actions: const [PdfActionButtons()],
//       ),
//       body: InteractiveViewer(
//         minScale: 0.5,
//         maxScale: 3.0,
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(vertical: 30),
//           child: Column(
//             children: [
//               /// LETTER PAGE
//               A4page(
//                 child: Letterpage(data: data),
//               ),
//
//               /// ITEM PAGES
//               ...itemChunks.asMap().entries.map((entry) {
//                 return A4page(
//                   child: ItemPage(
//                     data: data,
//                     items: entry.value,
//                     pageIndex: entry.key,
//                   ),
//                 );
//               }).toList(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
//
// List<List<TransportItem>> _splitItems(List<TransportItem> items, int size) {
//   final List<List<TransportItem>> chunks = [];
//   for (int i = 0; i < items.length; i += size) {
//     chunks.add(
//       items.sublist(i, i + size > items.length ? items.length : i + size),
//     );
//   }
//   return chunks;
// }

