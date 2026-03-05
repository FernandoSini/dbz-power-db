import 'package:dbz_power_database/src/features/home/data/models/dbz_character.dart';
import 'package:dbz_power_database/src/features/home/data/models/dbz_origin_planet.dart';
import 'package:dbz_power_database/src/features/home/domain/usecases/home_usecase.dart';
import 'package:dbz_power_database/src/features/home/presentation/providers/home_providers.dart';
import 'package:dbz_power_database/src/features/home/presentation/ui/state/dragon_ball_ui_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class DbzPlanetsViewModel extends AsyncNotifier<DragonBallUIState<List<OriginPlanet>>> {
  late final HomePlanetsUsecase _homeUsecase;
  DragonBallUIState<List<OriginPlanet>> myState = DragonBallUIState.initial();
  bool _isLoadingMore = false;
  final storage = FlutterSecureStorage();
  int page = 1;
  int limit = 10;

  @override
  Future<DragonBallUIState<List<OriginPlanet>>> build() async {
    _homeUsecase = ref.read(homePlanetsUsecaseProvider);

    ref.onDispose(() {
      myState = DragonBallUIState.initial();
    });

    return await getPlanets();
  }

  /*  Future<void> getPlanets() async {
    final currentItems = state.value?.result?.items ?? <OriginPlanet>[];
    if (_isLoadingMore || state.isLoading) return;

    _isLoadingMore = true;
    try {
      final result = await _homeUsecase.call(
        DbzPlanetsParams(
          page: page,
          limit: limit,
          onProgress: (downloaded, total) {
            if (total <= 0 || currentItems.isNotEmpty) return;
            final progress = ((downloaded / total) /100).toInt();
            state = AsyncValue.data(DragonBallUIState.loading(progress));
          },
        ),
      );

      result.fold(
        (l) {
          state = AsyncValue.data(
            DragonBallUIState.error(l.failure.toString()),
          );
        },
        (r) {
          if (r is ApiError) {
            state = AsyncValue.data(
              DragonBallUIState.error("${r.statusCode} - ${r.error}"),
            );
          } else {
            final newItems = [...currentItems, ...(r.items ?? <OriginPlanet>[])];
            state = AsyncValue.data(DragonBallUIState.success(newItems,false));
          }
        },
      );
    } finally {
      _isLoadingMore = false;
    }
  } */

  Future<DragonBallUIState<List<OriginPlanet>>> getPlanets() async {
    var result = await _homeUsecase(
      DbzPlanetsParams(
        page: 1,
        limit: 10,
        onProgress: (downloaded, total) {
          final progress = ((downloaded / total) / 100).toInt();
          myState = DragonBallUIState.loading(progress);
          state = AsyncValue.loading(progress: myState.loadingProgress ?? 0);
        },
      ),
    );
    return result.fold(
      (l) {
        return DragonBallUIState.error(l.failure.toString());
      },
      (r) {
        return DragonBallUIState.success(r.items ?? [], r.fromCache);
      },
    );
  }

  Future<DragonBallUIState<List<OriginPlanet>>> refreshData() async {
    state = AsyncValue.loading();
    page = 0;
    limit = 0;
    var result = await _homeUsecase(
      DbzPlanetsParams(
        onProgress: (downloaded, total) {
          var progress = (downloaded / total) / 100;
          myState = DragonBallUIState.loading(progress.round());
          state = AsyncValue.loading(progress: progress);
        },
      ),
    );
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

  Future<DragonBallUIState<List<OriginPlanet>>> loadMorePages() async {
    state = AsyncValue.loading();
    var previousItems = state.value?.result?.items??[];
    var result = await _homeUsecase(
      DbzPlanetsParams(
        page: page += 1,
        limit: limit,
        onProgress: (downloaded, total) {},
      ),
    );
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
          var newState = DragonBallUIState.success(<OriginPlanet>[...previousItems,...(r.items??[])],r.fromCache);
          state = AsyncValue.data(newState);
          return newState;
        }
      },
    );
  }
}

class DbzPlanetsParams {
  final int page;
  final int limit;
  final String? name;
  final bool? fromCache;
  Function(int, int) onProgress;

  DbzPlanetsParams({
    this.page = 1,
    this.limit = 10,
    required this.onProgress,
    this.name,
    this.fromCache = false,
  });
}
