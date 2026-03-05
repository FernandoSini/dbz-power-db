


import 'package:dbz_power_database/src/features/home/domain/di/home_binding.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;
class AppBindings {
  static void init() {
    
    HomeBinding.init();

  }}