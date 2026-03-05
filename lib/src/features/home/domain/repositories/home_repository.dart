import 'package:dartz/dartz.dart';
import 'package:dbz_power_database/src/features/home/data/models/dbz_character.dart';
import 'package:dbz_power_database/src/features/home/data/models/dbz_origin_planet.dart';
import 'package:dbz_power_database/src/features/home/presentation/ui/viewmodel/dbz_character_notifier.dart';
import 'package:dbz_power_database/src/features/home/presentation/ui/viewmodel/dbz_planets_view_model.dart';

abstract class HomeRepository {
  Future<Either<Fail,ApiResult<List<DbzCharacter>>>> getCharacters(DbzCharacterParams params);
  Future<Either<Fail,ApiResult<List<OriginPlanet>>>> getPlanets(DbzPlanetsParams params);
  Future<Either<Fail,ApiResult<List<Transformation>>>> getTransformations(DbzPlanetsParams params);
}