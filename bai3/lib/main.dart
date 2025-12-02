import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'domain/repositories/auth_repository.dart';
import 'domain/repositories/post_repository.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/post_repository_impl.dart';
import 'data/data_sources/firebase_auth_data_source.dart';
import 'data/data_sources/firestore_data_source.dart';
import 'data/data_sources/cloudinary_data_source.dart';
import 'presentation/screens/login_screen.dart';
import 'presentation/screens/signup_screen.dart';
import 'presentation/screens/home_screen.dart';
import 'domain/entities/user.dart';
import 'core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    final app = await Firebase.initializeApp();
    final options = app.options;
    
    print('═══════════════════════════════════════');
    print('🔥 Firebase đã kết nối thành công!');
    print('═══════════════════════════════════════');
    print('📱 Project ID: ${options.projectId}');
    print('🔑 App ID: ${options.appId}');
    print('📦 Storage Bucket: ${options.storageBucket ?? "N/A"}');
    print('═══════════════════════════════════════');
  } catch (e) {
    print('❌ Lỗi khởi tạo Firebase: $e');
    rethrow;
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize repositories
    final authDataSource = FirebaseAuthDataSource();
    final firestoreDataSource = FirestoreDataSource();
    final cloudinaryDataSource = CloudinaryDataSource(); // Dùng Cloudinary (MIỄN PHÍ, nhanh)
    
    final authRepository = AuthRepositoryImpl(authDataSource);
    final postRepository = PostRepositoryImpl(
      firestoreDataSource,
      cloudinaryDataSource, // Chỉ dùng Cloudinary
    );

    return MaterialApp(
      title: 'Mạng xã hội',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: AuthWrapper(
        authRepository: authRepository,
        postRepository: postRepository,
      ),
      routes: {
        '/signup': (context) => SignupScreen(
              authRepository: authRepository,
            ),
      },
    );
  }
}

class AuthWrapper extends StatelessWidget {
  final AuthRepository authRepository;
  final PostRepository postRepository;

  const AuthWrapper({
    super.key,
    required this.authRepository,
    required this.postRepository,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: authRepository.authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final user = snapshot.data;
        if (user != null) {
          final appUser = AppUser(
            id: user.uid,
            email: user.email!,
            displayName: user.displayName,
          );
          return HomeScreen(
            postRepository: postRepository,
            authRepository: authRepository,
            currentUser: appUser,
          );
        } else {
          return LoginScreen(authRepository: authRepository);
        }
      },
    );
  }
}
