import 'package:learning/features/auth/data/models/auth_user_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Abstract interface for auth remote data source
abstract interface class AuthRemoteDataSource {
  Future<AuthUserModel> login({
    required String email,
    required String password,
  });

  Future<AuthUserModel> signup({
    required String email,
    required String password,
  });

  Future<void> logout();

  Future<AuthUserModel?> getCurrentUser();
}

/// Implementation of AuthRemoteDataSource using Supabase
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient client;

  AuthRemoteDataSourceImpl(this.client);

  @override
  Future<AuthUserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await client.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw Exception('Login failed: No user returned');
      }

      return AuthUserModel(
        id: response.user!.id,
        email: response.user!.email!,
        createdAt: DateTime.parse(response.user!.createdAt),
      );
    } catch (e) {
      throw Exception('Failed to login: $e');
    }
  }

  @override
  Future<AuthUserModel> signup({
    required String email,
    required String password,
  }) async {
    try {
      print('🔵 Attempting signup with email: $email');
      final response = await client.auth.signUp(
        email: email,
        password: password,
      );

      print('🔵 Signup response received');
      print('🔵 User: ${response.user}');
      print('🔵 Session: ${response.session}');

      if (response.user == null) {
        throw Exception('Signup failed: No user returned');
      }

      print('✅ Signup successful for user: ${response.user!.email}');

      return AuthUserModel(
        id: response.user!.id,
        email: response.user!.email!,
        createdAt: DateTime.parse(response.user!.createdAt),
      );
    } on AuthException catch (e) {
      print('❌ AuthException during signup: ${e.message}');
      print('❌ Status code: ${e.statusCode}');
      throw Exception('Signup failed: ${e.message}');
    } catch (e) {
      print('❌ Unexpected error during signup: $e');
      print('❌ Error type: ${e.runtimeType}');
      throw Exception('Failed to signup: $e');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await client.auth.signOut();
    } catch (e) {
      throw Exception('Failed to logout: $e');
    }
  }

  @override
  Future<AuthUserModel?> getCurrentUser() async {
    try {
      final user = client.auth.currentUser;

      if (user == null) {
        return null;
      }

      return AuthUserModel(
        id: user.id,
        email: user.email!,
        createdAt: DateTime.parse(user.createdAt),
      );
    } catch (e) {
      throw Exception('Failed to get current user: $e');
    }
  }
}
