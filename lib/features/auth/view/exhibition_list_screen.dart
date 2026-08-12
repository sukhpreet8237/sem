import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
import 'package:sem_group_new/features/auth/viewmodel/exhibition_viewmodel.dart';
import 'package:sem_group_new/features/auth/viewmodel/search_viewmodel.dart';
import 'package:sem_group_new/network/api_endpoints.dart';
import 'package:sem_group_new/shared/widgets/exhibition_card.dart';
import 'package:sem_group_new/shared/widgets/exhibition_form_sheet.dart';
import 'package:sem_group_new/theme/app_colors.dart';

class ExhibitionListScreen extends ConsumerStatefulWidget {
  const ExhibitionListScreen({super.key});

  @override
  ConsumerState<ExhibitionListScreen> createState() =>
      _ExhibitiionListScreenState();
}

class _ExhibitiionListScreenState
    extends ConsumerState<ExhibitionListScreen>
    with WidgetsBindingObserver {
 // class _ExhibitiionListScreenState extends ConsumerState<ExhibitionListScreen> {

   final searchCtrl = TextEditingController();

   @override
   void initState() {
     super.initState();

     WidgetsBinding.instance.addObserver(this);

     Future.microtask(() {
       ref.read(exhibitionProvider.notifier).load();
     });
   }

   // @override
   // void initState() {
   //   super.initState();
   //   Future.microtask(
   //           () => ref.read(exhibitionProvider.notifier).load());
   // }

   @override
   void dispose() {
     WidgetsBinding.instance.removeObserver(this);
     searchCtrl.dispose();
     super.dispose();
   }

   @override
   void didChangeAppLifecycleState(AppLifecycleState state) {
     if (state == AppLifecycleState.resumed) {
       ref.read(exhibitionProvider.notifier).load();
     }
   }



  @override

   Widget build(BuildContext context) {
     final exhibitions = ref.watch(exhibitionProvider);

     final searchState = ref.watch(searchProvider);

     return Scaffold(
       backgroundColor: AppColors.background,
       appBar: AppBar(
         title: const Text("Exhibitions"),
         elevation: 0,
       ),
       body: Column(
         children: [
           Padding(padding: const EdgeInsets.all(16),
           child: TextField(
             controller: searchCtrl,
             onChanged: (value) {

               if (value.trim().isEmpty) {

                 ref.read(searchProvider.notifier).clear();

                 setState(() {});

                 return;
               }

               setState(() {});

               ref.read(searchProvider.notifier).search(
                 endpoint: ApiEndpoints.searchExhibition,
                 keyword: value,
               );
             },

             // onChanged: (v) =>
             //     ref.read(exhibitionProvider.notifier).search(v),
             decoration: const InputDecoration(
               hintText: "Search exhibition",
               prefixIcon: Icon(Icons.search),
             ),
                 )
           ),

           Expanded(
             child: searchCtrl.text.trim().isEmpty
                 ? RefreshIndicator(
               onRefresh: () async {
                 await ref.read(exhibitionProvider.notifier).load();
               },
                   child: ListView.builder(
                                  itemCount: exhibitions.length,
                                  itemBuilder: (context, index) {
                   return ExhibitionCard(
                     exhibition: exhibitions[index],
                   );
                                  },
                                ),
                 )
                 : searchState.when(
               loading: () =>
               const Center(child: CircularProgressIndicator()),

               error: (e, _) =>
                   Center(child: Text(e.toString())),

               data: (data) {

                 if (data.isEmpty) {
                   return const Center(
                     child: Text("No Exhibition Found"),
                   );
                 }

                 final result = data
                     .map((e) => Exhibition.fromJson(e))
                     .toList();

                 return RefreshIndicator(
                   onRefresh: () async {
                     ref.read(searchProvider.notifier).search(
                       endpoint: ApiEndpoints.searchExhibition,
                       keyword: searchCtrl.text,
                     );
                   },
                   child: ListView.builder(
                   itemCount: result.length,
                   itemBuilder: (context, index) {
                     return ExhibitionCard(
                       exhibition: result[index],
                     );
                   },
                   ),
                 );
               },
             ),
           )

           // Expanded(
           //   child: ListView.builder(
           //     itemCount: exhibitions.length,
           //     itemBuilder: (context, index) {
           //       return ExhibitionCard(
           //         exhibition: exhibitions[index],
           //       );
           //     },
           //   ),
           // ),

         ],
       ),

       floatingActionButton: FloatingActionButton(
         child: const Icon(Icons.add),
         onPressed: () async {
           await showModalBottomSheet(
             context: context,
             isScrollControlled: true,
             builder: (_) => const ExhibitionFormSheet(),
           );
           // Refresh after bottom sheet closes
           await ref.read(exhibitionProvider.notifier).load();
         },
         // onPressed: () => showModalBottomSheet(context: context,
         //     isScrollControlled: true,
         //    builder: (_) => const ExhibitionFormSheet()
         // ),
         //
       )
     );
  }
  }
