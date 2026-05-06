enum Specialization { General, Pediatric, Surgery }

abstract class Person {
  String name;
  int age;

  static int count = 0;

  Person(this.name, this.age) {
    count++;
  }

  void displayInfo();
}

class Doctor extends Person {
  Specialization specialization;

  Doctor(String name, int age, this.specialization) : super(name, age);

  @override
  void displayInfo() {
    print(
      'Doctor Name: $name, Age: $age, Specialization: $specialization',
    );
  }
}

abstract class Insurable {
  void applyInsurance();
}

class Patient extends Person implements Insurable {
  String illness;

  // Null Safety
  String? insuranceCompany;

  Patient(
    String name,
    int age,
    this.illness,
    this.insuranceCompany,
  ) : super(name, age);

  @override
  void applyInsurance() {
    if (insuranceCompany != null) {
      print('$name applied insurance with $insuranceCompany');
    } else {
      print('$name does not have insurance');
    }
  }

  @override
  void displayInfo() {
    print(
      'Patient Name: $name, Age: $age, Illness: $illness',
    );
  }
}

void main() {
  List<Person> people = [
    Doctor("Ahmed", 40, Specialization.General),
    Patient(
      "Ali",
      22,
      "Flu",
      "AXA",
    ),
    Patient(
      "Mona",
      30,
      "Cold",
      null,
    ),
  ];

  for (var person in people) {
    person.displayInfo();

    if (person is Patient) {
      person.applyInsurance();
    }

    print('----------------');
  }

  print("Total Persons: ${Person.count}");
}
