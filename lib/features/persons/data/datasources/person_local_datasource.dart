import '../models/person_model.dart';

abstract class PersonLocalDataSource {
  Future<List<PersonModel>> getPersons();

  Future<void> addPerson(PersonModel person);

  Future<void> updatePerson(PersonModel person);

  Future<void> deletePerson(String id);
}