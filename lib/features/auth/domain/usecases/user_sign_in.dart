import 'package:fpdart/fpdart.dart';

import 'package:abuelitos_app/core/error/failure.dart';
import 'package:abuelitos_app/core/usecase/usecase.dart';
import 'package:abuelitos_app/features/auth/domain/entities/user.dart';
import 'package:abuelitos_app/features/auth/domain/repository/auth_repository.dart';

class UserSignIn implements UseCase<User, UserSignInParams> {
  final AuthRepository repository;
  const UserSignIn(this.repository);

  @override
  Future<Either<Failure, User>> call(UserSignInParams params) async {
    return await repository.signInWithEmailAndPassword(
      email: params.email,
      password: params.password,
    );
  }
}

class UserSignInParams {
  final String email;
  final String password;

  UserSignInParams({
    required this.email,
    required this.password,
  });
}