import '../../domain/entities/person.dart';

class PersonModel extends Person {
  PersonModel({
    required super.id,
    required super.name,
    required super.age,
    required super.gender,
  });

  factory PersonModel.fromMap(Map map) {
    return PersonModel(
      id: map['id'],
      name: map['name'],
      age: map['age'],
      gender: map['gender'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'gender': gender,
    };
  }
}