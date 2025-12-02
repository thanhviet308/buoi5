import 'package:firebase_auth/firebase_auth.dart';
import '../../domain/entities/user.dart';

class FirebaseAuthDataSource {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<AppUser?> signUp(String email, String password, String username) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      if (userCredential.user != null) {
        await userCredential.user!.updateDisplayName(username);
        return AppUser(
          id: userCredential.user!.uid,
          email: userCredential.user!.email!,
          displayName: username,
        );
      }
      return null;
    } catch (e) {
      throw Exception('Sign up failed: $e');
    }
  }

  Future<AppUser?> signIn(String email, String password) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      if (userCredential.user != null) {
        return AppUser(
          id: userCredential.user!.uid,
          email: userCredential.user!.email!,
          displayName: userCredential.user!.displayName,
        );
      }
      return null;
    } catch (e) {
      throw Exception('Sign in failed: $e');
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  AppUser? getCurrentUser() {
    final user = _auth.currentUser;
    if (user != null) {
      return AppUser(
        id: user.uid,
        email: user.email!,
        displayName: user.displayName,
      );
    }
    return null;
  }
}

