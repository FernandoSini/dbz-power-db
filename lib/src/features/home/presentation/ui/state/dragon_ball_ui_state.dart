import 'package:dbz_power_database/src/features/home/data/models/dbz_character.dart';

class DragonBallUIState<T>{
  final ApiResult<T>? result;
  final num? loadingProgress;
  DragonBallUIState({required this.result, required this.loadingProgress});
  
  factory DragonBallUIState.initial() => DragonBallUIState(result:null, loadingProgress: null);
  factory DragonBallUIState.loading(num progress) => DragonBallUIState(result: null, loadingProgress: progress);
  factory DragonBallUIState.error(String error) => DragonBallUIState(result: ApiError(error: error), loadingProgress: null);
  factory DragonBallUIState.success(T data,bool? fromCache) => DragonBallUIState(result: ApiSuccess(items: data, meta: null, links: null, fromCache: fromCache), loadingProgress: null);
}