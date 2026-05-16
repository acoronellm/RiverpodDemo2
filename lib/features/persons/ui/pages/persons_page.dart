import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/person.dart';
import '../providers/person_provider.dart';

class PersonsPage extends ConsumerWidget {

  const PersonsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final personsState = ref.watch(personProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Persons CRUD'),
      ),

      body: personsState.when(

        data: (persons) {

          if (persons.isEmpty) {
            return const Center(
              child: Text(
                'No hay personas registradas',
              ),
            );
          }

          return ListView.builder(
            itemCount: persons.length,

            itemBuilder: (context, index) {

              final person = persons[index];

              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),

                child: ListTile(

                  title: Text(person.name),

                  subtitle: Text(
                    'Edad: ${person.age} | Género: ${person.gender}',
                  ),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,

                    children: [

                      IconButton(
                        icon: const Icon(Icons.edit),

                        onPressed: () {
                          _showPersonDialog(
                            context,
                            ref,
                            person: person,
                          );
                        },
                      ),

                      IconButton(
                        icon: const Icon(Icons.delete),

                        onPressed: () {

                          ref
                              .read(personProvider.notifier)
                              .deletePerson(person.id);
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },

        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),

        error: (error, stack) => Center(
          child: Text(
            error.toString(),
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showPersonDialog(
            context,
            ref,
          );
        },

        child: const Icon(Icons.add),
      ),
    );
  }

  void _showPersonDialog(
    BuildContext context,
    WidgetRef ref, {
    Person? person,
  }) {

    final nameController = TextEditingController(
      text: person?.name ?? '',
    );

    final ageController = TextEditingController(
      text: person?.age.toString() ?? '',
    );

    final genderController = TextEditingController(
      text: person?.gender ?? '',
    );

    showDialog(
      context: context,

      builder: (_) {

        return AlertDialog(

          title: Text(
            person == null
                ? 'Agregar Persona'
                : 'Editar Persona',
          ),

          content: SingleChildScrollView(

            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [

                TextField(
                  controller: nameController,

                  decoration: const InputDecoration(
                    labelText: 'Nombre',
                  ),
                ),

                const SizedBox(height: 12),

                TextField(
                  controller: ageController,

                  keyboardType: TextInputType.number,

                  decoration: const InputDecoration(
                    labelText: 'Edad',
                  ),
                ),

                const SizedBox(height: 12),

                TextField(
                  controller: genderController,

                  decoration: const InputDecoration(
                    labelText: 'Género',
                  ),
                ),
              ],
            ),
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text('Cancelar'),
            ),

            ElevatedButton(

              onPressed: () async {

                final newPerson = Person(

                  id: person?.id ??
                      const Uuid().v4(),

                  name: nameController.text,

                  age: int.tryParse(
                        ageController.text,
                      ) ??
                      0,

                  gender: genderController.text,
                );

                if (person == null) {

                  await ref
                      .read(personProvider.notifier)
                      .addPerson(newPerson);

                } else {

                  await ref
                      .read(personProvider.notifier)
                      .updatePerson(newPerson);
                }

                Navigator.pop(context);
              },

              child: Text(
                person == null
                    ? 'Guardar'
                    : 'Actualizar',
              ),
            ),
          ],
        );
      },
    );
  }
}