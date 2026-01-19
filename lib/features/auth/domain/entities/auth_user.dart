import 'package:equatable/equatable.dart';

/// Entity representing an authenticated user
class AuthUser extends Equatable {
  final String id;
  final String email;
  final DateTime createdAt;

  const AuthUser({
    required this.id,
    required this.email,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, email, createdAt];
}
