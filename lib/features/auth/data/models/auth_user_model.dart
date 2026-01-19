import 'package:learning/features/auth/domain/entities/auth_user.dart';

/// Model for AuthUser with JSON serialization
class AuthUserModel extends AuthUser {
  const AuthUserModel({
    required super.id,
    required super.email,
    required super.createdAt,
  });

  /// Create AuthUserModel from JSON
  factory AuthUserModel.fromJson(Map<String, dynamic> json) {
    return AuthUserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  /// Convert AuthUserModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'created_at': createdAt.toIso8601String(),
    };
  }

  /// Convert model to entity
  AuthUser toEntity() {
    return AuthUser(id: id, email: email, createdAt: createdAt);
  }

  /// Create model from entity
  factory AuthUserModel.fromEntity(AuthUser user) {
    return AuthUserModel(
      id: user.id,
      email: user.email,
      createdAt: user.createdAt,
    );
  }
}
