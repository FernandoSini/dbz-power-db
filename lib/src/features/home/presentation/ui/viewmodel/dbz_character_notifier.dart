import 'dart:async';
import 'dart:convert';

import 'package:dbz_power_database/src/features/home/data/models/dbz_character.dart';
import 'package:dbz_power_database/src/features/home/domain/usecases/home_usecase.dart';
import 'package:dbz_power_database/src/features/home/presentation/providers/home_providers.dart';
import 'package:dbz_power_database/src/features/home/presentation/ui/state/dragon_ball_ui_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/* class DbzCharacterViewModel
    extends AsyncNotifier<DragonBallUIState<List<DbzCharacter>>> {
  late final HomeUsecase _homeUsecase;
  DragonBallUIState<List<DbzCharacter>> myState = DragonBallUIState.initial();

  


 final _storage = FlutterSecureStorage();
  @override
  Future<DragonBallUIState<List<DbzCharacter>>> build() async {
    _homeUsecase = ref.read(homeUsecaseProvider);

    ref.onDispose(() {
      myState = DragonBallUIState.initial();
    });

    var result = await _homeUsecase.call(
      DbzCharacterParams(
        page: 0,
        limit: 10,
        onProgress: (downloaded, total) {
          if (total <= 0) return;
          var loadingProgress = ((downloaded / total) / 100).toInt();
          myState = DragonBallUIState.loading(loadingProgress);
        state=  AsyncValue.loading(progress: myState.loadingProgress ?? 0);
         
        },
       // fromCache: await _storage.read(key: "characters")!=null
      ),
    );
     
  

    return result.fold(
      (l) => myState = DragonBallUIState.error(l.failure.toString()),
      (r) async {
        if (r is ApiError) {
      
          myState = DragonBallUIState.error(
            "${r.statusCode} \n ${r.error}",
          );
          return myState;
        } else {
          myState = DragonBallUIState.success(r.items ?? [],r.fromCache);
          var parsedToJson = r.items?.map((e)=> e.toJson()).toList();
          var map = <String,dynamic>{};
          map["items"] = parsedToJson;
         
      //    await _storage.write(key: "Characters", value:jsonEncode(map));
          return myState;
        }
      },
    );
  }

  Future<void> getCharacters(int page, int limit) async {
    print("caiu aqui");
    final currentItems = state.value?.result?.items ?? <DbzCharacter>[];
    
   // _isLoadingMore = true;
    try {
      final result = await _homeUsecase.call(
        DbzCharacterParams(
          page: page,
          limit: limit,
          onProgress: (downloaded, total) {
           // if (total <= 0 || currentItems.isNotEmpty) return;
            final progress = ((downloaded / total) / 100).toInt();
            myState = DragonBallUIState.loading(progress);
         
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
        (r) async {
          if (r is ApiError) {
            state = AsyncValue.data(
              DragonBallUIState.error("${r.statusCode} - ${r.error}"),
            );
            return myState;
          } else {
           
             final newItems = [...currentItems, ...(r.items ?? <DbzCharacter>[])];
       
            await _storage.delete(key: "characters");
            var parsedList = newItems.map((e)=> e.toJson()).toList();
            var map = <String, dynamic>{};
            map["items"] = parsedList;
            await _storage.write(key: "characters", value: json.encode(map));
            myState = DragonBallUIState.success( newItems, false);
            state = AsyncValue.data(myState);
            return myState; 
             /* myState = DragonBallUIState.success(r.items ?? [],r.fromCache);
             return myState; */
          }
        },
      );
    } finally {
    // _isLoadingMore = false;
    }
  }
} */

class DbzCharacterViewModel extends AsyncNotifier<DragonBallUIState<List<DbzCharacter>>> {
  late HomeUsecase _homeUsecase;
  DragonBallUIState myState = DragonBallUIState.initial();
  int page = 1;
  int limit = 10;


  @override
  Future<DragonBallUIState<List<DbzCharacter>>> build() async {
    _homeUsecase = ref.read(homeUsecaseProvider);
    ref.onDispose(() {
      myState = DragonBallUIState.initial();
    });
    return await getCharacters();
  }

  Future<DragonBallUIState<List<DbzCharacter>>> getCharacters() async {
    var result = await _homeUsecase(
      DbzCharacterParams(
        page: 0,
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

  Future<DragonBallUIState<List<DbzCharacter>>> refreshData() async {
    state = AsyncValue.loading();
    page = 0;
    limit = 0;

    var result = await _homeUsecase(
      DbzCharacterParams(
        onProgress: (downloaded, total) {
          var progress = ((downloaded / total) / 100);
          myState = DragonBallUIState.loading(progress.round());
          state = AsyncLoading(progress: progress);
        },
      ),
    );

    return result.fold(
      (l) {
        return DragonBallUIState.error(l.failure.toString());
      },
      (r) {
        var newState = DragonBallUIState.success(r.items ?? [], r.fromCache);
        state = AsyncValue.data(newState);

        return newState;
      },
    );
  }

  Future<DragonBallUIState<List<DbzCharacter>>> loadMorePages() async {
    state = AsyncValue.loading();
    var previousItems = state.value?.result?.items ?? [];

    var result = await _homeUsecase(
      DbzCharacterParams(
        page: page += 1,
          onProgress: (downloaded,total){
   /*    print("my downloaded $downloaded  mytotal $total");
      var progress = ((downloaded/total)/100);
      print("my progress ${progress}");
      myState = DragonBallUIState.loading(progress);
      state = AsyncValue.loading(); */ //não está escutando todos os bytes
    } 
      ),
    );

    return result.fold(
      (l) {
        state = AsyncValue.data(DragonBallUIState.error(l.failure.toString()));
        return DragonBallUIState.error(l.failure.toString());
      },
      (r) {
        final newState = DragonBallUIState.success(<DbzCharacter>[
          ...previousItems,
          ...(r.items ?? []),
        ], r.fromCache);
        state = AsyncValue.data(newState);
        return newState;
      },
    );
  }
}

class DbzCharacterParams {
  final int page;
  final int limit;
  final String? name;
  final bool? fromCache;
  Function(int, int) onProgress;
  DbzCharacterParams({
    this.page = 1,
    this.limit = 10,
    required this.onProgress,
    this.name,
    this.fromCache = false,
  });
}
