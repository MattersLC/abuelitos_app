import 'package:abuelitos_app/core/error/failure.dart';
import 'package:abuelitos_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:abuelitos_app/features/auth/domain/entities/user.dart';
import 'package:abuelitos_app/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/src/either.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, User>> signInWithEmailAndPassword({required String email, required String password}) async {
    return _getUser(
      () async => await remoteDataSource.signInWithEmailAndPassword(
        email: email,
        password: password,
      ),
    );
  }

  @override
  Future<Either<Failure, User>> signUpWithEmailAndPassword({required String name, required String email, required String password}) async {
    return _getUser(
      () async => await remoteDataSource.signUpWithEmailAndPassword(
        name: name,
        email: email,
        password: password,
      ),
    );
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    // TODO: implement signOut
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, String?>> getCurrentUserId() async {
    // TODO: implement getCurrentUserId
    throw UnimplementedError();
  }

  Future<Either<Failure, User>> _getUser(Future<User> Function() fn) async {
    try {
      final user = await fn();
      return Right(user);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }
}