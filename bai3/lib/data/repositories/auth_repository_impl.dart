import 'package:firebase_auth/firebase_auth.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_sources/firebase_auth_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthDataSource _dataSource;

  AuthRepositoryImpl(this._dataSource);

  @override
  Stream<User?> get authStateChanges => _dataSource.authStateChanges;

  @override
  Future<AppUser?> signUp(String email, String password, String username) {
    return _dataSource.signUp(email, password, username);
  }

  @override
  Future<AppUser?> signIn(String email, String password) {
    return _dataSource.signIn(email, password);
  }

  @override
  Future<void> signOut() {
    return _dataSource.signOut();
  }

  @override
  AppUser? getCurrentUser() {
    return _dataSource.getCurrentUser();
  }
}

