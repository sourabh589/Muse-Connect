class AuthUser {
  const AuthUser({
    required this.name,
    required this.email,
  });

  final String name;
  final String email;

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
    };
  }

  factory AuthUser.fromMap(Map<dynamic, dynamic> map) {
    return AuthUser(
      name: (map['name'] ?? '') as String,
      email: (map['email'] ?? '') as String,
    );
  }
}
