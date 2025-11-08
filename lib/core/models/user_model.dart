class UserModel {
  final String id;
  final String name;
  final String email;
  final String role;
  final String? password;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.password,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'].toString(),
        name: json['name'] ?? '',
        email: json['email'] ?? '',
        role: json['role'] ?? 'customer',
        password: json['password'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'role': role,
        if (password != null) 'password': password,
      };
}
