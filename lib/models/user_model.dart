class UserModel {
  final String name;
  final String password;
  final String email;

  UserModel({required this.name, required this.password, required this.email});

  factory UserModel.fromJson(jsonData) {
    return UserModel(
      name: jsonData['name'],
      password: jsonData['password'],
      email: jsonData['email'],
    );
  }
}
