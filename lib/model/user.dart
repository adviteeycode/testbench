class User {
  final int? id;
  final String username;
  final String password;
  final String name;
  final String email;
  final DateTime? createdAt;

  User({
    this.id,
    required this.username,
    required this.password,
    required this.name,
    required this.email,
    this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
      password: json['password'], // Avoid using this in UI or storing it after login
      name: json['name'],
      email: json['email'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "username": username,
      "password": password,
      "name": name,
      "email": email,
      "created_at": createdAt?.toIso8601String(),
    };
  }
}
