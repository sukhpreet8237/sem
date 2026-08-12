import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/RoleBasedPermission/SessionManager.dart';
import 'package:sem_group_new/features/auth/sublabour/person_repository.dart';

import 'add_person_sheet.dart';
import 'person_provider.dart';

class PersonListScreen
    extends ConsumerWidget {

  const PersonListScreen({
    super.key,
  });

  @override
  Widget build(
      BuildContext context,
      WidgetRef ref,
      ) {

    final persons =
    ref.watch(
      personProvider,
    );

    return Scaffold(

      appBar: AppBar(
        title:
        const Text("Persons"),
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => AddPersonSheet(
              token: SessionManager.token,
            ),
          );

          if (result == true) {
            ref.invalidate(personProvider);
          }
        },
      ),

      body: persons.when(

        loading: ()=>const Center(
          child:
          CircularProgressIndicator(),
        ),

        error:(e,s)=>Center(
          child:
          Text(e.toString()),
        ),

        data:(list){

          if(list.isEmpty){
            return const Center(
              child:
              Text("No Persons Found"),
            );
          }

          return RefreshIndicator(
            onRefresh: () async => ref.invalidate(personProvider),
            child: ListView.builder(

            itemCount:
            list.length,

            itemBuilder:
                (context,index){

              final person =
              list[index];

              return Card(
                margin:
                const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),

                child: ListTile(

                  leading:
                  CircleAvatar(
                    child: Text(
                      person.name
                          .substring(0,1),
                    ),
                  ),

                  title:
                  Text(person.name),

                  subtitle: Text(person.phone),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.edit,
                          color: Colors.blue,
                        ),
                        onPressed: () async {
                          final result = await showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            builder: (_) => AddPersonSheet(
                              token: SessionManager.token,
                              editingPerson: person,
                            ),
                          );

                          if (result == true) {
                            ref.invalidate(personProvider);
                          }
                        },
                      ),

                      IconButton(
                        icon: const Icon(
                          Icons.delete,
                          color: Colors.red,
                        ),
                        onPressed: () async {

                          final confirm = await showDialog<bool>(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: const Text("Delete Person"),
                              content: const Text(
                                "Are you sure you want to delete this person?",
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context, false),
                                  child: const Text("Cancel"),
                                ),
                                ElevatedButton(
                                  onPressed: () => Navigator.pop(context, true),
                                  child: const Text("Delete"),
                                ),
                              ],
                            ),
                          );

                          if (confirm != true) return;

                          await PersonRepository().deletePerson(
                            token: SessionManager.token,
                            id: person.id,
                          );

                          ref.invalidate(personProvider);

                          // We'll implement this next
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          );
        },
      ),
    );
  }
}