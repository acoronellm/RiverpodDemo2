import '../entities/person.dart';

abstract class PersonRepository {
  Future<List<Person>> getPersons();

  Future<void> addPerson(Person person);

  Future<void> updatePerson(Person person);

  Future<void> deletePerson(String id);
}