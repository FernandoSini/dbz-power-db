import 'package:dartz/dartz.dart';

abstract class UseCase<Type, Params> {
  Future<Either<Fail, Type>> call(Params params);
}

class NoParams {
  const NoParams();
}