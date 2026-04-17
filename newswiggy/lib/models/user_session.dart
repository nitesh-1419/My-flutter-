import 'dart:convert';

class UserSession {
  const UserSession({
    required this.identifier,
    required this.createdAt,
  });

  final String identifier;
  final DateTime createdAt;

  String toJsonString() {
    return jsonEncode({
      'identifier': identifier,
      'createdAt': createdAt.toIso8601String(),
    });
  }

  factory UserSession.fromJsonString(String raw) {
    final map = jsonDecode(raw) as Map<String, dynamic>;
    return UserSession(
      identifier: map['identifier'] as String,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }
}
