import 'package:firebase_auth/firebase_auth.dart';

import 'package:abuelitos_app/core/error/exceptions.dart';
import 'package:abuelitos_app/features/auth/data/models/user_model.dart';

abstract interface class AuthRemoteDataSource {
  Future<UserModel> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<UserModel> signUpWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
  });
  
  Future<void> signOut();
  
  Future<String?> getCurrentUserId();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  //AuthRemoteDataSourceImpl(this.firebaseAuth);

  @override
  Future<UserModel> signInWithEmailAndPassword({required String email, required String password}) async {
    try {
      final response = await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      print(response);
      return UserModel.fromJson({
        'id': response.user?.uid ?? '',
        'email': response.user?.email ?? '',
        'name': response.user?.displayName ?? '',
      });
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> signUpWithEmailAndPassword({required String name, required String email, required String password}) async {
    try {
      final response = await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      print(response);

      // Assuming the name is set after user creation
      await response.user?.updateProfile(displayName: 'New User');

      return UserModel.fromJson({
        'id': response.user?.uid ?? '',
        'email': response.user?.email ?? '',
        'name': response.user?.displayName ?? '',
      });
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await firebaseAuth.signOut();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<String?> getCurrentUserId() async {
    // Implementation to get the current user ID
    return null; // Placeholder return value
  }
}