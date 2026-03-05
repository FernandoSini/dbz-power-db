import 'package:dbz_power_database/src/features/home/data/datasource/home_datasource.dart';
import 'package:dbz_power_database/src/features/home/data/repositories/home_repository_impl.dart';
import 'package:dbz_power_database/src/features/home/domain/repositories/home_repository.dart';
import 'package:dbz_power_database/src/features/home/domain/usecases/home_usecase.dart';
import 'package:dbz_power_database/src/features/home/presentation/ui/viewmodel/dbz_character_notifier.dart';
import 'package:get_it/get_it.dart';

class HomeBinding {

  static void init() {
 /*    final getIt = GetIt.instance;
    if(!getIt.isRegistered<HomeDatasource>()) {
      getIt.registerLazySingleton<HomeDatasource>(() => HomeDatasourceImpl());
    }

    if(!getIt.isRegistered<HomeRepository>()){
      getIt.registerLazySingleton<HomeRepository>(() => HomeRepositoryImpl(homeDatasource: getIt<HomeDatasource>()));
    }

    if(!getIt.isRegistered<HomeUsecase>()) {
      getIt.registerLazySingleton<HomeUsecase>(() => HomeUsecase(homeRepository: getIt<HomeRepository>()));
    }
    if(!getIt.isRegistered<DbzCharacterNotifier>()) {
      getIt.registerLazySingleton<DbzCharacterNotifier>(() => DbzCharacterNotifier(homeUsecase: getIt<HomeUsecase>()));
    } */
  }
}