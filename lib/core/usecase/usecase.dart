import 'package:fpdart/fpdart.dart';

import 'package:abuelitos_app/core/error/failure.dart';

abstract interface class UseCase<SuccessType, Params> {
  Future<Either<Failure, SuccessType>> call(Params params);
}