import 'package:firebase_auth/firebase_auth.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  Stream<User?> get authStateChanges;
  
  Future<AppUser?> signUp(String email, String password, String username);
  Future<AppUser?> signIn(String email, String password);
  Future<void> signOut();
  AppUser? getCurrentUser();
}

