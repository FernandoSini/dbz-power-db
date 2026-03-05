import 'package:dartz/dartz.dart';
import 'package:dbz_power_database/src/features/home/data/datasource/home_datasource.dart';
import 'package:dbz_power_database/src/features/home/data/models/dbz_character.dart';
import 'package:dbz_power_database/src/features/home/data/models/dbz_origin_planet.dart';
import 'package:dbz_power_database/src/features/home/domain/repositories/home_repository.dart';
import 'package:dbz_power_database/src/features/home/presentation/ui/viewmodel/dbz_character_notifier.dart';
import 'package:dbz_power_database/src/features/home/presentation/ui/viewmodel/dbz_planets_view_model.dart';

class HomeRepositoryImpl extends HomeRepository {
  final HomeDatasource homeDatasource;
  HomeRepositoryImpl({required this.homeDatasource});
  @override
  Future<Either<Fail, ApiResult<List<DbzCharacter>>>> getCharacters(
    DbzCharacterParams params,
  ) async {
    try {
      return Right(
        await homeDatasource.getCharacters(
          params.page,
          params.limit,
          params.onProgress,
          params.name,
          fromCache: params.fromCache??false
        ),
      );
    } on Exception catch (error) {
      return Left(Fail(error.toString()));
    }
  }

  @override
  Future<Either<Fail, ApiResult<List<OriginPlanet>>>> getPlanets(
    DbzPlanetsParams params,
  ) async {
    try {
      return Right(
        await homeDatasource.getPlanets(
          params.page,
          params.limit,
          params.onProgress,
          params.name,
          fromCache: params.fromCache??false
        ),
      );
    } on Exception catch (error) {
      return Left(Fail(error.toString()));
    }
  }

  @override
  Future<Either<Fail, ApiResult<List<Transformation>>>> getTransformations(
    DbzPlanetsParams params,
  ) async {
    try {
      return Right(await homeDatasource.getTransformations(params.onProgress, fromCache: params.fromCache??false));
    } on Exception catch (error) {
      return Left(Fail(error.toString()));
    }
  }
}
