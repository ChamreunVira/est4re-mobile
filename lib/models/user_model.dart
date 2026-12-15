

class User {
  final int id;
  final String username;
  final String email;
  final String role;
  final DateTime created_at;
  final DateTime updated_at;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.role,
    required this.created_at,
    required this.updated_at,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      role: json['role'],
      created_at: json['created_at'],
      updated_at: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': username,
      'email': email,
      'role': role,
      'created_at': created_at,
      'updated_at': updated_at,
    };
  }
}
