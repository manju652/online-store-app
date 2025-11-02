class User {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? address;
  final int? age;
  final String? password; // Add password field

  User({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.address,
    this.age,
    this.password,
  });
}