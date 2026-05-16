import 'package:hive/hive.dart';

import '../models/person_model.dart';
import 'person_local_datasource.dart';

class PersonLocalDataSourceImpl
    implements PersonLocalDataSource {

  final Box box;

  PersonLocalDataSourceImpl(this.box);

  @override
  Future<void> addPerson(PersonModel person) async {
    await box.put(person.id, person.toMap());
  }

  @override
  Future<void> deletePerson(String id) async {
    await box.delete(id);
  }

  @override
  Future<List<PersonModel>> getPersons() async {
    return box.values
        .map((e) => PersonModel.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  @override
  Future<void> updatePerson(PersonModel person) async {
    await box.put(person.id, person.toMap());
  }
}