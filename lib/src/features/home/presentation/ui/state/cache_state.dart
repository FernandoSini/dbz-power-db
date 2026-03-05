/* class CacheState<T>{
  final T? data;
  final bool isLoading;
  final bool isError;
  final String errorMessage;
  CacheState({required this.data, required this.isLoading, required this.isError, required this.errorMessage});
  factory CacheState.initial() => CacheState(data: null, isLoading: false, isError: false, errorMessage: "");
  factory CacheState.loading() => CacheState(data: null, isLoading: true, isError: false, errorMessage: "");
  factory CacheState.error(String errorMessage) => CacheState(data: null, isLoading: false, isError: true, errorMessage: errorMessage);
  factory CacheState.success(T data) => CacheState(data: data, isLoading: false, isError: false, errorMessage: "");
} */


class CacheState<T>{
  late T data;
  late bool isExpired;
  late DateTime expiresAt;

  CacheState({required this.data,  this.isExpired=false, required this.expiresAt});
}