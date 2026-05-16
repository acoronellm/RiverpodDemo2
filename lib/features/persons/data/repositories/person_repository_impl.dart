import '../../domain/entities/person.dart';
import '../../domain/rerpositories/person_repository.dart';
import '../datasources/person_local_datasource.dart';
import '../models/person_model.dart';

class PersonRepositoryImpl
    implements PersonRepository {

  final PersonLocalDataSource localDataSource;

  PersonRepositoryImpl(this.localDataSource);

  @override
  Future<void> addPerson(Person person) async {
    final model = PersonModel(
      id: person.id,
      name: person.name,
      age: person.age,
      gender: person.gender,
    );

    await localDataSource.addPerson(model);
  }

  @override
  Future<void> deletePerson(String id) async {
    await localDataSource.deletePerson(id);
  }

  @override
  Future<List<Person>> getPersons() async {
    return await localDataSource.getPersons();
  }

  @override
  Future<void> updatePerson(Person person) async {
    final model = PersonModel(
      id: person.id,
      name: person.name,
      age: person.age,
      gender: person.gender,
    );

    await localDataSource.updatePerson(model);
  }
}