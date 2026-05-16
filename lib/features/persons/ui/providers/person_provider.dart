import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../data/datasources/person_local_datasource_impl.dart';
import '../../data/repositories/person_repository_impl.dart';
import '../../domain/entities/person.dart';
import '../../domain/rerpositories/person_repository.dart';

final personRepositoryProvider =
    Provider<PersonRepository>((ref) {

  final box = Hive.box('persons');

  return PersonRepositoryImpl(
    PersonLocalDataSourceImpl(box),
  );
});

final personProvider =
    AsyncNotifierProvider<PersonNotifier, List<Person>>(
  PersonNotifier.new,
);

class PersonNotifier
    extends AsyncNotifier<List<Person>> {

  late final PersonRepository repository;

  @override
  Future<List<Person>> build() async {

    repository = ref.read(
      personRepositoryProvider,
    );

    return repository.getPersons();
  }

  Future<void> addPerson(Person person) async {

    await repository.addPerson(person);

    state = AsyncData(
      await repository.getPersons(),
    );
  }

  Future<void> updatePerson(Person person) async {

    await repository.updatePerson(person);

    state = AsyncData(
      await repository.getPersons(),
    );
  }

  Future<void> deletePerson(String id) async {

    await repository.deletePerson(id);

    state = AsyncData(
      await repository.getPersons(),
    );
  }
}