class User {
  final String email;
  final String password;
  final String? name;

  User({required this.name, required this.email, required this.password});

  Map<String, dynamic> toJson() {
    return {'name': name, 'email': email, 'password': password};
  }
}
