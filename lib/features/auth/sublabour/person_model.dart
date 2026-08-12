class Person {
  final String id;
  final String name;
  final String phone;

  Person({
    required this.id,
    required this.name,
    required this.phone,
  });

  factory Person.fromJson(
      Map<String, dynamic> json,
      ) {
    return Person(
      id: json["_id"] ?? "",
      name: json["name"] ?? "",
      phone: json["phone"] ?? "",
    );
  }
}