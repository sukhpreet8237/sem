// // import 'package:flutter/material.dart';
// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import 'package:sem_group_new/features/auth/viewmodel/client_viemodel.dart';
// //
// // class ClientListScreen extends ConsumerWidget {
// //   const ClientListScreen({super.key});
// //
// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final clients = ref.watch(clientProvider);
// //
// //     return Scaffold(
// //       appBar: AppBar(title: const Text("Clients")),
// //       body: FutureBuilder(
// //         future: ref.read(clientProvider.notifier).load(),
// //         builder: (_, __) => ListView(
// //           children: clients
// //               .map(
// //                 (c) => ListTile(
// //               title: Text(c.name),
// //               subtitle: Text(c.company),
// //               trailing: IconButton(
// //                 icon: const Icon(Icons.delete, color: Colors.red),
// //                 onPressed: () async {
// //                   final ok = await showDialog<bool>(
// //                     context: context,
// //                     builder: (_) => AlertDialog(
// //                       title: const Text("Delete Client"),
// //                       content: const Text("Confirm delete"),
// //                       actions: [
// //                         TextButton(
// //                             onPressed: () => Navigator.pop(context, false),
// //                             child: const Text("Cancel")),
// //                         ElevatedButton(
// //                             onPressed: () => Navigator.pop(context, true),
// //                             child: const Text("Delete")),
// //                       ],
// //                     ),
// //                   );
// //
// //                   if (ok == true) {
// //                     ref.read(clientProvider.notifier).delete(c.id);
// //                   }
// //                 },
// //               ),
// //             ),
// //           )
// //               .toList(),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../viewmodel/client_viemodel.dart';
//
// class ClientListScreen extends ConsumerStatefulWidget {
//   const ClientListScreen({super.key});
//
//   @override
//   ConsumerState<ClientListScreen> createState() =>
//       _ClientListScreenState();
// }
//
// class _ClientListScreenState
//     extends ConsumerState<ClientListScreen> {
//
//   @override
//   void initState() {
//     super.initState();
//     Future.microtask(() {
//       ref.read(clientProvider.notifier).load();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final clients = ref.watch(clientProvider);
//
//     return Scaffold(
//       appBar: AppBar(title: const Text("Clients")),
//       body: clients.isEmpty
//           ? const Center(child: Text("No clients found"))
//           : ListView.builder(
//         itemCount: clients.length,
//         itemBuilder: (_, index) {
//           final c = clients[index];
//           return ListTile(
//             title: Text(c.clientName),
//             subtitle: Text(c.companyName),
//             trailing: IconButton(
//               icon: const Icon(Icons.delete, color: Colors.red),
//               onPressed: () async {
//                 final ok = await showDialog<bool>(
//                   context: context,
//                   builder: (_) => AlertDialog(
//                     title: const Text("Delete Client"),
//                     content:
//                     const Text("Confirm delete"),
//                     actions: [
//                       TextButton(
//                         onPressed: () =>
//                             Navigator.pop(context, false),
//                         child: const Text("Cancel"),
//                       ),
//                       ElevatedButton(
//                         onPressed: () =>
//                             Navigator.pop(context, true),
//                         child: const Text("Delete"),
//                       ),
//                     ],
//                   ),
//                 );
//
//                 if (ok == true) {
//                   ref
//                       .read(clientProvider.notifier)
//                       .delete(c.id);
//                 }
//               },
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
