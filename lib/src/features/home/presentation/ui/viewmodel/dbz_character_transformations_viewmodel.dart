import 'dart:async';

import 'package:dbz_power_database/src/features/home/data/models/dbz_character.dart';
import 'package:dbz_power_database/src/features/home/data/models/dbz_origin_planet.dart';
import 'package:dbz_power_database/src/features/home/domain/usecases/home_usecase.dart';
import 'package:dbz_power_database/src/features/home/presentation/providers/home_providers.dart';
import 'package:dbz_power_database/src/features/home/presentation/ui/state/dragon_ball_ui_state.dart';
import 'package:dbz_power_database/src/features/home/presentation/ui/viewmodel/dbz_planets_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/* class CharacterTransformationsViewModel
    extends AsyncNotifier<DragonBallUIState<List<Transformation>>> {
  late final HomeCharacterTransformationsUsecase _homeTransformationsUsecase;
  DragonBallUIState<List<Transformation>> myState = DragonBallUIState.initial();
   final storage = FlutterSecureStorage();

  @override
  FutureOr<DragonBallUIState<List<Transformation>>> build() async {
    _homeTransformationsUsecase = ref.read(characterTransformationsUsecaseProvider);
    ref.onDispose(() {
      myState = DragonBallUIState.initial();
    });
    var result = await _homeTransformationsUsecase.call(
      DbzPlanetsParams(
        page: 1,
        limit: 10,
        onProgress: (downloaded, total) {
          if (total <= 0) return;
          var loadingProgress = ((downloaded / total) / 100).toInt();
          myState = DragonBallUIState.loading(loadingProgress);
          AsyncValue.loading(progress: myState.loadingProgress ?? 0);
        },
        fromCache: await storage.read(key: "transformations") !=null
      ),
    );
    return result.fold((l) => myState = DragonBallUIState.error(l.failure.toString()), (r) {
      if (r is ApiError) {
        return DragonBallUIState.error(r.error ?? "Erro ao carregar transformações");
      } else {
        return DragonBallUIState.success(r.items ?? [], r.fromCache);
      }
    });
  }

  void dispose() {
    myState = DragonBallUIState.initial();
    ref.onDispose(() {
      myState = DragonBallUIState.initial();
    });
  }
} */

class CharacterTransformationsViewModel
    extends AsyncNotifier<DragonBallUIState<List<Transformation>>> {
  late final HomeCharacterTransformationsUsecase _homeTransformationsUsecase;
  DragonBallUIState<List<Transformation>> myState = DragonBallUIState.initial();
  final storage = FlutterSecureStorage();
  int page = 1;
  int limit = 10;

  @override
  FutureOr<DragonBallUIState<List<Transformation>>> build() async {
    _homeTransformationsUsecase = ref.read(characterTransformationsUsecaseProvider);
    ref.onDispose(() {
      myState = DragonBallUIState.initial();
    });
    return await getTransformations();
  }

  void dispose() {
    myState = DragonBallUIState.initial();
    ref.onDispose(() {
      myState = DragonBallUIState.initial();
    });
  }

  Future<DragonBallUIState<List<Transformation>>> getTransformations() async {
    var result = await _homeTransformationsUsecase(
      DbzPlanetsParams(page: 1, limit: 10, onProgress: (downloaded, total) {}),
    );

    return result.fold(
      (l) {
        myState = DragonBallUIState.error(l.failure.toString());
        return myState;
      },
      (r) {
        myState = DragonBallUIState.success(r.items ?? [], r.fromCache);
        state = AsyncValue.data(myState);
        return myState;
      },
    );
  }

  Future<DragonBallUIState<List<Transformation>>> loadMorePages() async {
    state = AsyncValue.loading();
    var previousItems = state.value?.result?.items??[];
    var result = await _homeTransformationsUsecase(
      DbzPlanetsParams(onProgress: (downloaded, total) {}, page: page += 1, limit: limit),
    );

    return result.fold((l){
      myState = DragonBallUIState.error(l.failure.toString());
      return myState;
    }, (r){
        if (r is ApiError) {
          myState = DragonBallUIState.error(
            "${r.statusCode} \n ${r.error}",
          );
          return myState;
        } else {
          var newState = DragonBallUIState.success(<Transformation>[...previousItems, ...(r.items??[])], r.fromCache);
          state = AsyncValue.data(newState);
          return newState;
        }
    });

  }

  Future<DragonBallUIState<List<Transformation>>>refreshData() async{
    state = AsyncValue.loading();

    limit=0;
    page=0;

    var result = await _homeTransformationsUsecase(DbzPlanetsParams(onProgress: (download,total){}, page: page,limit: limit));

      return result.fold(
      (l) {
        return DragonBallUIState.error(l.failure.toString());
      },
      (r) {
        if (r is ApiError) {
          myState = DragonBallUIState.error(
            "${r.statusCode} \n ${r.error}",
          );
          return myState;
        } else {
          myState = DragonBallUIState.success(r.items ?? [], r.fromCache);
          state = AsyncValue.data(myState);
          return myState;
        }
      },
    );

  }
}
