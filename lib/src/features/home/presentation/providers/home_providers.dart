import 'package:dbz_power_database/src/features/home/data/datasource/home_datasource.dart';
import 'package:dbz_power_database/src/features/home/data/models/dbz_character.dart';
import 'package:dbz_power_database/src/features/home/data/models/dbz_origin_planet.dart';
import 'package:dbz_power_database/src/features/home/data/repositories/home_repository_impl.dart';
import 'package:dbz_power_database/src/features/home/domain/repositories/home_repository.dart';
import 'package:dbz_power_database/src/features/home/domain/usecases/home_usecase.dart';
import 'package:dbz_power_database/src/features/home/presentation/ui/state/dragon_ball_ui_state.dart';
import 'package:dbz_power_database/src/features/home/presentation/ui/viewmodel/dbz_character_notifier.dart';
import 'package:dbz_power_database/src/features/home/presentation/ui/viewmodel/dbz_character_transformations_viewmodel.dart';
import 'package:dbz_power_database/src/features/home/presentation/ui/viewmodel/dbz_planets_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final homeDatasourceProvider = Provider<HomeDatasource>((ref) {
  return HomeDatasourceImpl();
});

final repositoryProvider = Provider<HomeRepository>((ref) {
  return HomeRepositoryImpl(homeDatasource: ref.read(homeDatasourceProvider));
});

final homeUsecaseProvider = Provider<HomeUsecase>((ref) {
  return HomeUsecase(homeRepository: ref.read(repositoryProvider));
});
final dbzCharacterViewModelProvider = AsyncNotifierProvider.autoDispose<DbzCharacterViewModel, DragonBallUIState<List<DbzCharacter>>>(
  DbzCharacterViewModel.new,
);

final homePlanetsUsecaseProvider = Provider<HomePlanetsUsecase>((ref) {
return HomePlanetsUsecase(homeRepository: ref.read(repositoryProvider));
});
final dbzPlanetsViewModelProvider = AsyncNotifierProvider.autoDispose<DbzPlanetsViewModel, DragonBallUIState<List<OriginPlanet>>>(
  DbzPlanetsViewModel.new,
);

final characterTransformationsUsecaseProvider = Provider<HomeCharacterTransformationsUsecase>((ref) {
  return HomeCharacterTransformationsUsecase(homeRepository: ref.read(repositoryProvider));
});

final dbzCharacterTransformationsViewModelProvider = AsyncNotifierProvider.autoDispose<CharacterTransformationsViewModel, DragonBallUIState<List<Transformation>>>(
  CharacterTransformationsViewModel.new,
);