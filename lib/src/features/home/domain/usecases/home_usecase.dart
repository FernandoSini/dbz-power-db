import 'package:dartz/dartz.dart';
import 'package:dbz_power_database/src/core/usecase/use_case.dart';
import 'package:dbz_power_database/src/features/home/data/models/dbz_character.dart';
import 'package:dbz_power_database/src/features/home/data/models/dbz_origin_planet.dart';
import 'package:dbz_power_database/src/features/home/domain/repositories/home_repository.dart';
import 'package:dbz_power_database/src/features/home/presentation/ui/viewmodel/dbz_character_notifier.dart';
import 'package:dbz_power_database/src/features/home/presentation/ui/viewmodel/dbz_planets_view_model.dart';

class HomeUsecase extends UseCase<ApiResult<List<DbzCharacter>>, DbzCharacterParams> {
  final HomeRepository homeRepository;
  HomeUsecase( {required this.homeRepository});

  @override
  Future<Either<Fail, ApiResult<List<DbzCharacter>>>> call(DbzCharacterParams params) async {
    var result = await homeRepository.getCharacters(params);
 
    return result.fold(
      (l) => Left(l), 
      (r) {
        if(r is ApiError){
          return Right(ApiError(error: r.error ?? "Erro ao carregar personagens", statusCode: r.statusCode ?? 0));
        }else{
          return Right(ApiSuccess(items: r.items ?? [], meta: r.meta, links: r.links));
        }
      }
    );
  }
  
}
class HomePlanetsUsecase extends UseCase<ApiResult<List<OriginPlanet>>, DbzPlanetsParams> {
  final HomeRepository homeRepository;
  HomePlanetsUsecase( {required this.homeRepository});

  @override
  Future<Either<Fail, ApiResult<List<OriginPlanet>>>> call(DbzPlanetsParams params) async {
    var result = await homeRepository.getPlanets(params);
    return result.fold(
      (l) => Left(l),
      (r) {
        if(r is ApiError){
          return Right(ApiError(error: r.error ?? "Erro ao carregar planetas", statusCode: r.statusCode ?? 0));
        }else{
          return Right(ApiSuccess(items: r.items ?? [], meta: r.meta, links: r.links));
        }
      }
    );
  }
}
class HomeCharacterTransformationsUsecase extends UseCase<ApiResult<List<Transformation>>,DbzPlanetsParams>{
  final HomeRepository homeRepository;
  HomeCharacterTransformationsUsecase( {required this.homeRepository});
  
  @override
  Future<Either<Fail<dynamic>, ApiResult<List<Transformation>>>> call(DbzPlanetsParams params) async {
    var result = await homeRepository.getTransformations(params);
    return result.fold((l)=> Left(l), (r){
      if(r is ApiError){
        return Right(ApiError(error: r.error ?? "Erro ao carregar transformações", statusCode: r.statusCode ?? 0));
      }else{
        return Right(ApiSuccess(items: r.items ??[], meta: r.meta, links: r.links));
      }
    });
  }
  

}
